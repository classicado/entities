USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterAddressPOAFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a MasterAddressPOAFile
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateMasterAddressPOAFile]
(
    @MasterAddressFileID int,
    @MasterAddressID int,
    @AddressDocumentTypeId int,
    @Name varchar(255),
    @FileSize int,
    @UploadedBy varchar(255),
    @FileSizeKB varchar(255),
    @FileURL varchar(255),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @Verified bit,
    @DateOnPOA datetime,
    @ExpiryOfPOA datetime,
    @IsPOACertifiedByCommissionerOfOath bit,
    @CommissionerOfOathName varchar(255),
    @POASignedByOnDate datetime,
    @Comment varchar(500),
    @DeletedByUserID int,
    @DeletedDate datetime,
    @IsActive bit = 1,
    @MasterAddressFileIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterAddressFileID = 0)
BEGIN

INSERT INTO [dbo].[MasterAddressPOAFile]
(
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
    IsActive
)
VALUES
(
    @MasterAddressID,
    @AddressDocumentTypeId,
    @Name,
    @FileSize,
    @UploadedBy,
    @FileSizeKB,
    @FileURL,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted,
    @Verified,
    @DateOnPOA,
    @ExpiryOfPOA,
    @IsPOACertifiedByCommissionerOfOath,
    @CommissionerOfOathName,
    @POASignedByOnDate,
    @Comment,
    @DeletedByUserID,
    @DeletedDate,
    @IsActive
    
)

SET @MasterAddressFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MasterAddressPOAFile]
SET
    [MasterAddressID] = @MasterAddressID,
    [AddressDocumentTypeId] = @AddressDocumentTypeId,
    [Name] = @Name,
    [FileSize] = @FileSize,
    [UploadedBy] = @UploadedBy,
    [FileSizeKB] = @FileSizeKB,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted,
    [Verified] = @Verified,
    [DateOnPOA] = @DateOnPOA,
    [ExpiryOfPOA] = @ExpiryOfPOA,
    [IsPOACertifiedByCommissionerOfOath] = @IsPOACertifiedByCommissionerOfOath,
    [CommissionerOfOathName] = @CommissionerOfOathName,
    [POASignedByOnDate] = @POASignedByOnDate,
    [Comment] = @Comment,
    [DeletedByUserID] = @DeletedByUserID,
    [DeletedDate] = @DeletedDate,
    IsActive = @IsActive
    
WHERE
    MasterAddressFileID = @MasterAddressFileID
    

SET @MasterAddressFileIDOut = @MasterAddressFileID

END
END
GO
