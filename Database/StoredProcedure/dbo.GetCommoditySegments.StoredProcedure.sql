USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommoditySegments]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get commodity segment master data
-- =======================================================================

CREATE PROCEDURE [dbo].[GetCommoditySegments]

AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT 
		s.CommoditySegmentID,
		s.Code,
		s.Name
	FROM MDCommoditySegment s WITH (NOLOCK)
	ORDER BY s.Name
END

GO
