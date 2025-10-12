USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBBBEEFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all GetMasterBBBEEFileListSearch for the search criteria
-- =============================================
CREATE         PROCEDURE [dbo].[GetMasterBBBEEFileListSearch]--1038
(
	@MasterBBBEEDetailsID int
)
AS
BEGIN
	SET NOCOUNT ON;
 
	SELECT
        [MasterBBBEEFileID],
        [MasterBBBEEDetailsID],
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
        [Deleted],
        [Verified],
        [Comment],
        [DeletedByUserID],
        [DeletedDate],
		[IsActive],
		[DocumentValidationID],
		 IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
        
	FROM
        [MasterBBBEEFile] f
	WHERE [MasterBBBEEDetailsID] =  @MasterBBBEEDetailsID --and Deleted =0
	ORDER BY
		[Name]
END
GO
