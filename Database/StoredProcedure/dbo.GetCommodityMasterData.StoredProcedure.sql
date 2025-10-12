USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityMasterData]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity master data for a specific segment and family
-- =======================================================================

CREATE PROCEDURE [dbo].[GetCommodityMasterData]
	@FamilyID int,
	@RequestCommodityID int,
	@ReturnAll bit
AS
BEGIN
	SET NOCOUNT ON;

	IF(@ReturnAll = 1) 
		BEGIN
			SELECT 
				c.CommodityClassID as ID
				,c.Name
				,c.Code
				,null as Parent
				,'Class' as [Type]
				,0 as OrderBy
			FROM MDCommodityClass c WITH (NOLOCK)
			JOIN MDCommodityFamily f WITH (NOLOCK) ON f.CommodityFamilyID = c.FamilyID AND f.CommodityFamilyID = @FamilyID
			AND c.IsActive = 1 AND f.IsActive = 1
			UNION
			SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
				,cl.Code as Parent
				,'Commodity' as [Type]
				,1 as OrderBy
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID AND f.CommodityFamilyID = @FamilyID and f.IsActive = 1
			ORDER BY OrderBy ASC
		END
	ELSE
		BEGIN
			SELECT 
				c.CommodityClassID as ID
				,c.Name
				,c.Code
				,null as Parent
				,'Class' as [Type]
				,0 as OrderBy
			FROM MDCommodityClass c WITH (NOLOCK)
			JOIN MDCommodityFamily f WITH (NOLOCK) ON c.FamilyID = f.CommodityFamilyID AND f.CommodityFamilyID = @FamilyID
			and c.IsActive = 1 and f.IsActive = 1
			WHERE EXISTS (
				SELECT 1
				FROM MDCommodity c WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
				JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID AND f.CommodityFamilyID = @FamilyID and f.IsActive = 1
				WHERE c.CommodityID NOT IN (SELECT 
												cgi.CommodityID
											FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
											JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = @RequestCommodityID))
			UNION
			SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
				,cl.Code as Parent
				,'Commodity' as [Type]
				,1 as OrderBy
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID AND f.CommodityFamilyID = @FamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = @RequestCommodityID)
			ORDER BY OrderBy ASC
		END
END

GO
