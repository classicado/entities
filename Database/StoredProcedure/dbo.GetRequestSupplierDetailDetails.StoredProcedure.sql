USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierDetailDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects the details for the specified RequestSupplierDetail
-- Usage: EXEC [dbo].[GetRequestSupplierDetailDetails] 1
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierDetailDetails]
    @RequestSupplierDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[RequestSupplierDetailID]
        ,A.[RequestSupplierIdentificationID]
        ,A.[SupplierClassificationID]
        ,A.[SupplierSubClassificationID]
        ,A.[GovernmentTypeID]
        ,A.[IDTypeID]
        ,A.[CountryOfOriginID]
        ,A.[BusinessStatusID]
        ,A.[LegalName]
        ,A.[TradingName]
		,A.[CIPCSuppliedTradingName]
        ,A.[SAIDNumber]
        ,A.[ForeignIDNumber]
        ,A.[ForeignPassportNumber]
        ,A.[WorkPermitNumber]
        ,A.[SACompanyNumber]
        ,A.[ForeignCompanyRegistrationNumber]
        ,A.[InternationalSecuritiesIdentificationNumber]
        ,A.[SATrustRegistrationNumber]
        ,A.[ForeignTrustRegistrationNumber]
        ,A.[AccountingOfficerInternalIdentificationNumber]
        ,A.[NonProfitOrganisationNumber]
        ,A.[RegistrationDate]
		,A.[TotalAnnualTurnoverID]
		,A.[FinancialYearStartDate]
        ,A.[CreatedUserID]
        ,A.[CreatedDate]
        ,A.[EditUserID]
        ,A.[EditDate]
        ,A.[MasterSupplierDetailID]
		,B.[Code] [SupplierSubClassificationCode]
		,A.[LastValidationDate]
		,A.[IsListedOnStockExchange]
		,A.[IsOwnedByNaturalSAPerson]
		,A.OoSIDNumber
		,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate]
    FROM
        [dbo].[RequestSupplierDetail] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDSupplierSubClassification] B WITH(NOLOCK) ON B.[SupplierSubClassificationID] = A.[SupplierSubClassificationID]
    WHERE
        [RequestSupplierDetailID] = @RequestSupplierDetailID;
END
GO
