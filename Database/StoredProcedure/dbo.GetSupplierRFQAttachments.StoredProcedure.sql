USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRFQAttachments]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:        Sinikiwe Nangoku Jumba
-- Create date:   <Create Date>
-- Description:   Retrieves supplier RFQ attachments based on given AttachmentIDs and SupplierNumber
-- ==========================================
CREATE   PROCEDURE [dbo].[GetSupplierRFQAttachments] 
(
    @AttachmentIDs dbo.AttachmentIDTableType READONLY, -- Table-Valued Parameter for multiple AttachmentIDs
    @SupplierNumber VARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        a.AnswerID,
        a.AttachmentID,
        a.Content,
        a.SupplierNumber
    FROM [CSD_RFQ].[dbo].[RFQSupplierCriteriaAttachmentsAnswers] a  
    INNER JOIN CSD_RFQ.dbo.RFQCriteriaAttachments b  
        ON a.AttachmentID = b.AttachmentID
    WHERE a.SupplierNumber = @SupplierNumber
    AND a.AttachmentID IN (SELECT AttachmentID FROM @AttachmentIDs);
END;
GO
