USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierSIFlag]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO










-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier GovEmp flag and dept
-- =============================================

create VIEW [dbo].[vSupplierSIFlag]
AS

SELECT DISTINCT
		A.SupplierNumber
		,a.IsActive
		,a.CreatedDate
		,a.EditDate
		,a.SupplierInactiveReason
		,a.MasterSupplierIdentificationID
		,D.Value [FlagValue]
		,E.Name [FlagName]
		,convert(date,D.LastValidationDate) [LastValidationDate]
		,h.Department
		,b.LegalName
		,b.TradingName
		,sc.Name [SupplierClassification]
		,sc.SupplierClassificationID
		,ssc.Name [SupplierSubClassification]
		,ssc.SupplierSubClassificationID
		,mdg.Name [GovernmentType]
		,mdg.GovernmentTypeID
		,b.SAIDNumber
		,b.SACompanyNumber
		,b.ForeignCompanyRegistrationNumber
		,b.ForeignIDNumber
		,b.ForeignPassportNumber
		,b.WorkPermitNumber
		,b.ForeignTrustRegistrationNumber
		,b.NonProfitOrganisationNumber
		,b.SATrustRegistrationNumber
     FROM
        [dbo].[MasterSupplierIdentification] A
	 INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	 INNER JOIN [dbo].[LinkMasterSupplierSupplierFlag] C ON C.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
     INNER JOIN [dbo].[MasterSupplierFlag] D ON D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
                                                 AND D.[SubsetID] = 1 -- Supplier Identification
	INNER JOIN dbo.MDSupplierFlag E on E.SupplierFlagID=D.SupplierFlagTypeID
	inner join MasterGovEmployeeDepartment H on h.MasterSupplierFlagID=d.MasterSupplierFlagID
		 inner join MDSupplierClassification sc on sc.SupplierClassificationID=b.SupplierClassificationID
	 inner join MDSupplierSubClassification ssc on ssc.SupplierSubClassificationID=b.SupplierSubClassificationID
	 inner join MDGovernmentType mdg on mdg.GovernmentTypeID=b.GovernmentTypeID
     WHERE
        A.[IsActive] = 1
				AND A.[SupplierNumber] IS NOT NULL
		AND D.IsActive=1
		and D.Value=1










GO
