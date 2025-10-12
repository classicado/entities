USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowSystemSectorElementsCharterScoreThresholdBBBEE]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the BBBEE Sector Elements CharterScore Threshold
-- ==========================================================================

CREATE PROCEDURE [dbo].[KnowSystemSectorElementsCharterScoreThresholdBBBEE]

AS
BEGIN
	SET NOCOUNT ON;

		SELECT  ssec.[SystemSectorElementsCharterScoreThresholdID]
			   --,ssec.[SectorElementsID]
			   ,mdse.Name AS SectorElements
			   --,ssec.[SectorCharterID]
			   ,mdsc.Name AS SectorCharter
			   --,ssec.[EnterpriseTypeID]
			   ,mdet.Name AS EnterpriseType
			   ,ssec.[OldTotalScoreMax]
			   ,ssec.[OldBonusScoreMax]
			   ,ssec.[NewTotalScoreMax]
			   ,ssec.[NewBonusScoreMax]
			   ,ssec.[IsActive]
		  FROM [SystemSectorElementsCharterScoreThreshold] ssec
  INNER JOIN   [dbo].[MDBBBEESectorElements] mdse ON mdse.SectorElementsID = ssec.SectorElementsID
  INNER JOIN   [dbo].[MDBBBEESectorCharter] mdsc ON mdsc.SectorCharterID = ssec.SectorCharterID
  INNER JOIN   [dbo].[MDBBBEEEnterpriseType] mdet ON mdet.EnterpriseTypeID = ssec.EnterpriseTypeID

END
GO
