USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified BulkFile
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileDetails]
(
    @BulkFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BulkFileID],
        [FileName],
        [FileNumber],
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
		BulkFileID = @BulkFileID
        
END
GO
