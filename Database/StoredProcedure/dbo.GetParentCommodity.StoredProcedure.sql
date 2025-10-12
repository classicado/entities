USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetParentCommodity]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity master data
-- =======================================================================

CREATE PROCEDURE [dbo].[GetParentCommodity]
(
	@CommoditySearchPhrase varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

			SELECT 
				c.CommodityClassID as ID
				,c.Name
				,c.Code
				,'Class' as [Type]
			FROM MDCommodityClass c WITH (NOLOCK)
			JOIN MDCommodityFamily f WITH (NOLOCK) ON c.FamilyID = f.CommodityFamilyID
			and c.IsActive = 1 and f.IsActive = 1
			WHERE EXISTS (
				SELECT 1
				FROM MDCommodity c WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
				JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1)
				--WHERE c.CommodityID NOT IN (SELECT 
				--								cgi.CommodityID
				--							FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
				--							JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0))
				
			And c.Name LIKE '%' + @CommoditySearchPhrase + '%'
			UNION
						SELECT 
				c.CommodityClassID as ID
				,c.Name
				,c.Code
				,'Class' as [Type]
			FROM MDCommodityClass c WITH (NOLOCK)
			JOIN MDCommodityFamily f WITH (NOLOCK) ON c.FamilyID = f.CommodityFamilyID
			and c.IsActive = 1 and f.IsActive = 1
			WHERE EXISTS (
				SELECT 1
				FROM MDCommodity c WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
				JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1)
				--WHERE c.CommodityID NOT IN (SELECT 
				--								cgi.CommodityID
				--							FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
				--							JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0))
				
			And f.Name LIKE '%' + @CommoditySearchPhrase + '%'
						UNION
						SELECT 
				c.CommodityClassID as ID
				,c.Name
				,c.Code
				,'Class' as [Type]
			FROM MDCommodityClass c WITH (NOLOCK)
			JOIN MDCommodityFamily f WITH (NOLOCK) ON c.FamilyID = f.CommodityFamilyID
			JOIN MDCommoditySegment s with (NOLOCK) ON s.CommoditySegmentID = f.SegmentID and s.IsActive = 1
			and c.IsActive = 1 and f.IsActive = 1
			WHERE EXISTS (
				SELECT 1
				FROM MDCommodity c WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
				JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1)

			And s.Name LIKE '%' + @CommoditySearchPhrase + '%'
END
GO
