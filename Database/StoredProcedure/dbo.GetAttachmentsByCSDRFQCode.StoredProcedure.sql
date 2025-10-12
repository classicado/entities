USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAttachmentsByCSDRFQCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetAttachmentsByCSDRFQCode]
    @CSDRFQCode UNIQUEIDENTIFIER
AS
BEGIN
    SELECT 
        ra.AttachmentID,
        ra.CriteriaID,
        ra.Heading AS AttachmentHeading,
        ra.Content AS AttachmentContent
    FROM 
        RFQCriteriaAttachments ra
    INNER JOIN 
        RFQ r ON ra.RFQID = r.RFQID
    WHERE 
        r.CSDRFQCode = @CSDRFQCode AND ra.Deleted = 0
    ORDER BY 
        ra.AttachmentID;
END;
GO
