USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateBulkCommodityFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateBulkCommodityFile]
(
    @BulkFileID int,
    @FileName varchar(30)  = null,
    @FileNumber int  = null,
    @Version int  = null,
    @BulkType varchar(10)  = null,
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

INSERT INTO [dbo].[BulkCommodityFile]
(
    [FileName],
    [FileNumber],
    [BatchNumber],
    [Version],
    [BulkType],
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
    [BulkCommodityFileJobID]
    
)
VALUES
(
    @FileName,
    @FileNumber,
    @BatchNumber,
    @Version,
    @BulkType,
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

UPDATE [dbo].[BulkCommodityFile]
SET
    [FileName] =  ISNULL(@FileName,FileName), 
    [FileNumber] = ISNULL(@FileNumber,FileNumber), 
    [BatchNumber] = ISNULL(@BatchNumber,BatchNumber), 
    [Version] = ISNULL(@Version,Version),
    [BulkType] = ISNULL(@BulkType,BulkType),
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
    [BulkCommodityFileJobID] = ISNULL(@BulkFileJobID,BulkCommodityFileJobID)
    
WHERE
    BulkCommodityFileID = @BulkFileID
    

SET @BulkFileIDOut = @BulkFileID

END
END
GO
