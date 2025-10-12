USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetChildsCommodity]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity master data
-- =======================================================================

CREATE PROCEDURE [dbo].[GetChildsCommodity]
	@ParentCode varchar(100) = null,
	@CommoditySearchPhrase varchar(500)
AS
BEGIN
	SET NOCOUNT ON;
		
		IF (@ParentCode IS NULL)
		BEGIN
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			--AND cl.Code IS NULL
			and cl.Code = @ParentCode
			And cl.Name LIKE '%' + @CommoditySearchPhrase + '%'
			UNION
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)

			And c.Name LIKE '%' + @CommoditySearchPhrase + '%'
			UNION
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			And f.Name LIKE '%' + @CommoditySearchPhrase + '%'
			ORDER BY c.Name ASC
		END
		ELSE
		BEGIN
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			--AND cl.Code IS NULL
			and cl.Code = @ParentCode
			And cl.Name LIKE '%' + @CommoditySearchPhrase + '%'
			UNION
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			--AND cl.Code IS NULL
			and cl.Code = @ParentCode
			And c.Name LIKE '%' + @CommoditySearchPhrase + '%'
			UNION
						SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			--AND cl.Code IS NULL
			and cl.Code = @ParentCode
			And f.Name LIKE '%' + @CommoditySearchPhrase + '%'

			UNION
			  SELECT
				c.CommodityID as ID
				,c.Name
				,c.Code
			FROM MDCommodity c WITH (NOLOCK)
			JOIN MDCommodityClass cl WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID and c.IsActive = 1 and cl.IsActive = 1
			JOIN MDCommodityFamily f WITH (NOLOCK) ON cl.FamilyID = f.CommodityFamilyID and f.IsActive = 1
			JOIN MDCommoditySegment s WITH (NOLOCK) ON s.CommoditySegmentID = f.SegmentID and s.IsActive = 1
			WHERE c.CommodityID NOT IN (SELECT 
											cgi.CommodityID
										FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
										JOIN RequestCommodityGroup cg WITH (NOLOCK) ON cg.RequestCommodityGroupID = cgi.RequestCommodityGroupID AND cg.RequestCommodityID = 0)
			--AND cl.Code IS NULL
			and cl.Code = @ParentCode
			And s.Name LIKE '%' + @CommoditySearchPhrase + '%'
			ORDER BY c.Name ASC
		END

END
GO
