USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierIdentification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier identification 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierIdentification]
AS
	SELECT DISTINCT
              msi.[SupplierNumber] [SupplierNumber]
              ,msi.[SupplierRegistrationSecurityNumber] [UniqueRegistrationReferenceNumber]
              ,CASE WHEN msi.[IsActive]= 0 THEN 'false' WHEN msi.[IsActive]= 1 THEN 'true' END AS  [IsActive]
              ,msi.[SupplierInactiveReason] [SupplierInactiveReason]
              ,msi.[SupplierInactiveDate] [SupplierInactiveDate]
			  ,mdstatus.Code [SupplierStateCode]
              ,CASE WHEN msi.[IsAssociated]= 0 THEN 'false' WHEN msi.[IsAssociated]= 1 THEN 'true' END AS [IsAssociated]
              ,mdsc.[Code] [SupplierTypeCode]
              ,mdssc.[Code] [SupplierSubTypeCode]
              ,mdgt.[Code] [GovernmentTypeCode]
              ,mdc.[Code] [CountryOfOriginCode]
			  ,ms.LegalName
              ,ms.[TradingName] [TradingName]
              ,mdit.[Code] [IDTypeCode]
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
              ,'FuturePlaceHolder'  [OoSIDNumber]
			  ,ms.[DateOperationsStarted]  [DateOperationsStarted]
              ,Case when msi.HaveBankAccount = 1 then 'true'  when msi.HaveBankAccount = 0 then 'false' end [HaveBankAccount]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN '0'  ELSE mdbs.Code END [BusinessStatusCode]
              ,ms.LastValidationDate  [BusinessStatusLastVerificationDate]
			  ,CASE WHEN ms.IsListedOnStockExchange= 0 THEN 'false' WHEN  ms.IsListedOnStockExchange= 1 THEN 'true' END AS [IsListedOnStockExchange] -- v2 2017-01-14
			  ,CASE WHEN ms.IsOwnedByNaturalSAPerson= 0 THEN 'false' WHEN  ms.IsOwnedByNaturalSAPerson= 1 THEN 'true' END AS [IsOwnedByNaturalSAPerson] -- v2 2017-01-14
				,MDTU.Code  AS [TotalAnnualTurnoverCode]
				,ms.FinancialYearStartDate [FinancialYearStartDate]
			  ,'FuturePlaceHolder' [Field1] 
			  ,'FuturePlaceHolder' [Field2]
			  ,'FuturePlaceHolder' [Field3]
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

	   --where msi.SupplierNumber='MAAA0000001'

GO
