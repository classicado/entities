USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBBBEEFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[AddUpdateMasterBBBEEFile]
(
    @MasterBBBEEFileID int,
    @MasterBBBEEDetailsID int,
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
	@Comment varchar(500),
	@DeletedByUserID int,
    @DeletedDate datetime,
	@MDValidationStatusID int,
	@IsActive int,
   @MasterBBBEEFileIDOut int Output
    
)
AS
BEGIN
    SET NOCOUNT ON;

--Check to insert
IF(@MasterBBBEEFileID = 0)
BEGIN

INSERT INTO [dbo].[MasterBBBEEFile]
(
    [MasterBBBEEDetailsID],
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
	--[MDValidationStatusID],
	--[IsActive],
    [Comment],
	[DeletedByUserID],
    [DeletedDate],
	[MDValidationStatusID],
	[IsActive]
	--[RequestBBBEEDetailsID]
    
)
VALUES
(
    @MasterBBBEEDetailsID,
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
	--@MDValidationStatusID,
	--@IsActive,
    @Comment,
	@DeletedByUserID,
    @DeletedDate,
	@MDValidationStatusID,
	@IsActive
	--@RequestBBBEEDetailsID

)

SET @MasterBBBEEFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MasterBBBEEFile]
SET
    [MasterBBBEEDetailsID] = @MasterBBBEEDetailsID,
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
	--[MDValidationStatusID] = @MDValidationStatusID,
	--[IsActive] = @IsActive,
    [Comment] = @Comment,
	[DeletedByUserID] = @DeletedByUserID,
    [DeletedDate] = @DeletedDate,
	[MDValidationStatusID] =	@MDValidationStatusID,
	[IsActive] = @IsActive
	--[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID
    --SubmitDate = @SubmitDate
    
WHERE
    MasterBBBEEFileID = @MasterBBBEEFileID
    

SET @MasterBBBEEFileIDOut = @MasterBBBEEFileID

END
END
GO
