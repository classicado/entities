USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowSouthAfricanGeography]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the relationships between MasterData
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowSouthAfricanGeography]

AS
BEGIN
	SET NOCOUNT ON;

SELECT	 a.Name AS Country
		,b.Name AS Province
		,g.Name AS District
		,c.Name AS Municipality
		,d.Name AS City
		,e.Name AS Suburb
		,F.WardID
		,f.CODE AS Ward
FROM		  [dbo].[MDCountry]  a
INNER JOIN	  [dbo].[MDProvince]  b
	ON		  A.CountryID = B.CountryID
INNER JOIN    MDDistrict g
	ON		  b.ProvinceID = g.ProvinceID
INNER JOIN	  [dbo].[MDMunicipality]  c
	ON		  g.DistrictID = C.DistrictID
INNER JOIN	  [dbo].[MDCity] d
	ON		  C.MunicipalityID = d.MunicipalityID
INNER JOIN	  [dbo].[MDSuburb] e
	ON		  d.CityID = e.CityID
INNER JOIN	  [dbo].[MDWard] f
	ON		  e.SuburbID = f.SuburbID
GROUP BY a.Name,b.Name,g.Name,c.Name,d.Name,e.Name ,f.CODE,F.WardID
ORDER BY b.Name,g.Name,c.Name,d.Name,e.Name,F.WardID asc
 


END

GO
