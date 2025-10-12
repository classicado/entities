USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateBulkFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a BulkFile
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateBulkFile]
(
    @BulkFileID int,
    @FileName varchar(30)  = null,
    @FileNumber int  = null,
    @Version int  = null,
    @BulkType varchar(10)  = null,
    @ReturnContacts bit = null,
    @ReturnAddresses bit = null,
    @ReturnBankAccounts bit = null,
    @ReturnCommodities bit = null,
    @XMLFileSize varchar(10) = null,
    @ZipFileSize varchar(10) = null,
    @IsFileCreated bit = null,
    @IsFileMovedToDestination bit = null,
    @IsArchived bit = null,
    @SupplierCount varchar(20) = null,
    @WriteDuration varchar(30) = null,
    @CompressionDuration varchar(30) = null,
    @CreatedDate datetime = null,
    @EditDate datetime = null,
    @BulkFileJobID int = null,
    @BatchNumber int = null,
    @BulkFileIDOut int = null  Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BulkFileID = 0)
BEGIN

INSERT INTO [dbo].[BulkFile]
(
    [FileName],
    [FileNumber],
    [BatchNumber],
    [Version],
    [BulkType],
    [ReturnContacts],
    [ReturnAddresses],
    [ReturnBankAccounts],
    [ReturnCommodities],
    [XMLFileSize],
    [ZipFileSize],
    [IsFileCreated],
    [IsFileMovedToDestination],
    [IsArchived],
    [SupplierCount],
    [WriteDuration],
    [CompressionDuration],
    [CreatedDate],
    [EditDate],
    [BulkFileJobID]
    
)
VALUES
(
    @FileName,
    @FileNumber,
    @BatchNumber,
    @Version,
    @BulkType,
    @ReturnContacts,
    @ReturnAddresses,
    @ReturnBankAccounts,
    @ReturnCommodities,
    @XMLFileSize,
    @ZipFileSize,
    @IsFileCreated,
    @IsFileMovedToDestination,
    @IsArchived,
    @SupplierCount,
    @WriteDuration,
    @CompressionDuration,
    @CreatedDate,
    @EditDate,
    @BulkFileJobID
    
)

SET @BulkFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[BulkFile]
SET
    [FileName] =  ISNULL(@FileName,FileName), 
    [FileNumber] = ISNULL(@FileNumber,FileNumber), 
    [BatchNumber] = ISNULL(@BatchNumber,BatchNumber), 
    [Version] = ISNULL(@Version,Version),
    [BulkType] = ISNULL(@BulkType,BulkType),
    [ReturnContacts] = ISNULL(@ReturnContacts,ReturnContacts),
    [ReturnAddresses] = ISNULL(@ReturnAddresses,ReturnAddresses),
    [ReturnBankAccounts] = ISNULL(@ReturnBankAccounts,ReturnBankAccounts),
    [ReturnCommodities] = ISNULL(@ReturnCommodities,ReturnCommodities),
    [XMLFileSize] = ISNULL(@XMLFileSize,XMLFileSize),
    [ZipFileSize] = ISNULL(@ZipFileSize,ZipFileSize),
    [IsFileCreated] = ISNULL(@IsFileCreated,IsFileCreated),
    [IsFileMovedToDestination] = ISNULL(@IsFileMovedToDestination,IsFileMovedToDestination),
    [IsArchived] = ISNULL(@IsArchived,IsArchived),
    [SupplierCount] = ISNULL(@SupplierCount,SupplierCount),
    [WriteDuration] = ISNULL(@WriteDuration,WriteDuration),
    [CompressionDuration] = ISNULL(@CompressionDuration,CompressionDuration),
    [CreatedDate] = ISNULL(@CreatedDate,CreatedDate),
    [EditDate] = ISNULL(@EditDate,EditDate),
    [BulkFileJobID] = ISNULL(@BulkFileJobID,BulkFileJobID)
    
WHERE
    BulkFileID = @BulkFileID
    

SET @BulkFileIDOut = @BulkFileID

END
END
GO
