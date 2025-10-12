USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAddressPOAFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects the details for the specified MasterAddressPOAFile
-- =============================================
CREATE   PROCEDURE [dbo].[GetMasterAddressPOAFileDetails]
(
    @MasterAddressFileID int
    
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
        [DeletedDate],
        IsActive ,
        IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
    FROM
        [MasterAddressPOAFile] f
    WHERE
        MasterAddressFileID = @MasterAddressFileID
        
END
GO
