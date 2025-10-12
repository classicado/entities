USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all BulkFile for the search criteria
-- [dbo].[GetBulkFileList] @BulkFileJobID = 3392 , @FileNumber = 6 , @BatchNumber = 6 
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileList]
(
	@BulkFileJobID int = null,
	@FileNumber int = null,
	@BatchNumber int = null
)
AS
BEGIN
	SET NOCOUNT ON;
	 
	SELECT
        [BulkFileID],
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
        
	FROM
        [BulkFile]
	WHERE
		
		(@BatchNumber is not null and  (
			[BulkFileJobID]  = @BulkFileJobID AND [BatchNumber] =  @BatchNumber
		))
		OR 
		(@FileNumber is not null and  (
			[BulkFileJobID]  = @BulkFileJobID AND [FileNumber] =  @FileNumber
		))
	ORDER BY
		[BulkFileJobID]
END
GO
