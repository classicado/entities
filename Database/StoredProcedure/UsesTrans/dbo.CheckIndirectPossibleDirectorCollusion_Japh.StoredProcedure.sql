USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckIndirectPossibleDirectorCollusion_Japh]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[CheckIndirectPossibleDirectorCollusion_Japh]
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRANSACTION;

    BEGIN TRY
	Declare @RFQId int;
	Declare @MasterSupplierIdentificationID int;

        -- CTE for RFQs
        ;WITH RFQs_CTE AS (
            SELECT ROW_NUMBER() OVER (ORDER BY A.IndirectPossibleCollusionLastCheckedDate DESC) AS RowID,
                   A.RFQID,
                   B.SupplierNumber
            FROM RFQ AS A WITH(NOLOCK)
            INNER JOIN LinkSupplierRFQ AS B WITH(NOLOCK) ON B.RFQID = A.RFQID
            WHERE A.MDRFQStatusID IN (4,5)
              AND A.ValidityDate >= GETDATE()
              AND B.MDRFQItemDetailQuotationStatusID = 2
        ),

        
        -- CTE for Current Supplier Members
        CurrentSupplierMembers_CTE AS (
            SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS RowID,
                   E.MasterOwnershipID,
                   E.MasterSupplierID AS SupplierIdentificationID,
                   A.SAIDNumber,
                   A.ForeignIDNumber,
                   A.ForeignPassportNumber,
                   A.IDTypeID
            FROM LinkMasterSupplierOwnership AS E WITH(NOLOCK)
            INNER JOIN MasterOwnership AS A WITH(NOLOCK) ON A.MasterOwnershipID = E.MasterOwnershipID
            INNER JOIN MDIDType AS B WITH(NOLOCK) ON B.IDTypeID = A.IDTypeID
            INNER JOIN MDDirectorStatus AS D WITH(NOLOCK) ON D.DirectorStatusID = A.DirectorStatusID
            WHERE A.IsActive = 1
              AND D.IsActive = 1
        ),
        
        -- CTE for RFQ Supplier Members
        RFQSupplierMembers_CTE AS (
            SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS RowID,
                   E.MasterOwnershipID,
                   E.MasterSupplierID AS SupplierIdentificationID,
                   A.SAIDNumber,
                   A.ForeignIDNumber,
                   A.ForeignPassportNumber,
                   A.IDTypeID,
                   msi.SupplierNumber,
                   A.Name + ' ' + A.Surname AS Name,
                   msd.LegalName,
                   B.Name AS IDTypeDesc
            FROM LinkMasterSupplierOwnership AS E WITH(NOLOCK)
            INNER JOIN MasterOwnership AS A WITH(NOLOCK) ON A.MasterOwnershipID = E.MasterOwnershipID
            INNER JOIN MDIDType AS B WITH(NOLOCK) ON B.IDTypeID = A.IDTypeID
            INNER JOIN MDDirectorStatus AS D WITH(NOLOCK) ON D.DirectorStatusID = A.DirectorStatusID
            INNER JOIN MasterSupplierIdentification AS msi WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
            INNER JOIN MasterSupplierDetail AS msd WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
            INNER JOIN LinkSupplierRFQ AS lsr WITH(NOLOCK) ON lsr.SupplierNumber = msi.SupplierNumber
            WHERE lsr.RFQID = @RFQId
              AND E.MasterSupplierID != @MasterSupplierIdentificationID
              AND A.IsActive = 1
              AND D.IsActive = 1
        )

        -- Main Insert into IndirectPossibleCollusion
        INSERT INTO IndirectPossibleCollusion (
            IDTypeID,
            MasterOwnershipID,
            SupplierNumber,
            [Name],
            LegalName,
            IDTypeDesc,
            IDNumber,
            Deleted,
            IsActive,
            CreateDate,
            RFQId,
            MasterSupplierIdentificationID
        )
        SELECT 
            s.IDTypeID,
            s.MasterOwnershipID,
            s.SupplierNumber,
            s.Name,
            s.LegalName,
            s.IDTypeDesc,
            CASE 
                WHEN s.IDTypeID = 1 THEN s.SAIDNumber
                WHEN s.IDTypeID = 2 THEN s.ForeignIDNumber
                WHEN s.IDTypeID = 3 THEN s.ForeignPassportNumber
            END AS IDNumber,
            0,
            1,
            GETDATE(),
            @RFQId,
            @MasterSupplierIdentificationID
        FROM RFQs_CTE AS r
        INNER JOIN CurrentSupplierMembers_CTE AS csm ON csm.SupplierIdentificationID = r.SupplierNumber
        INNER JOIN RFQSupplierMembers_CTE AS s ON s.SupplierIdentificationID = csm.SupplierIdentificationID
        WHERE s.IDTypeID = csm.IDTypeID;

        -- Update the RFQ record
        UPDATE RFQ
        SET IndirectPossibleCollusionLastCheckedDate = GETDATE(),
            IndirectPossibleCollusionChecked = 1
        WHERE RFQID = @RFQId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        PRINT 'Roll back';
        DECLARE @err VARCHAR(MAX) = ERROR_MESSAGE();
        PRINT @err;
        ROLLBACK TRANSACTION;
    END CATCH;
END;
GO
