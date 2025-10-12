USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetMasterOwnershipFileDetails]
(
    @MasterOwnershipFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterOwnershipFileID],
        [MasterOwnershipID],
        [SupportingDocumentTypeId],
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
        --[DateOnPOA],
        --[ExpiryOfPOA],
        --[IsPOACertifiedByCommissionerOfOath],
        --[CommissionerOfOathName],
        --[POASignedByOnDate],
        [Comment],
        [DeletedByUserID],
        [DeletedDate]
        
	FROM
        [MasterOwnershipFile]
	WHERE
		MasterOwnershipFileID = @MasterOwnershipFileID
        
END
GO
