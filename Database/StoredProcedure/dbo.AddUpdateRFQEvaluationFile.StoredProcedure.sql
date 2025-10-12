USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQEvaluationFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mphoke Mashabela
-- Create date:
-- Description:	Inserts or updates a RFQAwardingFile
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRFQEvaluationFile]
(
    @RFQAwardingFileID int,
    @RFQID int,
    @FileSize int,
    @FileURL varchar(500),
    @CreatedUserID int,
	@CSDRFQCode uniqueidentifier,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @RFQAwardingFileIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RFQAwardingFileID = 0)
BEGIN

INSERT INTO [dbo].[RFQAwardingFile]
(
   
	[RFQID],
    [FileSize],
    [FileURL],
    [CreatedUserID],
	[CSDRFQCode],
    [CreatedDate],
    [EditUserID],
    [EditDate],
    [Deleted]
    
)
VALUES
(
    @RFQID,
    @FileSize,
    @FileURL,
    @CreatedUserID,
	@CSDRFQCode,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted
    
)

SET @RFQAwardingFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RFQAwardingFile]
SET
    [RFQID] = @RFQID,
    [FileSize] = @FileSize,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
	[CSDRFQCode] =	@CSDRFQCode,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted
    
WHERE
    RFQAwardingFileID = @RFQAwardingFileID
    

SET @RFQAwardingFileIDOut = @RFQAwardingFileID

END
END
GO
