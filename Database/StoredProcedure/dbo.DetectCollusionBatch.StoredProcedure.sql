USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetectCollusionBatch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   PROCEDURE [dbo].[DetectCollusionBatch]
AS
BEGIN
    SET NOCOUNT ON;
    
    -- create a temp table with submitted RFQ suppliers and their master identification
    if OBJECT_ID('tempdb..#RFQSuppliers') is not null drop table #RFQSuppliers;
    
    select distinct
        SR.RFQId,
        SR.SupplierNumber,
        MSI.MasterSupplierIdentificationID
    into #RFQSuppliers
    from #SubmittedRFQs SR
    inner join MasterSupplierIdentification MSI WITH (NOLOCK)
        on MSI.SupplierNumber = SR.SupplierNumber COLLATE Latin1_General_CI_AS;
    
    create clustered index IX_RFQSuppliers ON #RFQSuppliers (RFQId, SupplierNumber);
    create nonclustered index IX_RFQSuppliers_Master ON #RFQSuppliers (MasterSupplierIdentificationID);
    
    -- get all colluding suppliers for submitted RFQs
    if OBJECT_ID('tempdb..#ColludingSuppliers') is not null drop table #ColludingSuppliers;
    
    select distinct
        RS.RFQId,
        RS.SupplierNumber AS SubmittedSupplier,
        RS.MasterSupplierIdentificationID,
        RC.SupplierNumber AS ColludingSupplier,
        RC.[Name],
        RC.LegalName,
        RC.IDTypeDesc,
        RC.IDNumber
    into #ColludingSuppliers
    from #RFQSuppliers RS
    cross APPLY ReturnColludingSuppliers(RS.MasterSupplierIdentificationID) RC
    where RC.IDNumber IS NOT NULL 
      and RC.IDNumber != '';
    
    create clustered index IX_ColludingSuppliers ON #ColludingSuppliers (RFQId, SubmittedSupplier, ColludingSupplier);
    create nonclustered index IX_ColludingSuppliers_ID ON #ColludingSuppliers (RFQId, MasterSupplierIdentificationID, IDNumber);
    
    -- now,check if multiple suppliers with duplicate IDs exist
    declare @MultipleSuppliersFound INT = 0;
    
    select @MultipleSuppliersFound = 1
    from #ColludingSuppliers CS
    group by CS.RFQId, CS.MasterSupplierIdentificationID
    having COUNT(DISTINCT CS.ColludingSupplier) > 1
       and COUNT(DISTINCT CS.ColludingSupplier) > COUNT(DISTINCT CS.IDNumber);
    
    set @MultipleSuppliersFound = isnull(@MultipleSuppliersFound, 0);
    
    if @MultipleSuppliersFound = 1
    begin
        print 'Collusion detected - inserting records';
        
        -- insert indirect collusion records
        insert into IndirectPossibleCollusion (
            RFQId, 
            MasterSupplierIdentificationID, 
            SupplierNumber, 
            [Name], 
            LegalName, 
            IDTypeDesc, 
            IDNumber, 
            CreateDate, 
            IsActive, 
            Deleted
        )
        select DISTINCT
            CS.RFQId,
            CS.MasterSupplierIdentificationID,
            CS.SubmittedSupplier,
            CS.[Name],
            CS.LegalName,
            CS.IDTypeDesc,
            CS.IDNumber,
            GETDATE(),
            1,
            0
        from #ColludingSuppliers CS
        where CS.ColludingSupplier != CS.SubmittedSupplier -- Different from submitted supplier
          and CS.ColludingSupplier not in ( -- Colluding supplier did NOT submit to this RFQ
              SELECT RS2.SupplierNumber 
              FROM #RFQSuppliers RS2
              WHERE RS2.RFQId = CS.RFQId
          )
          and exists ( --colluding supplier connects to at least 2 different submitted suppliers
              SELECT 1
              FROM #ColludingSuppliers CS2
              WHERE CS2.RFQId = CS.RFQId
                AND CS2.ColludingSupplier = CS.ColludingSupplier
                AND CS2.SubmittedSupplier != CS.SubmittedSupplier
          )
          AND (
              --count how many submitted suppliers this colluding supplier connects to
              SELECT COUNT(DISTINCT CS3.SubmittedSupplier)
              FROM #ColludingSuppliers CS3
              WHERE CS3.RFQId = CS.RFQId
                AND CS3.ColludingSupplier = CS.ColludingSupplier
          ) >= 2
          and not exists ( --Prevent duplicate records
              SELECT 1 
              FROM IndirectPossibleCollusion IPC WITH (NOLOCK)
              WHERE IPC.RFQId = CS.RFQId 
                AND IPC.MasterSupplierIdentificationID = CS.MasterSupplierIdentificationID
                AND IPC.SupplierNumber = CS.SubmittedSupplier
          );
        
        print cast(@@ROWCOUNT AS VARCHAR(10)) + ' collusion records inserted';
    END
    ELSE
    BEGIN 
        print 'No collusion detected';
    END;
    
    --cleanup temp tables
    if OBJECT_ID('tempdb..#RFQSuppliers') IS NOT NULL DROP TABLE #RFQSuppliers;
    if OBJECT_ID('tempdb..#ColludingSuppliers') IS NOT NULL DROP TABLE #ColludingSuppliers;
    
END;
GO
