USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetGoalsByOOsRFQCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetGoalsByOOsRFQCode]
   
    @CSDRFQCode UNIQUEIDENTIFIER
AS
BEGIN
    SELECT 
        rg.GoalID,
        rg.[Description] AS GoalDescription,
        rg.[Points] AS GoalPoints
    FROM 
        RFQGoals rg
    INNER JOIN 
        RFQ r ON rg.RFQID = r.RFQID
    WHERE 
       
         r.CSDRFQCode = @CSDRFQCode
		 AND rg.Deleted = 0
    ORDER BY 
        rg.GoalID;
END;
GO
