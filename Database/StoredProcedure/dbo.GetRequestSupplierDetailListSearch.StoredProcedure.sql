USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierDetailListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestSupplierDetail for the search criteria
-- =============================================
--				Change History
-- Change By:	Wickus Odendaal
-- Change date: 2015-05-18
-- Description:	Field added to table BusinessStatusID

-- Change By:	Wickus Odendaal
-- Change date: 2015-07-15
-- Description:	Field added to table IndustryClassificationID
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierDetailListSearch]
    @SearchValue VARCHAR(500)
AS
	BEGIN
		SET NOCOUNT ON;

		SET @SearchValue = ISNULL(@SearchValue, '')

		SELECT
			 [RequestSupplierDetailID]
			,[RequestSupplierIdentificationID]
			,[SupplierClassificationID]
			,[SupplierSubClassificationID]
			,[GovernmentTypeID]
			,[IDTypeID]
			,[CountryOfOriginID]
			,[BusinessStatusID]
			,[IndustryClassificationID]
			,[LegalName]
			,[TradingName]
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
			,[MasterSupplierDetailID]
		FROM
			[dbo].[RequestSupplierDetail] WITH (NOLOCK)
		WHERE
			( [LegalName] LIKE '%' + @SearchValue + '%' )
		ORDER BY
			[LegalName]
	END

GO
