USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityLocationMasterData]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Gets location master data for commodities
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityLocationMasterData]
     @DistrictID INT
AS
BEGIN
    SET NOCOUNT ON;
	
	SELECT 
		m.MunicipalityID as ID,
		m.Name,
		m.Code,
		null Parent,
		'Municipality' [Type],
		0 Orderby
	FROM MDMunicipality m WITH (NOLOCK)
	JOIN MDDistrict d WITH (NOLOCK) ON d.DistrictID = m.DistrictID AND d.DistrictID = @DistrictID
	UNION
	SELECT 
		c.CityID as ID,
		c.Name,
		c.Code,
		m.Code Parent,
		'City' [Type],
		1 Orderby
	FROM MDCity c WITH (NOLOCK)
	JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = c.MunicipalityID AND m.DistrictID = @DistrictID
	UNION
	SELECT
		s.SuburbID as ID,
		s.Name,
		s.Code,
		c.Code as Parent,
		'Suburb' [Type],
		2 Orderby
	FROM MDSuburb s WITH (NOLOCK)
	JOIN MDCity c WITH (NOLOCK) on c.CityID = s.CityID
	JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = c.MunicipalityID AND m.DistrictID = @DistrictID
	UNION
	SELECT 
		w.WardID as ID,
		w.Code Name,
		w.WardCode Code,
		s.Code Parent,
		'Ward' [Type],
		3 Orderby
	FROM MDWard w WITH (NOLOCK)
	JOIN MDSuburb s WITH (NOLOCK) ON s.SuburbID = w.SuburbID
	JOIN MDCity c WITH (NOLOCK) on c.CityID = s.CityID
	JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = c.MunicipalityID AND m.DistrictID = @DistrictID
	ORDER BY OrderBy ASC
END

GO
