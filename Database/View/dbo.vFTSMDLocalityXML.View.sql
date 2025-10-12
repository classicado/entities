USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vFTSMDLocalityXML]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE VIEW [dbo].[vFTSMDLocalityXML]
WITH SCHEMABINDING
AS
SELECT        dbo.MDCountry.CountryID, dbo.MDCountry.Name AS CountryName, dbo.MDCountry.Code AS CountryCode, dbo.MDProvince.ProvinceID, dbo.MDProvince.Name AS ProvinceName, 
                         dbo.MDProvince.Code AS ProvinceCode, dbo.MDDistrict.DistrictID, dbo.MDDistrict.Name AS DistrictName, dbo.MDDistrict.Code AS DistrictCode, dbo.MDMunicipality.MunicipalityID, 
                         dbo.MDMunicipality.Name AS MunicipalityName, dbo.MDMunicipality.Code AS MunicipalityCode, dbo.MDCity.CityID, dbo.MDCity.Name AS CityName, dbo.MDCity.Code AS CityCode, dbo.MDSuburb.SuburbID, 
                         dbo.MDSuburb.Name AS SuburbName, dbo.MDSuburb.Code AS SuburbCode, dbo.MDWard.WardID, dbo.MDWard.Code AS WardNumber, dbo.MDWard.WardCode
						 ,CONCAT(MDCountry.Name,', ',MDProvince.Name,', ',MDDistrict.Name,', ',MDMunicipality.Name,', ',MDCity.Name,', ',MDSuburb.Name,', ',MDWard.Code) FullLocalityName
FROM            dbo.MDWard INNER JOIN
                         dbo.MDSuburb ON dbo.MDWard.SuburbID = dbo.MDSuburb.SuburbID INNER JOIN
                         dbo.MDCity ON dbo.MDSuburb.CityID = dbo.MDCity.CityID INNER JOIN
                         dbo.MDMunicipality ON dbo.MDCity.MunicipalityID = dbo.MDMunicipality.MunicipalityID INNER JOIN
                         dbo.MDDistrict ON dbo.MDMunicipality.DistrictID = dbo.MDDistrict.DistrictID INNER JOIN
                         dbo.MDProvince ON dbo.MDDistrict.ProvinceID = dbo.MDProvince.ProvinceID INNER JOIN
                         dbo.MDCountry ON dbo.MDProvince.CountryID = dbo.MDCountry.CountryID
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
/****** Object:  Index [idx_vFTSMDLocalityXML_FullLocalityName]    Script Date: 2025-10-12 12:09:40 PM ******/
CREATE UNIQUE CLUSTERED INDEX [idx_vFTSMDLocalityXML_FullLocalityName] ON [dbo].[vFTSMDLocalityXML]
(
	[WardID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = OFF, ALLOW_PAGE_LOCKS = OFF, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
