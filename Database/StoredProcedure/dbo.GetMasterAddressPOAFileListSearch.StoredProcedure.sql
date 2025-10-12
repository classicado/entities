USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAddressPOAFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all MasterAddressPOAFile for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterAddressPOAFileListSearch]
(
	@MasterAddressID int
)
AS
BEGIN
	SET NOCOUNT ON;
 
	SELECT
        [MasterAddressFileID],
        [MasterAddressID],
        [AddressDocumentTypeId],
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
        [DeletedByUserID],
        [DeletedDate]
        
	FROM
        [MasterAddressPOAFile]
	WHERE MasterAddressID = @MasterAddressID and Deleted =0
	ORDER BY
		[Name]
END
GO
