USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogBatchListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SafetyNetLogBatch for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogBatchListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [LogID],
        [BatchNumber],
        [BatchDate],
        [RecordCount],
        [FileName],
        [UploadDownload],
        [IsComplete],
        [Message],
        ISNULL([InterfaceFileVersion], 'V1') AS InterfaceFileVersion
	FROM
        [SafetyNetLogBatch]
	WHERE
		(
			[FileName] Like '%' + @SearchValue + '%'
			OR
			[Message] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[FileName]
END

GO
