USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE       PROCEDURE [dbo].[GetRequestBBBEEFileListSearch] --2059,0,0
(
    @RequestBBBEEDetailsID int = 0, 
    @MasterBBBEEDetailsID int = 0,
	@IncludeDeleted int = 0
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestBBBEEFileID],
        [RequestBBBEEDetailsID],
		0 as [MasterBBBEEDetailsID],
        [CertificateTypeID],
        (SELECT [Name] 
            FROM MDBBBEECertificateType t
            WHERE t.CertificateTypeID = f.CertificateTypeID
        ) AS 'CertificateType',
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
        MasterBBBEEFileID,
        ISNULL([SubmitDate], '1900/01/01') AS [SubmitDate] 
		 ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
		,IsNull(DocumentValidationID,0) as DocumentValidationID 
		,IsNull(IsActive,0) as IsActive
    FROM [RequestBBBEEFile] f
    WHERE  RequestBBBEEDetailsID = @RequestBBBEEDetailsID
        AND ( Deleted = 0 OR @IncludeDeleted = 1)
		

    UNION ALL

    SELECT
        0 AS [RequestBBBEEFileID],
        0 AS [RequestBBBEEDetailsID],
		 f.[MasterBBBEEDetailsID],
         [CertificateTypeID],
        (SELECT [Name] 
            FROM MDBBBEECertificateType t
            WHERE t.CertificateTypeID = f.CertificateTypeID
        ) AS 'CertificateType',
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
        MasterBBBEEFileID,
        '1900/01/01' AS [SubmitDate] 
		 ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
		  ,IsNull(DocumentValidationID,0) as DocumentValidationID
		  ,IsNull(IsActive,0) as IsActive
    FROM [MasterBBBEEFile] f
    WHERE @MasterBBBEEDetailsID > 0 AND (  MasterBBBEEDetailsID = @MasterBBBEEDetailsID)
        AND (Deleted = 0 OR @IncludeDeleted = 1)
		and f.MasterBBBEEFileID not in (
			SELECT r.MasterBBBEEFileID
			FROM [RequestBBBEEFile] r
			WHERE (  RequestBBBEEDetailsID = @RequestBBBEEDetailsID) 
		)
		
    ORDER BY
        [Name]
END
GO
