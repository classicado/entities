USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[DocumentValidationNotification_POA]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     VIEW [dbo].[DocumentValidationNotification_POA]
AS

SELECT 
        poa.MasterAddressFileID AS DocumentID
 
      ,msi.SupplierNumber
      , msi.MasterSupplierIdentificationID
      ,msd.TradingName
      ,msd.LegalName 
  
    ,C.Name  as [Address Type] 
     
    ,B.AddressLine1 AS 'Address line 1'
    ,B.AddressLine2 AS 'Address line 2'
    ,COALESCE(D.Name, 'N/A')  AS 'Country'
    ,COALESCE(E.Name, 'N/A')  AS 'Suburb'
    ,COALESCE(F.Name, 'N/A')  AS 'Province'
    ,COALESCE(DD.Name, 'N/A')  AS 'District'
    ,COALESCE(G.Name, 'N/A') AS 'Municipality'
    ,COALESCE(H.Name, 'N/A')  AS 'City'
    ,COALESCE(I.WardCode, 'N/A') AS 'Ward' 
	,COALESCE(B.PostalCode, 'N/A') AS 'PostalCode'  
    ,poa.ExpiryOfPOA
    ,'TestingOrganofState' as 'ValidatedByOoS'
    ,s.statusName as 'ValidationStatus'
	
FROM MasterAddressPOAFile poa
    INNER JOIN LinkMasterSupplierAddress A ON A.MasterAddressID = poa.MasterAddressID
    INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = A.MasterSupplierID 
    INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = A.MasterSupplierID
    LEFT JOIN MDValidationStatus s on s.MDValidationStatusID = poa.MDValidationStatusID 
    INNER JOIN MasterAddress B ON B.MasterAddressID = A.MasterAddressID
    INNER JOIN MDAddressType C ON C.AddressTypeID = B.AddressTypeID
    INNER JOIN MDAddressDocumentType t ON t.AddressDocumentTypeID = poa.AddressDocumentTypeId 
    INNER JOIN MDCountry D ON D.CountryID = B.CountryID
    LEFT JOIN MDSuburb E ON E.SuburbID = B.SuburbID
    LEFT JOIN MDProvince F ON F.ProvinceID = B.ProvinceID
    LEFT JOIN MDDistrict DD ON DD.DistrictID = B.DistrictID
    LEFT JOIN MDMunicipality G ON G.MunicipalityID = B.MunicipalityID
    LEFT JOIN MDCity H ON H.CityID = B.CityID
    LEFT JOIN MDWard I ON I.WardID = B.WardID
GO
