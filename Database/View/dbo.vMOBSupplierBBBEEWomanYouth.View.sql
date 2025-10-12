USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMOBSupplierBBBEEWomanYouth]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 09-02-2017
-- Description:	View of supplier BEE demographics
-- =============================================

CREATE VIEW [dbo].[vMOBSupplierBBBEEWomanYouth]
AS
SELECT  
	MDG.Name [Gender]
	,MDE.Name [Ethnicity]
	,BG.Value [GenderCount]
	,MDD.Name [Demographics]
	,BDB.Value [DemoCount]
	,BD.CertificateNumber
	,MSI.SupplierNumber
	--,*
FROM 
	MasterBBBEEDetails BD
	INNER JOIN LinkMasterSupplierBBBEEDetails LB 
		ON LB.MasterBBBEEDetailsID=BD.MasterBBBEEDetailsID
	INNER JOIN MasterSupplierIdentification MSI 
		ON MSI.MasterSupplierIdentificationID=LB.MasterSupplierIdentificationID
	LEFT JOIN MasterBBBEEGenderClassificationDetails BG 
		ON BG.MasterBBBEEDetailsID=BD.MasterBBBEEDetailsID
	LEFT JOIN MasterBBBEEDemographicsBreakdownDetails BDB 
		ON BDB.MasterBBBEEGenderClassificationID=BG.MasterBBBEEGenderClassificationID
	LEFT JOIN MDGender MDG 
		ON MDG.GenderID=BG.GenderID
	LEFT JOIN MDEthnicGroup MDE 
		ON MDE.EthnicGroupID=BG.EthnicGroupID
	LEFT JOIN MDDemographics MDD 
		ON MDD.DemographicsID=BDB.DemographicsID
WHERE 
Bdb.Value <> 0 and Bdb.Value < 10 





GO
