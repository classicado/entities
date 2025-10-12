USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterOwnershipFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateMasterOwnershipFile]
(
    @MasterOwnershipFileID int,
    @MasterOwnershipID int,
    @SupportingDocumentTypeId int,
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
    --@DateOnPOA datetime,
    --@ExpiryOfPOA datetime,
    --@IsPOACertifiedByCommissionerOfOath bit,
    --@CommissionerOfOathName varchar(255),
    --@POASignedByOnDate datetime,
    @Comment varchar(500),
    @DeletedByUserID int,
    @DeletedDate datetime,
    @MasterOwnershipFileIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterOwnershipFileID = 0)
BEGIN

INSERT INTO [dbo].[MasterOwnershipFile]
(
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
    
)
VALUES
(
    @MasterOwnershipID,
    @SupportingDocumentTypeId,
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
    --@DateOnPOA,
    --@ExpiryOfPOA,
    --@IsPOACertifiedByCommissionerOfOath,
    --@CommissionerOfOathName,
    --@POASignedByOnDate,
    @Comment,
    @DeletedByUserID,
    @DeletedDate
    
)

SET @MasterOwnershipFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MasterOwnershipPOAFile]
SET
    [MasterOwnershipID] = @MasterOwnershipID,
    [SupportingDocumentTypeId] = @SupportingDocumentTypeId,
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
    --[DateOnPOA] = @DateOnPOA,
    --[ExpiryOfPOA] = @ExpiryOfPOA,
    --[IsPOACertifiedByCommissionerOfOath] = @IsPOACertifiedByCommissionerOfOath,
    --[CommissionerOfOathName] = @CommissionerOfOathName,
    --[POASignedByOnDate] = @POASignedByOnDate,
    [Comment] = @Comment,
    [DeletedByUserID] = @DeletedByUserID,
    [DeletedDate] = @DeletedDate
    
WHERE
    MasterOwnershipFileID = @MasterOwnershipFileID
    

SET @MasterOwnershipFileIDOut = @MasterOwnershipFileID

END
END
GO
