USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogBatchDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SafetyNetLogBatch
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogBatchDetails]
(
    @LogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [LogID],
        [BatchNumber],
        [BatchDate],
        [RecordCount],
        [FileName],
        [UploadDownload],
        [IsComplete],
        [Message],
		ISNULL([InterfaceFileVersion], 'V1') AS InterfaceFileVersion,
        ISNULL([SourceSystem], '') AS [SourceSystem]
	FROM
        [SafetyNetLogBatch]
	WHERE
		LogID = @LogID
        
END

GO
