USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierAddress_XX_TobeFIXED]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE VIEW [dbo].[vSupplierAddress_XX_TobeFIXED]
AS
 
	SELECT 
		Msi.MasterSupplierIdentificationID
		,msi.suppliernumber
		,MA.MasterAddressID
		,MA.IsActive
		,MA.AddressLine1

		,C.[CountryID]
		,C.Name [CountryName]
		,C.Code [CountryCode]
		,P.[ProvinceID]
		,P.Name [ProvinceName]
		,P.Code [ProvinceCode]
		,D.[DistrictID]
		,D.Name [DistrictName]
		,D.Code [DistrictCode]
		,M.[MunicipalityID]
		,M.Name [MunicipalityName]
		,M.Code [MunicipalityCode]
		,CI.[CityID]
		,CI.Name [CityName]
		,CI.Code [CityCode]
		,S.[SuburbID] 
		,S.Name [SuburbName] 
		,S.Code [SuburbCode] 
		,W.[WardID]
		,W.Code [WardNumber]

		,MA.WardID as MA_WardID

		,MA.PostalCode 
		,MA.IsPreferred
		,MA.CreatedDate as MA_CreatedDate
		,MA.EditDate [AddressEditDate]
		,Msi.EditDate [MsiEditDate]
		,Msi.CreatedDate as MSI_CreatedDate
		,MA.AddressSource
	FROM LinkMasterSupplierAddress LA 
	
	INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = LA.MasterSupplierID
	INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
	INNER JOIN MDCountry C ON MA.CountryID = C.CountryID
	LEFT JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
	
	LEFT JOIN MDDistrict2 D ON MA.DistrictID = D.DistrictID 
	LEFT JOIN MDMunicipality2 M ON MA.MunicipalityID=M.MunicipalityID
	LEFT JOIN MDCity2 CI ON MA.CityID = CI.CityID
	LEFT JOIN MDSuburb2 S ON MA.SuburbID = S.SuburbID 
	LEFT JOIN MDWard2 W ON MA.WardID = W.WardID 

	where 
	 (		msi.EditDate >=  '2024-08-01'
		--and msi.EditDate <  '2024-08-24'
		and msi.CreatedDate >=  '2024-08-01'
		and msi.CreatedDate <  '2024-08-24'
		
	) 	 
 

 


GO
