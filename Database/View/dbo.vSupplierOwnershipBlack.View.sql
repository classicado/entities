USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierOwnershipBlack]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





CREATE VIEW [dbo].[vSupplierOwnershipBlack]
AS

SELECT 
	MSI.MasterSupplierIdentificationID
	,MSI.SupplierNumber
	,MSD.LegalName
	,MDSC.Name [Supplier Type]
	,MDSSC.Name [Supplier Sub Type]
	,MDGT.Name [Government Type]
	,O1.[Black Ownership]
	,O1.[PPPFA Black Owned]
	FROM MasterSupplierIdentification MSI
		INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
		LEFT JOIN MDSupplierClassification MDSC ON MDSC.SupplierClassificationID=MSD.SupplierClassificationID
		LEFT JOIN MDSupplierSubClassification MDSSC ON MDSSC.SupplierSubClassificationID=MSD.SupplierSubClassificationID
		LEFT JOIN MDGovernmentType MDGT ON MDGT.GovernmentTypeID=MSD.GovernmentTypeID
		OUTER APPLY
			(
				SELECT SUM(MO1.OwnershipPercentage) [Black Ownership]
					,iif(SUM(MO1.OwnershipPercentage)>=50.5,'Black Owned','Not Black Owned') [PPPFA Black Owned]
					FROM LinkMasterSupplierOwnership LO1
				INNER JOIN MasterOwnership MO1 ON MO1.MasterOwnershipID=LO1.MasterOwnershipID
				LEFT JOIN MDEthnicGroup MDE ON MDE.EthnicGroupID=MO1.EthnicGroupID
				WHERE LO1.MasterSupplierID=MSI.MasterSupplierIdentificationID
					AND MDE.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
				GROUP BY LO1.MasterSupplierID
			)O1

GO
