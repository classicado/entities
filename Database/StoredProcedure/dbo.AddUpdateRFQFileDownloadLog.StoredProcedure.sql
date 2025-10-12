USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQFileDownloadLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RFQFileDownloadLog
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRFQFileDownloadLog]
(
    @RFQFileDownloadLogID int,
    @RFQFileID int,
    @RFQID int,
    @FileSize int,
    @FileURL varchar(500),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @RFQFileDownloadLogIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RFQFileDownloadLogID= 0)
BEGIN

INSERT INTO [dbo].[RFQFileDownloadLog]
(
    [RFQFileID],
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
    @RFQFileID,
    @RFQID,
    @FileSize,
    @FileURL,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted
    
)

SET @RFQFileDownloadLogIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RFQFileDownloadLog]
SET
    [RFQFileID] = @RFQFileID,
    [RFQID] = @RFQID,
    [FileSize] = @FileSize,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted
    
WHERE
    RFQFileDownloadLogID = @RFQFileDownloadLogID
    

SET @RFQFileDownloadLogIDOut = @RFQFileDownloadLogID

END
END
GO
