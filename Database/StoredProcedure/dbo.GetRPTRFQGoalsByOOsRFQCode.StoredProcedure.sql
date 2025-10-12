USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRPTRFQGoalsByOOsRFQCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create    PROCEDURE [dbo].[GetRPTRFQGoalsByOOsRFQCode]
   
    @RFQNumber varchar(30)
AS
BEGIN
      SELECT TOP 1
      rg.GoalID,
      rg.[Description] AS GoalDescription,
      rp.RFQID,
      rp.GoalId,
      rp.Description,
      rp.Points,
      rp.TotalPoints,
      rp.People,
      rp.BlackPeople,
      rp.Youth,
      rp.BlackYouth,
      rp.Women,
      rp.BlackWomen,
      rp.Disabled,
      rp.BlackDisabled,
      rp.MilitaryVeterans,
      rp.BlackMilitaryVeterans,
      rp.Cooperatives,
      rp.BlackCooperatives,
      rp.RuralAreasOrTownships,
      rp.BlackRuralAreasOrTownships,
      rp.Other,
      rp.BlackOther,
      rp.EME,
      rp.QSE,
      ProcurementGoal,
      GE,
      rg.[Points] AS GoalPoints
  FROM 
      RFQGoals rg
  INNER JOIN 
      RFQ r ON rg.RFQID = r.RFQID
  INNER JOIN 
      RFQPoints rp ON rp.RFQID = rg.RFQID
  WHERE 
      r.OOsRFQCode = @RFQNumber
      AND rg.Deleted = 0
  ORDER BY 
      rg.GoalID;
END;
GO
