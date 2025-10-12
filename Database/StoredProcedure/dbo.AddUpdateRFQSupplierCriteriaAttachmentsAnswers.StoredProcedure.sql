USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQSupplierCriteriaAttachmentsAnswers]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[AddUpdateRFQSupplierCriteriaAttachmentsAnswers]
    @AnswerID UNIQUEIDENTIFIER = NULL,
    @AttachmentID INT,
    @Content NVARCHAR(MAX),
    @CreatedUserID INT,
    @EditedUserID INT = NULL,
    @SupplierNumber NVARCHAR(50) 
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if the provided AnswerID exists
    IF @AnswerID IS NOT NULL AND @AnswerID <> '00000000-0000-0000-0000-000000000000'
    BEGIN
        IF EXISTS (SELECT 1 FROM RFQSupplierCriteriaAttachmentsAnswers WHERE AnswerID = @AnswerID)
        BEGIN
            -- Update Existing Record
            UPDATE RFQSupplierCriteriaAttachmentsAnswers
            SET 
				AnswerID = @AnswerID,
                AttachmentID = @AttachmentID,
                Content = @Content,
                EditedUserID = @EditedUserID,
                EditedDate = GETDATE()
            WHERE AnswerID = @AnswerID;

            RETURN; -- Exit since update is done
        END
    END

    -- If AnswerID was NULL, empty, or not found, insert a new record
    SET @AnswerID = NEWID(); 

    INSERT INTO RFQSupplierCriteriaAttachmentsAnswers (
        AnswerID, AttachmentID, Content, 
        CreatedUserID, CreatedDate, EditedUserID, EditedDate,SupplierNumber
    )
    VALUES (
        @AnswerID, @AttachmentID,@Content,
        @CreatedUserID, GETDATE(), @EditedUserID, GETDATE(),@SupplierNumber
    );
END;
GO
