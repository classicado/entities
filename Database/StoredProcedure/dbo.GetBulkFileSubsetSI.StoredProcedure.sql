USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetSI]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetDetailsSIbySupplierNumber] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetSI]
    @MasterSupplierNumber VARCHAR(11)
AS
    BEGIN
        SET NOCOUNT ON;
			SET Transaction Isolation Level Read Uncommitted;

        SELECT
			A.MasterSupplierIdentificationID
		   ,A.[SupplierRegistrationSecurityNumber] 'UniqueRegistrationReferenceNumber'
           ,A.[SupplierNumber]
           ,A.[SupplierInactiveReason] 
		   ,CONVERT(varchar,A.SupplierInactiveDate,126) as 'SupplierInactiveDate'  
           ,A.[IsAssociated]
           ,A.[IsActive]
		   ,SC.[SupplierClassificationID]
           ,SC.Code[SupplierTypeCode]
		   ,SC.Name[SupplierTypeName]
		   ,SSC.[SupplierSubClassificationID]
           ,SSC.Code[SupplierSubTypeCode]
		   ,SSC.Name[SupplierSubTypeName]
		   ,C.[GovernmentTypeID]
           ,GT.Code[GovernmentTypeCode]
		   ,GT.Name[GovernmentTypeName]
		   ,C.[IDTypeID]
           ,IDT.Code[IDTypeCode]
		   ,IDT.Name[IDTypeName]
           ,CT.Code[CountryOfOriginCode]
		   ,CT.Name[CountryOfOriginName]
           ,CASE WHEN C.BusinessStatusID = 0 THEN '0'  ELSE BS.Code END [BusinessStatusCode]
           ,CASE WHEN C.BusinessStatusID = 0 THEN  'No Status' ELSE BS.Name  END [BusinessStatusName] 
		   ,IC.Code[IndustryClassificationCode]
		   ,IC.Name[IndustryClassificationName]
           ,C.[LegalName]
           ,C.[TradingName]
           ,C.[SAIDNumber]
		   ,C.[OoSIDNumber]
		   ,C.[NonProfitOrganisationNumber]
           ,C.[ForeignIDNumber]
           ,C.[ForeignPassportNumber]
           ,C.[WorkPermitNumber]
           ,C.[SACompanyNumber]
           ,C.[ForeignCompanyRegistrationNumber]
           ,C.[InternationalSecuritiesIdentificationNumber]
           ,C.[SATrustRegistrationNumber]
           ,C.[ForeignTrustRegistrationNumber]
           ,C.[AccountingOfficerInternalIdentificationNumber]
           ,C.[RegistrationDate]
           ,CONVERT(varchar,C.CreatedDate,126) as 'CreatedDate'
           ,CONVERT(varchar,C.EditDate,126) as 'EditDate'
		   ,C.[LastValidationDate]
		   ,A.[HaveBankAccount]

		   ,MDSS.[Code] 'SupplierStateCode'
		   ,ISNULL(C.[DateOperationsStarted], '1900-01-01') 'DateOperationStarted'
		   ,C.[IsListedOnStockExchange] 'IsListedOnStockExchange'
		   ,C.[IsOwnedByNaturalSAPerson] 'IsOwnedByNaturalSAPerson'
		   ,tat.Code 'TotalAnnualTurnoverCode'
			,C.FinancialYearStartDate
			,'FuturePlaceHolder' AS 'Field1'
			,'FuturePlaceHolder' AS 'Field2'
			,'FuturePlaceHolder' AS 'Field3'
			,CONVERT(varchar,C.[LastValidationDate],126) as   'BusinessStatusLastVerificationDate'
         FROM
            [dbo].[MasterSupplierIdentification] A WITH ( NOLOCK )
        INNER JOIN [dbo].[LinkMasterSupplierIdentification] B WITH ( NOLOCK ) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
        INNER JOIN [dbo].[MasterSupplierDetail] C WITH ( NOLOCK ) ON C.[MasterSupplierDetailID] = B.[MasterSupplierDetailID]
		INNER JOIN [dbo].[MasterIndustryClassification] mic on A.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
		INNER JOIN [dbo].[MDIndustryClassification] IC WITH (NOLOCK) ON IC.IndustryClassificationID = mic.MDIndustryClassificationID and mic.CoreIndustryIndicator = 1
		LEFT JOIN MDSupplierClassification SC WITH (NOLOCK) ON C.SupplierClassificationID = SC.SupplierClassificationID
		LEFT JOIN MDSupplierSubClassification SSC WITH (NOLOCK) ON C.SupplierSubClassificationID = SSC.SupplierSubClassificationID
		LEFT JOIN MDGovernmentType GT WITH (NOLOCK) ON C.GovernmentTypeID = GT.GovernmentTypeID
		LEFT JOIN MDIDType IDT WITH (NOLOCK) ON  C.IDTypeID = IDT.IDTypeID
		LEFT JOIN MDCountry CT WITH (NOLOCK) ON  C.CountryOfOriginID = CT.CountryID
		LEFT JOIN MDBusinessStatus BS WITH (NOLOCK) ON  C.BusinessStatusID = BS.BusinessStatusID
		LEFT JOIN MDSupplierState MDSS WITH (NOLOCK) ON A.SupplierStateID = MDSS.SupplierStateID
		LEFT JOIN [dbo].[MDBBBEETotalAnnualTurnover] tat WITH ( NOLOCK ) ON tat.TotalAnnualTurnoverID = C.TotalAnnualTurnoverID
        WHERE
            A.SupplierNumber = @MasterSupplierNumber;
    END
GO
