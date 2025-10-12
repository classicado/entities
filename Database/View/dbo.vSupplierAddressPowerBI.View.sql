USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierAddressPowerBI]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO








-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier addresses
-- =============================================

CREATE VIEW [dbo].[vSupplierAddressPowerBI]
AS
SELECT 
	MSI.SupplierNumber
	,MSI.MasterSupplierIdentificationID
	,MSI.IsActive
	,MASTERADDRESSSUB.MasterAddressID
	,MASTERADDRESSSUB.IsActive [AddressActive]
	,MASTERADDRESSSUB.ProvinceName
	,MASTERADDRESSSUB.DistrictName
	,MASTERADDRESSSUB.MunicipalityName
	,MASTERADDRESSSUB.CityName
	,MASTERADDRESSSUB.SuburbName
	,MASTERADDRESSSUB.CountryName
	,MASTERADDRESSSUB.PostalCode
	,MASTERADDRESSSUB.IsPreferred
	,msi.CreatedDate
	,msi.EditDate
	,msd.LegalName
	,msd.TradingName
	,c.Name [Supplier Type]
	,SB.Name [Supplier Sub Type]
FROM MasterSupplierIdentification MSI
INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
left join MDSupplierClassification c on c.SupplierClassificationID=msd.SupplierClassificationID
LEFT JOIN MDSupplierSubClassification SB ON SB.SupplierSubClassificationID = MSD.SupplierSubClassificationID
OUTER APPLY
	(
		SELECT TOP 1
			MA.MasterAddressID
			,MA.IsActive
			,MA.AddressLine1
			,C.Name [CountryName]
			,P.Name [ProvinceName]
			,D.Name [DistrictName]
			,M.Name [MunicipalityName]
			,CI.Name [CityName]
			,S.Name [SuburbName]
			,MA.PostalCode 
			,MA.IsPreferred
		FROM LinkMasterSupplierAddress LA
		INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
		INNER JOIN MDCountry C ON MA.CountryID = C.CountryID
		INNER JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
		INNER JOIN MDDistrict D ON MA.DistrictID = D.DistrictID 
		INNER JOIN MDMunicipality M ON MA.MunicipalityID=M.MunicipalityID
		INNER JOIN MDCity CI ON MA.CityID = CI.CityID
		INNER JOIN MDSuburb S ON MA.SuburbID = S.SuburbID 
		WHERE LA.MasterSupplierID=MSI.MasterSupplierIdentificationID
		--AND MA.AddressTypeID=1
		ORDER BY MA.AddressTypeID
	) MASTERADDRESSSUB







GO
