USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBBBEEFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified MasterBBBEEPOAFile
-- =============================================
CREATE   PROCEDURE [dbo].[GetMasterBBBEEFileDetails]
(
    @MasterBBBEEFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterBBBEEFileID],
        [MasterBBBEEDetailsID],
        --[BBBEEDocumentTypeId],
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
        [MasterBBBEEFile]
	WHERE
		MasterBBBEEFileID = @MasterBBBEEFileID
        
END
GO
