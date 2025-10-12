USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCriteriaEntryByRFQID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQCriteriaEntryByRFQID]
    @RFQID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
          [CriteriaEntryID]
        , [RFQID]
        , [Description]
        , [Value]
        , [CreatedDate]
        , [EditedDate]
        , [CreatedUserID]
        , [EditedUserID]
        , [CriteriaID]
        , [Deleted]
    FROM [RFQCriteriaEntry]
    WHERE [RFQID] = @RFQID and Deleted = 0;
END;
GO
