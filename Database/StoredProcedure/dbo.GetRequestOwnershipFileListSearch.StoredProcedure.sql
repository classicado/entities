USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE       PROCEDURE [dbo].[GetRequestOwnershipFileListSearch]
(
    @RequestOwnershipID int = 0, 
    @MasterOwnershipID int = 0,
	@IncludeDeleted int = 0
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestOwnershipFileID],
        [RequestOwnershipID],
		0 as [MasterOwnershipID],
        [SupportingDocumentTypeID],
        (SELECT [Name] 
            FROM MDSupportingdocumenttype t
            WHERE t.SupportingDocumentTypeID = f.SupportingDocumentTypeID
        ) AS 'SupportingDocumentType',
        [Name],
        [FileSize],
        [UploadedBy],
        [FileSizeKB],
        [FileURL],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
		ISNULL([DeletedByUserID],0) AS [DeletedByUserID],
		ISNULL([DeletedDate], '1900/01/01') AS [DeletedDate],
        [Deleted],
        [Verified],
        --[DateOnPOA],
        --[ExpiryOfPOA],
        --[IsPOACertifiedByCommissionerOfOath],
        --[CommissionerOfOathName],
        --[POASignedByOnDate],
        [Comment],
        MasterOwnershipFileID,
        ISNULL([SubmitDate], '1900/01/01') AS [SubmitDate] 
 
        ,IsNull(IsActive,0) as IsActive
        ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
        ,IsNull(DocumentValidationID,0) as DocumentValidationID 


    FROM [RequestOwnershipFile] f
    WHERE  RequestOwnershipID = @RequestOwnershipID
        AND ( Deleted = 0 OR @IncludeDeleted = 1)
		

    UNION ALL

    SELECT
        0 AS [RequestOwnershipFileID],
        0 AS [RequestOwnershipID],
		 f.[MasterOwnershipID],
         [SupportingDocumentTypeID],
        (SELECT [Name] 
            FROM MDSupportingdocumenttype t
            WHERE t.SupportingDocumentTypeID = f.SupportingDocumentTypeID
        ) AS 'SupportingDocumentType',
        [Name],
        [FileSize],
        [UploadedBy],
        [FileSizeKB],
        [FileURL],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
		ISNULL([DeletedByUserID],0) AS [DeletedByUserID],
		ISNULL([DeletedDate], '1900/01/01') AS [DeletedDate],
        [Deleted],
        [Verified],
        --[DateOnPOA],
        --[ExpiryOfPOA],
        --[IsPOACertifiedByCommissionerOfOath],
        --[CommissionerOfOathName],
        --[POASignedByOnDate],
        [Comment],
        MasterOwnershipFileID,
        '1900/01/01' AS [SubmitDate] 

        ,IsNull(IsActive,0) as IsActive
        ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
        ,IsNull(DocumentValidationID,0) as DocumentValidationID 
    FROM [MasterOwnershipFile] f
    WHERE @MasterOwnershipID > 0 AND (  MasterOwnershipID = @MasterOwnershipID)
        AND (Deleted = 0 OR @IncludeDeleted = 1)
		and f.MasterOwnershipFileID not in (
			SELECT r.MasterOwnershipFileID
			FROM [RequestOwnershipFile] r
			WHERE (  RequestOwnershipID = @RequestOwnershipID) 
		)
		
    ORDER BY
        [Name]
END
GO
