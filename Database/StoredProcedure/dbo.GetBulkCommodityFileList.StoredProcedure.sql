USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkCommodityFileList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetBulkCommodityFileList]
(
	@BulkFileJobID int = null,
	@FileNumber int = null,
	@BatchNumber int = null
)
AS
BEGIN
	SET NOCOUNT ON;
	 
	SELECT
        [BulkCommodityFileID],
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
        
	FROM
        [BulkCommodityFile]
	WHERE
		
		(@BatchNumber is not null and  (
			[BulkCommodityFileJobID]  = @BulkFileJobID AND [BatchNumber] =  @BatchNumber
		))
		OR 
		(@FileNumber is not null and  (
			[BulkCommodityFileJobID]  = @BulkFileJobID AND [FileNumber] =  @FileNumber
		))
	ORDER BY
		[BulkCommodityFileJobID]
END
GO
