USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetDetailsSIbySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-29
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetDetailsSIbySupplierNumberV2] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetDetailsSIbySupplierNumberV2]
    @MasterSupplierNumber VARCHAR(11)
AS
    BEGIN
        SET NOCOUNT ON;
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
        SELECT
			A.MasterSupplierIdentificationID
			,A.[SupplierNumber]
			,A.[SupplierRegistrationSecurityNumber]'UniqueRegistrationReferenceNumber'
			,A.[IsActive]
			,A.[SupplierInactiveReason]
			,A.[SupplierInactiveDate]
			,MDSS.[Code] 'SupplierStateCode'
			,A.[IsAssociated]
			,MDSC.[Code]'SupplierTypeCode'
			,MDSSC.[Code]'SupplierSubTypeCode'
			,MDGT.[Code]'GovernmentTypeCode'
			,MDCT.[Code]'CountryOfOriginCode'
			,C.[LegalName]
			,C.[TradingName]
			,MDIDT.[Code]'IDTypeCode'
			,C.[SAIDNumber]
			,C.[ForeignIDNumber]
			,C.[ForeignPassportNumber]
			,C.[WorkPermitNumber]
			,C.[SACompanyNumber]
			,C.[RegistrationDate]
			,C.[ForeignCompanyRegistrationNumber]
			,C.[SATrustRegistrationNumber]
			,C.[ForeignTrustRegistrationNumber]
			,C.[NonProfitOrganisationNumber]
			,C.OoSIDNumber
			,ISNULL(C.[DateOperationsStarted], '1900-01-01') 'DateOperationStarted'
			,A.[HaveBankAccount] 'HaveBankAccount'
			,MDBS.[Code]'BusinessStatusCode'
			,C.[LastValidationDate] 'BusinessStatusLastVerificationDate'
			,C.[IsListedOnStockExchange] 'IsListedOnStockExchange'
			,C.[IsOwnedByNaturalSAPerson] 'IsOwnedByNaturalSAPerson'
			,tat.Code 'TotalAnnualTurnoverCode'
			,C.FinancialYearStartDate
			,'FuturePlaceHolder' AS 'Field1'
			,'FuturePlaceHolder' AS 'Field2'
			,'FuturePlaceHolder' AS 'Field3'
			,C.[CreatedDate] 'CreatedDate'
			,C.[EditDate] 'EditDate'
         FROM
            [dbo].[MasterSupplierIdentification] A WITH ( NOLOCK )
        INNER JOIN [dbo].[LinkMasterSupplierIdentification] B WITH ( NOLOCK ) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
        INNER JOIN [dbo].[MasterSupplierDetail] C WITH ( NOLOCK ) ON C.[MasterSupplierDetailID] = B.[MasterSupplierDetailID]
		INNER JOIN [dbo].[MasterIndustryClassification] mic on A.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
		INNER JOIN [dbo].[MDIndustryClassification] IC WITH (NOLOCK) ON IC.IndustryClassificationID = mic.MDIndustryClassificationID and mic.CoreIndustryIndicator = 1
		LEFT JOIN [dbo].[MDBBBEETotalAnnualTurnover] tat WITH ( NOLOCK ) ON tat.TotalAnnualTurnoverID = C.TotalAnnualTurnoverID
		LEFT JOIN MDSupplierState MDSS WITH (NOLOCK) ON A.SupplierStateID = MDSS.SupplierStateID
		LEFT JOIN MDSupplierClassification MDSC WITH (NOLOCK) ON C.SupplierClassificationID = MDSC.SupplierClassificationID
		LEFT JOIN MDSupplierSubClassification MDSSC WITH (NOLOCK) ON C.SupplierSubClassificationID = MDSSC.SupplierSubClassificationID
		LEFT JOIN MDGovernmentType MDGT WITH (NOLOCK) ON C.GovernmentTypeID = MDGT.GovernmentTypeID
		LEFT JOIN MDIDType MDIDT WITH (NOLOCK) ON C.IDTypeID = MDIDT.IDTypeID
		LEFT JOIN MDCountry MDCT WITH (NOLOCK) ON C.CountryOfOriginID = MDCT.CountryID
		LEFT JOIN MDBusinessStatus MDBS WITH (NOLOCK) ON C.BusinessStatusID = MDBS.BusinessStatusID		
        WHERE
            A.SupplierNumber = @MasterSupplierNumber;
    END
GO
