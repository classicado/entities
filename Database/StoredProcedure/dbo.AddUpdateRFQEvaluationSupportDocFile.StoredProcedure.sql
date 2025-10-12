USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQEvaluationSupportDocFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Boipelo Phiri
-- eDITED date: 2025 - 02 -26
-- Description:	Inserts or updates a RFQAwardingFile
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateRFQEvaluationSupportDocFile]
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
    @RFQEvaluationSupportDocumentTypeTitle varchar(500),
    @MDRFQEvaluationSupportDocumentTypeID int,
    @RFQAwardingFileIDOut int OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;

    IF (@RFQAwardingFileID = 0)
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
            [Deleted],
            [RFQEvaluationSupportDocumentTypeTitle],
            [MDRFQEvaluationSupportDocumentTypeID]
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
            @Deleted,
            @RFQEvaluationSupportDocumentTypeTitle,
            @MDRFQEvaluationSupportDocumentTypeID
        );

        SET @RFQAwardingFileIDOut = SCOPE_IDENTITY();
    END
    ELSE
    BEGIN
        UPDATE [dbo].[RFQAwardingFile]
        SET
            [RFQID] = @RFQID,
            [FileSize] = @FileSize,
            [FileURL] = @FileURL,
            [CreatedUserID] = @CreatedUserID,
            [CSDRFQCode] = @CSDRFQCode,
            [CreatedDate] = @CreatedDate,
            [EditUserID] = @EditUserID,
            [EditDate] = @EditDate,
            [Deleted] = @Deleted,
            [RFQEvaluationSupportDocumentTypeTitle] = @RFQEvaluationSupportDocumentTypeTitle,
            [MDRFQEvaluationSupportDocumentTypeID] = @MDRFQEvaluationSupportDocumentTypeID
        WHERE
            RFQAwardingFileID = @RFQAwardingFileID;

        SET @RFQAwardingFileIDOut = @RFQAwardingFileID;
    END
END
GO
