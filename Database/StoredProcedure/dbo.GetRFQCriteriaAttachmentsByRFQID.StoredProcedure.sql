USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCriteriaAttachmentsByRFQID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQCriteriaAttachmentsByRFQID]
    @RFQID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
          [AttachmentID]
        , [RFQID]
        , [Heading]
        , [Content]
        , [CreatedUserID]
        , [CreatedDate]
        , [EditedUserID]
        , [EditedDate]
        , [CriteriaID]
        , [Deleted]
    FROM [RFQCriteriaAttachments]
    WHERE [RFQID] = @RFQID and Deleted = 0;
END;
GO
