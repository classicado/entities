USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQGoalsByRFQID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRFQGoalsByRFQID]
    @RFQID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Select goals associated with the specified RFQID
    SELECT 
        GoalId,
        Description,
        Points
    FROM 
        RFQGoals
    WHERE 
        RFQID = @RFQID;
END;
GO
