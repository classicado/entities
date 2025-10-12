USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vCSDSupplierAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vCSDSupplierAddress]
AS
SELECT 
	MSI.SupplierNumber
	,MSI.MasterSupplierIdentificationID
	,ma.MasterAddressID
	,ma.AddressLine1
	,ma.AddressLine2
	,ma.PostalCode
	,MSI.IsActive [SupplierActive]
	,ma.IsActive [AddressActive]
	,P.Name Province
	,D.Name District
	,M.Name Municipality
	,CI.Name City
	,S.Name Suburb
	,C.Name Country
	,mdw.Code WardCode
	,mdat.Name [AddressType]
	,ma.IsPreferred
	,ma.SameAsDelivery
	,ma.SameAsPayment
	,ma.SameAsPhysical
	,ma.SameAsPostal
	,ma.CreatedDate
	,ma.EditDate
FROM MasterSupplierIdentification MSI
INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
inner join LinkMasterSupplierAddress LA on LA.MasterSupplierID=MSI.MasterSupplierIdentificationID
INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
left JOIN MDCountry C ON MA.CountryID = C.CountryID
left JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
left JOIN MDDistrict D ON MA.DistrictID = D.DistrictID 
left JOIN MDMunicipality M ON MA.MunicipalityID=M.MunicipalityID
left JOIN MDCity CI ON MA.CityID = CI.CityID
left JOIN MDSuburb S ON MA.SuburbID = S.SuburbID 
left join MDAddressType mdat on mdat.AddressTypeID=ma.AddressTypeID
left join MDWard mdw on mdw.WardID=ma.WardID
		--WHERE msi.IsActive=1 and msi.SupplierStateID=1




 

GO
