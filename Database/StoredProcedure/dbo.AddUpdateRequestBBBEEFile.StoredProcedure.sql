USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBBBEEFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create         PROCEDURE [dbo].[AddUpdateRequestBBBEEFile]
(
    @RequestBBBEEFileID int,
    @RequestBBBEEDetailsID int,
    @CertificateTypeId int,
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
    --@DateOnPOA datetime= '1900/01/01',
    --@ExpiryOfPOA datetime= '1900/01/01',
    --@IsPOACertifiedByCommissionerOfOath bit,
    --@CommissionerOfOathName varchar(255),
    --@POASignedByOnDate datetime= '1900/01/01',
	@MDValidationStatusID int,
	@IsActive bit,
    @Comment varchar(500),
    @MasterBBBEEFileID int= null,
    @SubmitDate datetime= '1900/01/01',
    @RequestBBBEEFileIDOut int Output
    
)
AS
BEGIN
    SET NOCOUNT ON;

--Check to insert
IF(@RequestBBBEEFileID = 0)
BEGIN

INSERT INTO [dbo].[RequestBBBEEFile]
(
    [RequestBBBEEDetailsID],
    [CertificateTypeId],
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
	[MDValidationStatusID],
	[IsActive],
    [Comment],
    MasterBBBEEFileID,
    SubmitDate
)
VALUES
(
    @RequestBBBEEDetailsID,
    @CertificateTypeId,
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
    --@DateOnPOA,
    --@ExpiryOfPOA,
    --@IsPOACertifiedByCommissionerOfOath,
    --@CommissionerOfOathName,
    --@POASignedByOnDate,
	@MDValidationStatusID,
	@IsActive,
    @Comment,
    @MasterBBBEEFileID,
    @SubmitDate
)

SET @RequestBBBEEFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestBBBEEFile]
SET
    [RequestBBBEEDetailsID] = @RequestBBBEEDetailsID,
    CertificateTypeId = @CertificateTypeId,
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
    --[DateOnPOA] = @DateOnPOA,
    --[ExpiryOfPOA] = @ExpiryOfPOA,
    --[IsPOACertifiedByCommissionerOfOath] = @IsPOACertifiedByCommissionerOfOath,
    --[CommissionerOfOathName] = @CommissionerOfOathName,
    --[POASignedByOnDate] = @POASignedByOnDate,
	[MDValidationStatusID] = @MDValidationStatusID,
	[IsActive] = @IsActive,
    [Comment] = @Comment,

    MasterBBBEEFileID = @MasterBBBEEFileID,
    SubmitDate = @SubmitDate
    
WHERE
    RequestBBBEEFileID = @RequestBBBEEFileID
    

SET @RequestBBBEEFileIDOut = @RequestBBBEEFileID

END
END
GO
