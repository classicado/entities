USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityFamilyCount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity master data for a specific segment and family
-- =======================================================================

CREATE PROCEDURE [dbo].[GetCommodityFamilyCount]
	@RequestSupplierIdentificationID int,
	@MasterSupplierIdentificationID int,
	@FamilyCount INT OUT
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @RequestCount INT = 0;
	DECLARE @MasterCount INT = 0;

	SELECT 
		@RequestCount = COUNT(DISTINCT f.Code)
	FROM 
		MDCommodityFamily f WITH (NOLOCK)
	JOIN MDCommodityClass cl WITH (NOLOCK) ON SUBSTRING(cl.Code, 1, 4) = SUBSTRING(f.Code, 1, 4)
	JOIN MDCommodity mdc WITH (NOLOCK) ON SUBSTRING(mdc.Code, 1, 6) = SUBSTRING(cl.Code, 1, 6)
	JOIN RequestCommodityGroupItem cgi WITH (NOLOCK) ON mdc.CommodityID = cgi.CommodityID
	JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID
	JOIN RequestCommodity c WITH (NOLOCK) ON c.RequestCommodityID = cg.RequestCommodityID
	JOIN LinkRequestSupplierCommodity lrsc WITH (NOLOCK) ON lrsc.RequestCommodityID = c.RequestCommodityID AND (lrsc.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)

	SELECT 
		@MasterCount = COUNT(DISTINCT f.Code)
	FROM 
		MDCommodityFamily f WITH (NOLOCK)
	JOIN MDCommodityClass cl WITH (NOLOCK) ON SUBSTRING(cl.Code, 1, 4) = SUBSTRING(f.Code, 1, 4)
	JOIN MDCommodity mdc WITH (NOLOCK) ON SUBSTRING(mdc.Code, 1, 6) = SUBSTRING(cl.Code, 1, 6)
	JOIN MasterCommodityGroupItem cgi WITH (NOLOCK) ON mdc.CommodityID = cgi.CommodityID
	JOIN MasterCommodityGroup cg WITH (NOLOCK) ON cg.MasterCommodityGroupID = cgi.MasterCommodityGroupID
	JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cg.MasterCommodityID
	JOIN LinkMasterSupplierCommodity lrsc WITH (NOLOCK) ON lrsc.MasterCommodityID = c.MasterCommodityID AND (lrsc.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)

	SET @FamilyCount = @RequestCount + @MasterCount;
END

GO
