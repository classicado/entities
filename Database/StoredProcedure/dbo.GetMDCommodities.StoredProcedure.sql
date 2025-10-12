USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCommodities]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the relationships between MasterData
-- Usage: EXEC [dbo].[GetMDCommodities]
-- =======================================================================

CREATE PROCEDURE [dbo].[GetMDCommodities]

AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
		CS.CommoditySegmentID,
		CS.Code as SegmentCode,
		CS.name as Segment, 
		CF.CommodityFamilyID,
		CF.Code as FamilyCode, 
		CF.name as Family, 
		CC.CommodityClassID,
		CC.Code as ClassCode, 
		CC.name  as Class,
		C.CommodityID,
		C.Code as CommodityCode, 
		C.name AS Commodity
	FROM 
		[dbo].[MDCommoditySegment] CS WITH (NOLOCK)
	INNER JOIN 
		[dbo].[MDCommodityFamily] CF WITH (NOLOCK) ON CF.SegmentID = CS.CommoditySegmentID
	INNER JOIN 
		[dbo].[MDCommodityClass] CC WITH (NOLOCK) ON CC.FamilyID = CF.CommodityFamilyID
	INNER JOIN 
		[dbo].[MDCommodity] C WITH (NOLOCK) ON C.ClassID = CC.CommodityClassID
	WHERE
		CS.IsActive = 1
		AND CF.IsActive = 1
		AND CC.IsActive = 1
		AND C.IsActive = 1
END

GO
