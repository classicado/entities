USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestAddressPOAFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Inserts or updates a RequestAddressPOAFile
-- =============================================
CREATE     PROCEDURE [dbo].[AddUpdateRequestAddressPOAFile]
(
    @RequestAddressFileID int,
    @RequestAddressID int,
    @AddressDocumentTypeId int,
    @Name varchar(255),
    @FileSize int,
    @UploadedBy varchar(255),
    @FileSizeKB varchar(255),
    @FileURL varchar(255),
    @CreatedUserID int,
    @CreatedDate datetime = '1900/01/01',
    @EditUserID int,
    @EditDate datetime = '1900/01/01',
    @Deleted bit,
    @Verified bit,
    @DateOnPOA datetime= '1900/01/01',
    @ExpiryOfPOA datetime= '1900/01/01',
    @IsPOACertifiedByCommissionerOfOath bit,
    @CommissionerOfOathName varchar(255),
    @POASignedByOnDate datetime= '1900/01/01',
    @Comment varchar(500),
    @MasterAddressFileID int= null,
    @SubmitDate datetime= '1900/01/01',
    @IsActive bit = 1,
    @RequestAddressFileIDOut int Output
    
)
AS
BEGIN
    SET NOCOUNT ON;

--Check to insert
IF(@RequestAddressFileID = 0)
BEGIN

INSERT INTO [dbo].[RequestAddressPOAFile]
(
    [RequestAddressID],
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
    MasterAddressFileID,
    SubmitDate,
    IsActive
)
VALUES
(
    @RequestAddressID,
    @AddressDocumentTypeId,
    @Name,
    @FileSize,
    @UploadedBy,
    @FileSizeKB,
    @FileURL,
    @CreatedUserID,
    GETDATE(),
    @EditUserID,
    GETDATE(),
    @Deleted,
    @Verified,
    @DateOnPOA,
    @ExpiryOfPOA,
    @IsPOACertifiedByCommissionerOfOath,
    @CommissionerOfOathName,
    @POASignedByOnDate,
    @Comment,
    @MasterAddressFileID,
    @SubmitDate,
    @IsActive
)

SET @RequestAddressFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestAddressPOAFile]
SET
    [RequestAddressID] = @RequestAddressID,
    AddressDocumentTypeId = @AddressDocumentTypeId,
    [Name] = @Name,
    [FileSize] = @FileSize,
    [UploadedBy] = @UploadedBy,
    [FileSizeKB] = @FileSizeKB,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
   -- [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = GETDATE(), -- @EditDate,
    [Deleted] = @Deleted,
    [Verified] = @Verified,
    [DateOnPOA] = @DateOnPOA,
    [ExpiryOfPOA] = @ExpiryOfPOA,
    [IsPOACertifiedByCommissionerOfOath] = @IsPOACertifiedByCommissionerOfOath,
    [CommissionerOfOathName] = @CommissionerOfOathName,
    [POASignedByOnDate] = @POASignedByOnDate,
    [Comment] = @Comment,

    MasterAddressFileID = @MasterAddressFileID,
    SubmitDate = @SubmitDate,
    IsActive = @IsActive
    
WHERE
    RequestAddressFileID = @RequestAddressFileID
    

SET @RequestAddressFileIDOut = @RequestAddressFileID

END
END
GO
