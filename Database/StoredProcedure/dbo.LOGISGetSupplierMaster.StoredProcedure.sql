USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierMaster]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns a supplier master record for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		15/02/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	15/02/2016	JF van der Wateren	1.0.0.0		Created
	06/04/2016	JF van der Wateren	2.0.0.0		Added additional fields
	27/07/2016	D. Dreyer			2.0.1.0		Updated industry classification joins to match latest schema
	30/03/2017  G.Mathai			2.2.0.0		Added additional SID - Foreign Company Registration Number, Non Profit Organisation Number, Organ of State ID Number
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierMaster]
@SupplierNumber VARCHAR(11) 
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		DISTINCT
				[MasterSupplierIdentification].SupplierNumber, 
				ISNULL([MasterSupplierDetail].TradingName,'') [TradingName],
				ISNULL([MasterSupplierDetail].LegalName,'') [LegalName],
				ISNULL([MasterSupplierDetail].SACompanyNumber,'')[SACompanyNumber],
				ISNULL([MDSupplierClassification].Name,'') [SupplierType], 
				ISNULL([MDIndustryClassification].Name,'') [IndustryClassification],
				ISNULL([MDSupplierSubClassification].Name,'') [SupplierSubClassification],
				ISNULL([MDGovernmentType].Name,'') [GovernmentBreakdown],		
				ISNULL([MasterSupplierDetail].SAIDNumber,'') [SAIDNumber],
				ISNULL([MasterSupplierDetail].ForeignIDNumber,'') [ForeignIDNumber],
				ISNULL([MasterSupplierDetail].WorkPermitNumber,'') [WorkPermitNumber],
				ISNULL([MasterSupplierDetail].ForeignPassportNumber,'') [ForeignPassportNumber], 
				ISNULL([MasterSupplierDetail].SATrustRegistrationNumber,'') [SATrustRegistrationNumber],
				ISNULL([MasterSupplierDetail].ForeignTrustRegistrationNumber,'') [ForeignTrustRegistrationNumber], 
				ISNULL([MasterTax].VATNumber,'') [VATNumber],
				ISNULL([MasterTax].IsRegistered,'') [TaxIsRegistered],
				ISNULL([MasterTax].IsVATVendor,'') [TaxIsVATVendor],
				ISNULL([MasterTax].IsValidCertificate,'') [TaxIsValidCertificate],
				ISNULL([MasterTax].LastValidationDate,'') [TaxLastValidationDate],
				ISNULL([MDBusinessStatus].Name,'') [BusinessStatus],
				ISNULL([MDSupplierClassification].Code,'') [SupplierClassificationCode],
				ISNULL([MDSupplierSubClassification].Code,'') [SupplierSubClassificationCode],
				ISNULL([MDGovernmentType].Code,'') [GovernmentTypeCode],
				ISNULL([MasterSupplierIdentification].IsActive,0) [IsActive],
				ISNULL([MasterSupplierIdentification].SupplierInactiveReason,'') [SupplierInactiveReason],
				ISNULL([MDCountry].Name,'') [CountryOfOrigon],
				ISNULL([MasterSupplierDetail].RegistrationDate,'') [RegistrationDate],
				ISNULL([MasterSupplierDetail].[ForeignCompanyRegistrationNumber],'') [ForeignCompanyRegistrationNumber],
				ISNULL([MasterSupplierDetail].[NonProfitOrganisationNumber],'') [NonProfitOrganisationNumber],
				ISNULL([MasterSupplierDetail].[OoSIDNumber],'') [OrganOfStateSupplierIdNumber]
	FROM		[MasterSupplierIdentification]
	LEFT JOIN	[MasterSupplierDetail] 
				ON [MasterSupplierDetail].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	LEFT JOIN	[MDSupplierClassification] 
				ON [MDSupplierClassification].SupplierClassificationID = [MasterSupplierDetail].SupplierClassificationID
	LEFT JOIN	[MDSupplierSubClassification] 
				ON [MDSupplierSubClassification].SupplierSubClassificationID = [MasterSupplierDetail].SupplierSubClassificationID
	LEFT JOIN	[MasterIndustryClassification]
				ON [MasterIndustryClassification].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
				AND [MasterIndustryClassification].CoreIndustryIndicator = 1
	LEFT JOIN	[MDIndustryClassification]
				ON [MDIndustryClassification].IndustryClassificationID = [MasterIndustryClassification].MDIndustryClassificationID
	LEFT JOIN	[MDGovernmentType] 
				ON [MDGovernmentType].GovernmentTypeID = [MasterSupplierDetail].GovernmentTypeID
	LEFT JOIN	[MDBusinessStatus] 
				ON [MDBusinessStatus].BusinessStatusID = [MasterSupplierDetail].BusinessStatusID
	LEFT JOIN	[LinkMasterSupplierTax] 
				ON [LinkMasterSupplierTax].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	LEFT JOIN	[MasterTax] 
				ON [MasterTax].MasterTaxID = [LinkMasterSupplierTax].MasterTaxID
	LEFT JOIN	[MDCountry] 
				ON [MDCountry].CountryID = [MasterSupplierDetail].CountryOfOriginID
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
GO
