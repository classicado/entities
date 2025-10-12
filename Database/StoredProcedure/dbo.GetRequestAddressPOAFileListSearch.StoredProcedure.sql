USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestAddressPOAFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects a list of all RequestAddressPOAFile for the search criteria
-- =============================================
CREATE     PROCEDURE [dbo].[GetRequestAddressPOAFileListSearch]
(
    @RequestAddressID int = 0, 
    @MasterAddressID int = 0,
	@IncludeDeleted int = 0
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestAddressFileID],
        [RequestAddressID],
		0 as [MasterAddressID],
        [AddressDocumentTypeID],
        (SELECT [Name] 
            FROM MDaddressdocumenttype t
            WHERE t.AddressDocumentTypeID = f.AddressDocumentTypeID
        ) AS 'AddressDocumentType',
        [Name],
        [FileSize],
        [UploadedBy],
        [FileSizeKB],
        [FileURL],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted],
        [Verified],
        [DateOnPOA],
        [ExpiryOfPOA],
        [IsPOACertifiedByCommissionerOfOath],
        [CommissionerOfOathName],
        [POASignedByOnDate],
        [Comment],
        MasterAddressFileID,
        ISNULL([SubmitDate], '1900/01/01') AS [SubmitDate]  
		  
         ,IsNull(f.IsActive,0) as IsActive
         ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
         ,IsNull(DocumentValidationID,0) as DocumentValidationID 
    FROM [RequestAddressPOAFile] f
    WHERE @RequestAddressID > 0 AND (  RequestAddressID = @RequestAddressID)
        AND ( Deleted = 0 OR @IncludeDeleted = 1)
		

    UNION ALL

    SELECT
        0 AS [RequestAddressFileID],
        0 AS [RequestAddressID],
		 f.[MasterAddressID],
        [AddressDocumentTypeID],
        (SELECT [Name] 
            FROM MDaddressdocumenttype t
            WHERE t.AddressDocumentTypeID = f.AddressDocumentTypeID
        ) AS 'AddressDocumentType',
        [Name],
        [FileSize],
        [UploadedBy],
        [FileSizeKB],
        [FileURL],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted],
        [Verified],
        [DateOnPOA],
        [ExpiryOfPOA],
        [IsPOACertifiedByCommissionerOfOath],
        [CommissionerOfOathName],
        [POASignedByOnDate],
        [Comment],
        MasterAddressFileID,
        '1900/01/01' AS [SubmitDate] 

		 
               



         ,IsNull(f.IsActive,0) as IsActive
         , IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
         ,IsNull(DocumentValidationID,0) as DocumentValidationID 


    FROM [MasterAddressPOAFile] f
    WHERE @MasterAddressID > 0 AND (  MasterAddressID = @MasterAddressID)
        AND Deleted = 0
		and f.MasterAddressFileID not in (
			SELECT r.MasterAddressFileID
			FROM [RequestAddressPOAFile] r
			WHERE (  RequestAddressID = @RequestAddressID) 
		)
		
    ORDER BY
        [Name]
END
GO
