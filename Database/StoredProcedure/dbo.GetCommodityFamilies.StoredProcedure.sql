USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityFamilies]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity family master data
-- =======================================================================

CREATE PROCEDURE [dbo].[GetCommodityFamilies]
	@SegmentID int
AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT
		f.CommodityFamilyID,
		f.Code,
		f.Name,
		s.Code SegmentCode,
		s.Name SegmentName
	FROM MDCommodityFamily f WITH (NOLOCK)
		JOIN MDCommoditySegment s WITH (NOLOCK) ON f.SegmentID = s.CommoditySegmentID AND s.CommoditySegmentID = @SegmentID
	WHERE
		f.IsActive =1
	ORDER BY f.Name
END

GO
