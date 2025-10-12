USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCriteriaEntriesByCSDRFQCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCriteriaEntriesByCSDRFQCode]
    @CSDRFQCode UNIQUEIDENTIFIER
AS
BEGIN
    SELECT 
        rce.CriteriaEntryID,
        rce.CriteriaID,
        rce.Description,
        rce.Value
    FROM 
        RFQCriteriaEntry rce
    INNER JOIN 
        RFQ r ON rce.RFQID = r.RFQID
    WHERE 
        r.CSDRFQCode = @CSDRFQCode AND rce.Deleted = 0
    ORDER BY 
        rce.CriteriaEntryID;
END;
GO
