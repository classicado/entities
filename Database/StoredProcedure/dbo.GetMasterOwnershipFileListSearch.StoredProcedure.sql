USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all GetMasterOwnershipFileListSearch for the search criteria
-- =============================================
CREATE         PROCEDURE [dbo].[GetMasterOwnershipFileListSearch]
(
	@MasterOwnershipID int
)
AS
BEGIN
	SET NOCOUNT ON;
 
	SELECT
        [MasterOwnershipFileID],
        [MasterOwnershipID],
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
        [Deleted],
        [Verified],
        [Comment],
        [DeletedByUserID],
        [DeletedDate]
        
        ,IsNull(IsActive,0) as IsActive
        ,IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
        ,IsNull(DocumentValidationID,0) as DocumentValidationID

	FROM
        [MasterOwnershipFile] f
	WHERE [MasterOwnershipID] =  @MasterOwnershipID --and Deleted =0
	ORDER BY
		[Name]
END
GO
