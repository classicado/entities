USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnershipFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[AddUpdateRequestOwnershipFile]
(
    @RequestOwnershipFileID int,
    @RequestOwnershipID int,
    @SupportingDocumentTypeId int,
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
    @Comment varchar(500),
    @MasterOwnershipFileID int= null,
    @SubmitDate datetime= '1900/01/01',
    @RequestOwnershipFileIDOut int Output
    
)
AS
BEGIN
    SET NOCOUNT ON;

--Check to insert
IF(@RequestOwnershipFileID = 0)
BEGIN

INSERT INTO [dbo].[RequestOwnershipFile]
(
    [RequestOwnershipID],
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
    MasterOwnershipFileID,
    SubmitDate
)
VALUES
(
    @RequestOwnershipID,
    @SupportingDocumentTypeId,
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
    @Comment,
    @MasterOwnershipFileID,
    @SubmitDate
)

SET @RequestOwnershipFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestOwnershipFile]
SET
    [RequestOwnershipID] = @RequestOwnershipID,
    SupportingDocumentTypeId = @SupportingDocumentTypeId,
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
    [Comment] = @Comment,

    MasterOwnershipFileID = @MasterOwnershipFileID,
    SubmitDate = @SubmitDate
    
WHERE
    RequestOwnershipFileID = @RequestOwnershipFileID
    

SET @RequestOwnershipFileIDOut = @RequestOwnershipFileID

END
END
GO
