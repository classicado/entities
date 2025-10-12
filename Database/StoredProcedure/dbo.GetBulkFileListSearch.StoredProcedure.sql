USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all BulkFile for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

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
		(
			[BulkFileJobID] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[BulkFileJobID]
END
GO
