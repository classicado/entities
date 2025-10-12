USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vFTSMDLocalityXML2]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vFTSMDLocalityXML2]
WITH SCHEMABINDING
AS
SELECT        dbo.MDCountry.CountryID, dbo.MDCountry.Name AS CountryName, dbo.MDCountry.Code AS CountryCode, dbo.MDProvince.ProvinceID, dbo.MDProvince.Name AS ProvinceName, 
                         dbo.MDProvince.Code AS ProvinceCode, dbo.MDDistrict2.DistrictID, dbo.MDDistrict2.Name AS DistrictName, dbo.MDDistrict2.Code AS DistrictCode, dbo.MDMunicipality2.MunicipalityID, 
                         dbo.MDMunicipality2.Name AS MunicipalityName, dbo.MDMunicipality2.Code AS MunicipalityCode, dbo.MDCity2.CityID, dbo.MDCity2.Name AS CityName, dbo.MDCity2.Code AS CityCode, dbo.MDSuburb2.SuburbID, 
                         dbo.MDSuburb2.Name AS SuburbName, dbo.MDSuburb2.Code AS SuburbCode, dbo.MDWard2.WardID, dbo.MDWard2.Code AS WardNumber, dbo.MDWard2.WardCode
						 ,CONCAT(MDCountry.Name,', ',MDProvince.Name,', ',MDDistrict2.Name,', ',MDMunicipality2.Name,', ',MDCity2.Name,', ',MDSuburb2.Name,', ',MDWard2.Code) FullLocalityName
FROM            dbo.MDWard2 INNER JOIN
                         dbo.MDSuburb2 ON dbo.MDWard2.SuburbID = dbo.MDSuburb2.SuburbID INNER JOIN
                         dbo.MDCity2 ON dbo.MDSuburb2.CityID = dbo.MDCity2.CityID INNER JOIN
                         dbo.MDMunicipality2 ON dbo.MDCity2.MunicipalityID = dbo.MDMunicipality2.MunicipalityID INNER JOIN
                         dbo.MDDistrict2 ON dbo.MDMunicipality2.DistrictID = dbo.MDDistrict2.DistrictID INNER JOIN
                         dbo.MDProvince ON dbo.MDDistrict2.ProvinceID = dbo.MDProvince.ProvinceID INNER JOIN
                         dbo.MDCountry ON dbo.MDProvince.CountryID = dbo.MDCountry.CountryID
GO
