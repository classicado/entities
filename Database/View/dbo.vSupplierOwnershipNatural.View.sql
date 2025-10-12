USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierOwnershipNatural]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO







CREATE VIEW [dbo].[vSupplierOwnershipNatural]
AS

SELECT 
	MSI.MasterSupplierIdentificationID
	,MSI.SupplierNumber
	,MSD.LegalName
	,MO.MasterOwnershipID
	,MDC.Name [Country]
	,MDI.Name [ID Type]
	,MDS.Name [Director Status]
	,MDSC.Name [Supplier Type]
	,MDSSC.Name [Supplier Sub Type]
	,MDGT.Name [Government Type]
	,MO.SAIDNumber [SA ID Number]
	,MO.ForeignIDNUmber [Foreign ID Number]
	,MO.ForeignPassportNumber [Foreign Passport Number]
	,MO.WorkPermitNumber [Work Permit Number]
	,MO.Name
	,MO.Surname
	,MO.AppointmentDate
	,MO.IsActive
	,MO.CreatedDate
	,MO.EditDate
	,MO.LastValidationDate
	,MO.IsOwner
	,MO.CellphoneNumber
	,MO.Email
	,MDE.Name [Ethnicity]
	,MDG.Name [Gender]
	,MO.OwnershipPercentage
	,X.ProvinceName [Province]
	,X.DistrictName [District]
	,X.MunicipalityName [Municipality]
	,X.CityName [City]
	,X.SuburbName [Suburb]
	,MDSU.[Rural] 
	,MDSU.[Township] 
	,CASE mdsu.Rural WHEN 1 THEN 1 
         ELSE 
			CASE mdsu.Township WHEN 1 THEN 1
      END END as [Rural OR Township]
	,IIF(OYOUTH.Code IS NULL,0,1) [Youth]
	,IIF(OMIL.Code IS NULL,0,1) [Military]
	,IIF(ODISABLED.Code IS NULL,0,1) [Disabled]
	FROM MasterOwnership MO
		INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterOwnershipID=MO.MasterOwnershipID
		INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID=LO.MasterSupplierID
		INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
		LEFT JOIN MDSupplierClassification MDSC ON MDSC.SupplierClassificationID=MSD.SupplierClassificationID
		LEFT JOIN MDSupplierSubClassification MDSSC ON MDSSC.SupplierSubClassificationID=MSD.SupplierSubClassificationID
		LEFT JOIN MDGovernmentType MDGT ON MDGT.GovernmentTypeID=MSD.GovernmentTypeID
		LEFT JOIN MDIDType MDI ON MDI.IDTypeID=MO.IDTypeID
		LEFT JOIN MDCountry MDC ON MDC.CountryID=MO.CountryID
		LEFT JOIN MDDirectorStatus MDS ON MDS.DirectorStatusID=MO.DirectorStatusID
		LEFT JOIN MDEthnicGroup MDE ON MDE.EthnicGroupID=MO.EthnicGroupID
		LEFT JOIN MDGender MDG ON MDG.GenderID=MO.GenderID
		LEFT JOIN MDSuburb MDSU ON MDSU.SuburbID=MO.SuburbID
		OUTER APPLY --SINCE THERE ARE MANY WARDS FOR A SUBURB
			(
				SELECT TOP 1 * FROM vFTSMDLocalityXML V
				WHERE V.SuburbID=MO.SuburbID
			)X
		OUTER APPLY --GET YOUTH
			(
				SELECT TOP 1 MDD.* FROM LinkMasterOwnershipDemographics L
					INNER JOIN MDDemographics MDD ON MDD.DemographicsID=L.DemographicsID
				WHERE L.MasterOwnershipID=MO.MasterOwnershipID AND MDD.EventCode='DEM_YOUTH'
			)OYOUTH
		OUTER APPLY --GET MILITARY
			(
				SELECT TOP 1 MDD.* FROM LinkMasterOwnershipDemographics L
					INNER JOIN MDDemographics MDD ON MDD.DemographicsID=L.DemographicsID
				WHERE L.MasterOwnershipID=MO.MasterOwnershipID AND MDD.EventCode='DEM_MILITARY_VETERANS'
			)OMIL
		OUTER APPLY --GET DISABLED
			(
				SELECT TOP 1 MDD.* FROM LinkMasterOwnershipDemographics L
					INNER JOIN MDDemographics MDD ON MDD.DemographicsID=L.DemographicsID
				WHERE L.MasterOwnershipID=MO.MasterOwnershipID AND MDD.EventCode='DEM_PEOPLE_DISABLED'
			)ODISABLED






GO
