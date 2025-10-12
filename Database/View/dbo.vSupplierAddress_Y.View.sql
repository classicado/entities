USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierAddress_Y]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO















-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier addresses
-- =============================================

CREATE   VIEW [dbo].[vSupplierAddress_Y]
AS
SELECT 
	MSI.SupplierNumber
	,MSI.MasterSupplierIdentificationID
	,MSI.IsActive
	,MASTERADDRESSSUB.AddressSource
	,MASTERADDRESSSUB.AddressType
	,MASTERADDRESSSUB.MasterAddressID
	,MASTERADDRESSSUB.IsActive [AddressActive]
	,MASTERADDRESSSUB.CreatedDate
	,MASTERADDRESSSUB.EditDate
	,MASTERADDRESSSUB.EditUserID
	,MASTERADDRESSSUB.AddressLine1
	,MASTERADDRESSSUB.AddressLine2
	,MASTERADDRESSSUB.ProvinceName
	,MASTERADDRESSSUB.DistrictName
	,MASTERADDRESSSUB.MunicipalityName
	,MASTERADDRESSSUB.CityName
	,MASTERADDRESSSUB.SuburbName
	,MASTERADDRESSSUB.CountryName
	,MASTERADDRESSSUB.PostalCode
	,MASTERADDRESSSUB.IsPreferred
	,msi.CreatedDate [Supplier CreatedDate]
	,msi.EditDate [SupplierEditDate]
	,msd.LegalName
	,msd.TradingName
	,c.Name [Supplier Type]
FROM MasterSupplierIdentification MSI
INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
left join MDSupplierClassification c on c.SupplierClassificationID=msd.SupplierClassificationID
OUTER APPLY
	(
		SELECT 
			MA.MasterAddressID
			,MA.IsActive
			,MA.CreatedDate
			,MA.EditDate
			,EditUserID
			,MA.AddressLine1
			,ma.AddressLine2
			,C.Name [CountryName]
			,P.Name [ProvinceName]
			,D.Name [DistrictName]
			,M.Name [MunicipalityName]
			,CI.Name [CityName]
			,S.Name [SuburbName]
			,MA.PostalCode 
			,MA.IsPreferred
			,ma.AddressSource
			,dt.Name [AddressType]
		FROM LinkMasterSupplierAddress LA
		INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
		INNER JOIN MDCountry C ON MA.CountryID = C.CountryID
		left JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
		left JOIN MDDistrict D ON MA.DistrictID = D.DistrictID 
		left JOIN MDMunicipality M ON MA.MunicipalityID=M.MunicipalityID
		left JOIN MDCity CI ON MA.CityID = CI.CityID
		left JOIN MDSuburb S ON MA.SuburbID = S.SuburbID 
		left join MDAddressType dt on dt.AddressTypeID = ma.AddressTypeID
		WHERE LA.MasterSupplierID=MSI.MasterSupplierIdentificationID 
		--AND MA.AddressTypeID=1
	--	ORDER BY MA.AddressTypeID
	) MASTERADDRESSSUB






GO
