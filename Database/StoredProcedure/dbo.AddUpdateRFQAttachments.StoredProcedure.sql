USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQAttachments]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateRFQAttachments]
(
    @AttachmentsTable dbo.RFQCriteriaAttachmentsType READONLY -- Pass the table-valued parameter
)
AS
BEGIN
    SET NOCOUNT ON;

    -- Insert or update RFQ Criteria Attachments
    MERGE INTO dbo.RFQCriteriaAttachments AS target
    USING @AttachmentsTable AS source
    ON target.AttachmentID = source.AttachmentID AND target.CriteriaID = source.CriteriaID -- Match on AttachmentID and CriteriaID
    WHEN MATCHED THEN
        UPDATE SET 
            target.Heading = source.Heading,
            target.Content = source.Content,
            target.EditedUserID = source.EditedUserID,
            target.EditedDate = GETDATE()
    WHEN NOT MATCHED BY TARGET THEN
        INSERT 
        (
            RFQID, CriteriaID, Heading, Content, CreatedUserID, CreatedDate, EditedUserID, EditedDate
        )
        VALUES 
        (
            source.RFQID, source.CriteriaID, source.Heading, source.Content, source.CreatedUserID, GETDATE(), source.EditedUserID, GETDATE()
        );

  

END;
GO
