USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRFQCriteriaAttachments]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[UpdateRFQCriteriaAttachments]
    @AttachmentID INT,
    @RFQID INT = NULL,
    @Heading NVARCHAR(255) = NULL,
    @Content NVARCHAR(MAX) = NULL,
    @EditedUserID INT,
    @CriteriaID INT = NULL,
    @Deleted BIT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [CSD_RFQ].[dbo].[RFQCriteriaAttachments]
    SET 
        [Heading] = ISNULL(@Heading, [Heading]),
        [Content] = ISNULL(@Content, [Content]),
        [EditedUserID] = @EditedUserID,
        [EditedDate] = GETDATE(),
        [CriteriaID] = CASE
                    WHEN @CriteriaID = 0 THEN [CriteriaID]
                    ELSE @CriteriaID
                  END,
        [Deleted] = ISNULL(@Deleted, [Deleted])
    WHERE 
        [AttachmentID] = @AttachmentID;
END;
GO
