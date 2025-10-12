USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCriteriaByCSDRFQCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRFQCriteriaByCSDRFQCode]
    @CSDRFQCode UNIQUEIDENTIFIER
AS
BEGIN
    SELECT 
        rc.CriteriaID,
        rc.CriteriaDescription,
        rc.Weight
    FROM 
        RFQCriteria rc
    INNER JOIN 
        RFQ r ON rc.RFQID = r.RFQID
    WHERE 
        r.CSDRFQCode = @CSDRFQCode AND rc.Deleted = 0
    ORDER BY 
        rc.CriteriaID;
END;
GO
