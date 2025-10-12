USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSafetyNetLogBatch]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SafetyNetLogBatch
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSafetyNetLogBatch]
(
    @LogID int,
    @BatchNumber int,
    @BatchDate datetime,
    @RecordCount int,
    @FileName varchar(500),
    @UploadDownload varchar(50),
    @IsComplete bit,
    @Message varchar(500),
    @LogIDOut int Output,
    @InterfaceFileVersion Varchar(10) = 'V1',
	@SourceSystem Varchar(10)
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [SafetyNetLogBatch] WHERE [BatchNumber] = @BatchNumber AND [BatchDate] = @BatchDate 
	AND [FileName] = @FileName AND [UploadDownload] = @UploadDownload)
BEGIN

INSERT INTO [dbo].[SafetyNetLogBatch]
(
    [BatchNumber],
    [BatchDate],
    [RecordCount],
    [FileName],
    [UploadDownload],
    [IsComplete],
    [Message],
    [InterfaceFileVersion],
	[SourceSystem]
)
VALUES
(
    @BatchNumber,
    @BatchDate,
    @RecordCount,
    @FileName,
    @UploadDownload,
    @IsComplete,
    @Message,
    @InterfaceFileVersion,
	@SourceSystem
)

SET @LogIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[SafetyNetLogBatch]
SET
    [RecordCount] = @RecordCount,
    [IsComplete] = @IsComplete,
    [Message] = @Message
    
WHERE
    [BatchNumber] = @BatchNumber 
	AND [BatchDate] = @BatchDate 
	AND [FileName] = @FileName
    AND [UploadDownload] = @UploadDownload

SET @LogIDOut = (SELECT TOP 1 LogID FROM [SafetyNetLogBatch] WHERE [BatchNumber] = @BatchNumber 
	AND [BatchDate] = @BatchDate 
	AND [FileName] = @FileName
    AND [UploadDownload] = @UploadDownload)

END
END
GO
