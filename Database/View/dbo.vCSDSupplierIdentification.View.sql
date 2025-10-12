USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vCSDSupplierIdentification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vCSDSupplierIdentification]
AS
	SELECT DISTINCT
              msi.[SupplierNumber] [SupplierNumber]
              ,msi.[SupplierRegistrationSecurityNumber] [UniqueRegistrationReferenceNumber]
              ,CASE WHEN msi.[IsActive]= 0 THEN 'false' WHEN msi.[IsActive]= 1 THEN 'true' END AS  [IsActive]
              ,msi.[SupplierInactiveReason] [SupplierInactiveReason]
              ,msi.[SupplierInactiveDate] [SupplierInactiveDate]
			  ,mdstatus.Name [SupplierState]
              ,CASE WHEN msi.[IsAssociated]= 0 THEN 'false' WHEN msi.[IsAssociated]= 1 THEN 'true' END AS [IsAssociated]
              ,mdsc.Name [SupplierType]
              ,mdssc.Name [SupplierSubType]
              ,mdgt.Name [GovernmentType]
              ,mdc.Name [CountryOfOrigin]
			  ,ms.LegalName
              ,ms.[TradingName] [TradingName]
              ,mdit.Name [IDType]
              ,ms.[SAIDNumber] [SAIDNumber]
              ,ms.[ForeignIDNumber] [ForeignIDNumber]
              ,ms.[ForeignPassportNumber] [ForeignPassportNumber]
              ,ms.[WorkPermitNumber] [WorkPermitNumber]
              ,ms.[SACompanyNumber] [SACompanyNumber]
              ,ms.[RegistrationDate] [RegistrationDate]
              ,ms.[ForeignCompanyRegistrationNumber] [ForeignCompanyRegistrationNumber]
              ,ms.[SATrustRegistrationNumber] [SATrustRegistrationNumber]
              ,ms.ForeignTrustRegistrationNumber  [ForeignTrustRegistrationNumber]
			  ,ms.NonProfitOrganisationNumber  [NonProfitOrganisationNumber]
              ,ms.OoSIDNumber  [OoSIDNumber]
			  ,ms.[DateOperationsStarted]  [DateOperationsStarted]
              ,Case when msi.HaveBankAccount = 1 then 'true'  when msi.HaveBankAccount = 0 then 'false' end [HaveBankAccount]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN 'Not applicable'  ELSE mdbs.Name END [BusinessStatus]
              ,ms.LastValidationDate  [BusinessStatusLastVerificationDate]
			  ,CASE WHEN ms.IsListedOnStockExchange= 0 THEN 'false' WHEN  ms.IsListedOnStockExchange= 1 THEN 'true' END AS [IsListedOnStockExchange] -- v2 2017-01-14
			  ,CASE WHEN ms.IsOwnedByNaturalSAPerson= 0 THEN 'false' WHEN  ms.IsOwnedByNaturalSAPerson= 1 THEN 'true' END AS [IsOwnedByNaturalSAPerson] -- v2 2017-01-14
				,MDTU.Name  AS [TotalAnnualTurnover]
				,ms.FinancialYearStartDate [FinancialYearStartDate]
              ,msi.[CreatedDate] [CreatedDate]
              ,msi.[EditDate] [EditDate]
			  FROM
              [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
       INNER JOIN [dbo].[MDSupplierClassification] mdsc WITH (NOLOCK) ON mdsc.SupplierClassificationID = ms.SupplierClassificationID
       INNER JOIN [dbo].[MDSupplierSubClassification] mdssc WITH (NOLOCK) ON mdssc.SupplierSubClassificationID = ms.SupplierSubClassificationID
       INNER JOIN [dbo].[MDGovernmentType] mdgt WITH (NOLOCK) ON mdgt.GovernmentTypeID = ms.GovernmentTypeID
	   INNER JOIN [dbo].[MDCountry] mdc WITH (NOLOCK) ON mdc.CountryID = ms.CountryOfOriginID
       INNER JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.IDTypeID = ms.IDTypeID
       LEFT JOIN [dbo].[MDBusinessStatus] mdbs WITH (NOLOCK) ON mdbs.BusinessStatusID = ms.BusinessStatusID 
	   LEFT JOIN dbo.MDSupplierState mdstatus WITH (NOLOCK) ON mdstatus.SupplierStateID=msi.SupplierStateID
	   LEFT JOIN DBO.MDBBBEETotalAnnualTurnover MDTU ON MDTU.TotalAnnualTurnoverID=MS.TotalAnnualTurnoverID



GO
