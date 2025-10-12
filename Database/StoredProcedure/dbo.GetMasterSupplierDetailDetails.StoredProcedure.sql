USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterSupplierDetail
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailDetails]
    @MasterSupplierDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MasterSupplierDetailID]
        ,[MasterSupplierIdentificationID]
        ,[SupplierClassificationID]
        ,[SupplierSubClassificationID]
        ,[GovernmentTypeID]
        ,[IDTypeID]
        ,[CountryOfOriginID]
        ,[BusinessStatusID]
		,[IndustryClassificationID]
        ,[LegalName]
        ,[TradingName]
		,[CIPCSuppliedTradingName]
        ,[SAIDNumber]
        ,[ForeignIDNumber]
        ,[ForeignPassportNumber]
        ,[WorkPermitNumber]
        ,[SACompanyNumber]
        ,[ForeignCompanyRegistrationNumber]
        ,[InternationalSecuritiesIdentificationNumber]
        ,[SATrustRegistrationNumber]
        ,[ForeignTrustRegistrationNumber]
        ,[AccountingOfficerInternalIdentificationNumber]
        ,[RegistrationDate]
		,[TotalAnnualTurnoverID]
		,[FinancialYearStartDate]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
		,[LastValidationDate]
		,OoSIDNumber
    FROM
        [MasterSupplierDetail] WITH(NOLOCK)
    WHERE
        [MasterSupplierDetailID] = @MasterSupplierDetailID;
END
GO
