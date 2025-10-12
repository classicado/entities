USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[DocumentMatchData]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- Optimized DocumentMatchData View with reduced redundancy and improved performance
CREATE   VIEW [dbo].[DocumentMatchData]
AS
WITH AddressData AS (
    -- Base CTE for all address-related document data
    SELECT 
        poa.MasterAddressFileID AS DocumentID,
        msi.SupplierNumber,
        msd.TradingName,
        msd.LegalName,
        /*Isnull(msd.SACompanyNumber 
                    ,isnull(  msd.SAIDNumber
                            ,isnull(  msd.ForeignIDNumber
                                ,isnull(  msd.ForeignPassportNumber
                                    ,isnull(  msd.SATrustRegistrationNumber
                                        ,isnull(  msd.ForeignTrustRegistrationNumber
                ,''))))) ) as ID,*/
        CASE 
            WHEN NULLIF(LTRIM(RTRIM(msd.SACompanyNumber)), '') IS NOT NULL THEN msd.SACompanyNumber
            WHEN NULLIF(LTRIM(RTRIM(msd.SAIDNumber)), '') IS NOT NULL THEN msd.SAIDNumber
            WHEN NULLIF(LTRIM(RTRIM(msd.ForeignIDNumber)), '') IS NOT NULL THEN msd.ForeignIDNumber
            WHEN NULLIF(LTRIM(RTRIM(msd.ForeignPassportNumber)), '') IS NOT NULL THEN msd.ForeignPassportNumber
            WHEN NULLIF(LTRIM(RTRIM(msd.SATrustRegistrationNumber)), '') IS NOT NULL THEN msd.SATrustRegistrationNumber
            WHEN NULLIF(LTRIM(RTRIM(msd.ForeignTrustRegistrationNumber)), '') IS NOT NULL THEN msd.ForeignTrustRegistrationNumber
            ELSE NULL
        END AS ID,


        C.Name AS AddressTypeName,
        t.Name AS AddressDocumentTypeName,
        B.AddressLine1,
        B.AddressLine2,
        COALESCE(D.Name, 'N/A') AS CountryName,
        COALESCE(F.Name, 'N/A') AS ProvinceName,
        COALESCE(DD.Name, 'N/A') AS DistrictName,
        COALESCE(G.Name, 'N/A') AS MunicipalityName,
        COALESCE(H.Name, 'N/A') AS CityName,
        COALESCE(E.Name, 'N/A') AS SuburbName,
        COALESCE(I.Code, 'N/A') AS WardCode,
        COALESCE(B.PostalCode, 'N/A') AS PostalCode,
        poa.DateOnPOA
    FROM MasterAddressPOAFile poa
        INNER JOIN LinkMasterSupplierAddress A ON A.MasterAddressID = poa.MasterAddressID
        INNER JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = A.MasterSupplierID 
        INNER JOIN MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = A.MasterSupplierID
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
),
DisabilityData AS (
    -- Base CTE for disability/medical document data
    SELECT 
        f.MasterOwnershipFileID AS DocumentID,
        mo.DoctorsName,
        mo.DoctorsSurname,
        mo.PracticeNumber,
        FORMAT(CAST(mo.DateIssued AS DATETIME), 'yyyy-MM-dd') AS FormattedDateIssued,
        t.Name AS DocumentTypeName
    FROM MasterOwnershipFile f 
        INNER JOIN LinkMasterSupplierOwnership l ON l.MasterOwnershipID = f.MasterOwnershipID
        INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = f.MasterOwnershipID  
        INNER JOIN MDSupportingDocumentType t ON t.SupportingDocumentTypeID = f.SupportingDocumentTypeID
    WHERE  f.SupportingDocumentTypeID = 1  -- Medical report/certificate
),
MilitaryData AS (
    -- Base CTE for military document data
    SELECT 
        f.MasterOwnershipFileID AS DocumentID,
        mo.SAIDNumber,
        t.Name AS DocumentTypeName,
        CONCAT(mo.Name, ' ', mo.Surname) AS FullName,
        mo.ForceNumber,
        FORMAT(CAST(mo.DateIssued AS DATETIME), 'yyyy-MM-dd') AS FormattedDateIssued
    FROM MasterOwnershipFile f 
        INNER JOIN LinkMasterSupplierOwnership l ON l.MasterOwnershipID = f.MasterOwnershipID
        INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = f.MasterOwnershipID  
        INNER JOIN MDSupportingDocumentType t ON t.SupportingDocumentTypeID = f.SupportingDocumentTypeID
    WHERE  f.SupportingDocumentTypeID = 2  -- Military service certificate
)



 

-- Address Documents - Supplier Identification
SELECT DocumentID, 'PoA Supplier Identification' AS RuleKey,     CONCAT(
        'Supplier number : ', SupplierNumber,
        '|', 'Legal name : ', LegalName,        
        '|', 'Trading name : ', TradingName, 
        '|', 'ID : ', ID
    ) AS RuleValue
FROM AddressData

UNION ALL -- Address Documents - Address Type
SELECT DocumentID, 'POA document type' AS RuleKey,     CONCAT('Address type : ', AddressTypeName) AS RuleValue
FROM AddressData

UNION ALL -- Address Documents - Document Type
SELECT DocumentID, 'POA document type' AS RuleKey,     CONCAT('Address document type : ', AddressDocumentTypeName) AS RuleValue
FROM AddressData

UNION ALL -- Address Documents - Full Address Details
SELECT DocumentID, 'PoA Address details' AS RuleKey,     CONCAT(
        'Address type : ', AddressTypeName,
        '|', 'Address line 1 : ', AddressLine1,
        '|', 'Address line 2 : ', AddressLine2,
        '|', 'Country : ', CountryName,
        '|', 'Province : ', ProvinceName,
        '|', 'District : ', DistrictName,
        '|', 'Municipality : ', MunicipalityName,
        '|', 'City : ', CityName,
        '|', 'Suburb : ', SuburbName,
        '|', 'Ward : ', WardCode,
        '|', 'Postal code : ', PostalCode  --,
      --  '|', 'Date of the PoA upload : ', DateOnPOA
    ) AS RuleValue
FROM AddressData

UNION ALL -- Address Documents - Document Type
SELECT DocumentID, 'PoA Date issued' AS RuleKey,CONCAT('PoA Date issued : ',DateOnPOA) AS RuleValue
FROM AddressData




UNION ALL -- Disability Documents - Doctor Name
SELECT DocumentID, 'Dr name' AS RuleKey,     CONCAT('Dr name : ', DoctorsName) AS RuleValue
FROM DisabilityData

UNION ALL -- Disability Documents - Doctor Surname
SELECT DocumentID, 'Dr surname' AS RuleKey,     CONCAT('Dr surname : ', DoctorsSurname) AS RuleValue
FROM DisabilityData

UNION ALL -- Disability Documents - Practice Number
SELECT DocumentID, 'Dr practice number' AS RuleKey,     CONCAT('Dr practice number : ', PracticeNumber) AS RuleValue
FROM DisabilityData

UNION ALL -- Disability Documents - Date Issued
SELECT DocumentID, 'Date issued' AS RuleKey,     CONCAT('Date issued : ', FormattedDateIssued) AS RuleValue
FROM DisabilityData

UNION ALL -- Disability Documents - Document Type
SELECT DocumentID, 'Document type' AS RuleKey,     CONCAT('Document type : ', DocumentTypeName) AS RuleValue
FROM DisabilityData







UNION ALL -- Military Documents - ID Number
SELECT DocumentID, 'MV Identification number' AS RuleKey,     CONCAT('MV Identification number : ', SAIDNumber) AS RuleValue
FROM MilitaryData

UNION ALL -- Military Documents - Document Type
SELECT DocumentID, 'MV Document type' AS RuleKey,     CONCAT('MV Document type : ', DocumentTypeName) AS RuleValue
FROM MilitaryData

UNION ALL -- Military Documents - Name and Surname
SELECT DocumentID, 'MV Name and Surname' AS RuleKey,     CONCAT('MV Name and Surname : ', FullName) AS RuleValue
FROM MilitaryData

UNION ALL -- Military Documents - Force Number
SELECT DocumentID, 'Force number' AS RuleKey,     CONCAT('Force number : ', ForceNumber) AS RuleValue
FROM MilitaryData

UNION ALL -- Military Documents - Date Issued
SELECT DocumentID, 'MV Date issued' AS RuleKey,     CONCAT('MV Date issued : ', FormattedDateIssued) AS RuleValue
FROM MilitaryData


GO
