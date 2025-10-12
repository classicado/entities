USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMOBSupplierAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vMOBSupplierAddress]
AS
SELECT 
	MSI.SupplierNumber
	,MSI.IsActive
	,MASTERADDRESSSUB.MasterAddressID
	,MASTERADDRESSSUB.IsActive [AddressActive]
	,MASTERADDRESSSUB.ProvinceID
	,MASTERADDRESSSUB.ProvinceName
	,MASTERADDRESSSUB.DistrictName
	,MASTERADDRESSSUB.MunicipalityName
	,MASTERADDRESSSUB.CityName
	,MASTERADDRESSSUB.SuburbName
FROM MasterSupplierIdentification MSI
INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
OUTER APPLY
	(
		SELECT TOP 1
			MA.MasterAddressID
			,MA.IsActive
			,MA.AddressLine1
			,P.ProvinceID
			,P.Name [ProvinceName]
			,D.Name [DistrictName]
			,M.Name [MunicipalityName]
			,C.Name [CityName]
			,S.Name [SuburbName]
		FROM 
		LinkMasterSupplierAddress LA
		INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
		INNER JOIN MDCountry C ON MA.CountryID = C.CountryID
		INNER JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
		INNER JOIN MDDistrict D ON MA.DistrictID = D.DistrictID 
		INNER JOIN MDMunicipality M ON MA.MunicipalityID=M.MunicipalityID
		INNER JOIN MDCity CI ON MA.CityID = CI.CityID
		INNER JOIN MDSuburb S ON MA.SuburbID = S.SuburbID 
		WHERE 
		LA.MasterSupplierID=MSI.MasterSupplierIdentificationID
		ORDER BY MA.AddressTypeID
	) MASTERADDRESSSUB


GO
