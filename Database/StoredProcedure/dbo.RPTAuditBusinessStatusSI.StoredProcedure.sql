USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditBusinessStatusSI]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditBusinessStatusSI]

@SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
		DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

		--DECLARE @HistoryStartDate DATETIME = (SELECT TOP 1 CreatedDate FROM MasterSupplierIdentification 
											--	WHERE suppliernumber = @SupplierNumber)


		-- Get Data --
		DECLARE @SIBusStatus table (
		 ID  [int] IDENTITY(1,1) NOT NULL,
		 Section VARCHAR(100)
		,BusinessStatusID int
		,BusinessStatus varchar(5000)
		,EditDate DATETIME
		,LegalName  varchar(8000)
		,TradingName  varchar(8000)
		,StatusChange varchar(10) null
		,SupplierClassificationID int
		)

		Insert into @SIBusStatus (
		 Section
		,BusinessStatusID 
		,BusinessStatus
		,EditDate
		,legalname
		,tradingname
		,SupplierClassificationID )

		SELECT DISTINCT 
				'Business status CIPC'  as Section,
				b.BusinessStatusID,
				c.name as BusinessStatus,
				b.EditDate ,
				b.LegalName,
				ISNULL(b.TradingName,''),
				b.SupplierClassificationID
		From RequestSupplierIdentification  a  WITH (NOLOCK) 
		inner join RequestSupplierDetail b  WITH (NOLOCK) 
		on a.RequestSupplierIdentificationID = b.RequestSupplierIdentificationID
		and a.MasterSupplierIdentificationID = @MastersupplieridentificationID
	--	and a.createddate >= @HistoryStartDate
		inner join MDBusinessStatus c   WITH (NOLOCK)  on b.BusinessStatusID = c.BusinessStatusID
	inner join LinkRequestSupplier lrs on a.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
    inner join Request r on r.RequestID = lrs.RequestID and r.RequestStateID = 5
		order by EditDate 


		Insert into @SIBusStatus (
		 Section
		,BusinessStatusID 
		,BusinessStatus
		,EditDate
		,legalname
		,tradingname
		,SupplierClassificationID )

		SELECT DISTINCT 
				'Business status CIPC'  as Section,
				b.BusinessStatusID,
				c.name as BusinessStatus,
				b.EditDate ,
				b.LegalName,
				ISNULL(b.TradingName,''),
				b.SupplierClassificationID
		From masterSupplierIdentification  a  WITH (NOLOCK) 
		inner join masterSupplierDetail b  WITH (NOLOCK) 
		on a.masterSupplierIdentificationID = b.masterSupplierIdentificationID
		and a.MasterSupplierIdentificationID = @MastersupplieridentificationID
	--	and a.createddate >= @HistoryStartDate
		inner join MDBusinessStatus c   WITH (NOLOCK)  on b.BusinessStatusID = c.BusinessStatusID
		order by EditDate 

		update a
		 set StatusChange = ( CASE WHEN a.BusinessStatus = b.BusinessStatus 
									AND a.legalname = b.legalname
									AND a.TradingName = b.TradingName THEN 'No'
								   WHEN a.BusinessStatus <> b.BusinessStatus  THEN 'Yes'
								   WHEN a.legalname <>  b.legalname  THEN 'Yes'
								   WHEN a.TradingName <> b.TradingName  THEN 'Yes'end )
		FROM @SIBusStatus a
		inner join @SIBusStatus b
		on a.ID = b.ID + 1

				select Section
				,BusinessStatusID 
				,BusinessStatus
				,EditDate  AS EditDate
				,StatusChange
				,legalname
				,tradingname
				,id
				 from @SIBusStatus
				 where SupplierClassificationID = 4
				 and (StatusChange ='Yes'
				 OR StatusChange is null)
				 --AND ( convert(date,EditDate , 103) >= convert(date,@EffectiveDate , 103)
					--   OR  EditDate IS NULL)
				 ORDER BY ID DESC

END
GO
