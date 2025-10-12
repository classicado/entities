USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQEvaluationFileDownloadLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RFQFileDownloadLog
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRFQEvaluationFileDownloadLog]
(
    @RFQEvaluationFileDownloadLogID int,
    @RFQAwardingFileID int,
    @RFQID int,
    @FileSize int,
    @FileURL varchar(500),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @RFQEvaluationFileDownloadLogIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RFQEvaluationFileDownloadLogID= 0)
BEGIN

INSERT INTO [dbo].[RFQEvaluationFileDownloadLog]
(
    [RFQAwardingFileID],
    [RFQID],
    [FileSize],
    [FileURL],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate],
    [Deleted]
    
)
VALUES
(
    @RFQAwardingFileID,
    @RFQID,
    @FileSize,
    @FileURL,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted
    
)

SET @RFQEvaluationFileDownloadLogIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RFQEvaluationFileDownloadLog]
SET
    [RFQAwardingFileID] = @RFQAwardingFileID,
    [RFQID] = @RFQID,
    [FileSize] = @FileSize,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted
    
WHERE
    RFQEvaluationFileDownloadLogID = @RFQEvaluationFileDownloadLogID
    

SET @RFQEvaluationFileDownloadLogIDOut = @RFQEvaluationFileDownloadLogID

END
END
GO
