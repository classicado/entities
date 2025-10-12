USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBBBEESBDDetailsDetailsByMasterSupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterBBBEESBDDetails
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBBBEESBDDetailsDetailsByMasterSupplier]
(
    @MasterSupplierIdentificationID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        MS.[MasterBBBEESBDDetailsID],
        MS.[MasterBBBEEDetailsID],
        MS.[IsStartupEnterprise],
        MS.[AnnualTurnover],
        MS.[FinancialYearStartDate],
        MS.[FinancialYearEndDate],
        MS.[GrossAssetValue],
		ISNULL(MS.[IsScoredAsQSE], 0) AS [IsScoredAsQSE],
		ISNULL(MS.[IsScoredAsGeneric], 0) AS [IsScoredAsGeneric],
        MS.[IsPastContractOrganStateTerminated],
        MS.[PastContractOrganStateTerminatedDescription],
        MS.[IsPastBusinessExistDifferentName],
        MS.[PastBusinessSupplierClassificationID],
        MS.[PastBusinessSupplierSubClassificationID],
        MS.[PastBusinessGovernmentTypeID],
        MS.[PastBusinessIDTypeID],
        MS.[PastBusinessCountryOfOriginID],
        MS.[PastBusinessBusinessStatusID],
        MS.[PastBusinessLegalName],
        MS.[PastBusinessSAIDNumber],
        MS.[PastBusinessForeignIDNumber],
        MS.[PastBusinessForeignPassportNumber],
        MS.[PastBusinessWorkPermitNumber],
        MS.[PastBusinessSACompanyNumber],
        MS.[PastBusinessForeignCompanyRegistrationNumber],
        MS.[PastBusinessSATrustRegistrationNumber],
        MS.[PastBusinessForeignTrustRegistrationNumber],
        MS.[IsNPBTMoreThan25PercAnnualTurnover],
        MS.[Is25PercSalesFromLocalSupplier],
        MS.[Is50PercJobsCreatedBlack],
        MS.[Is25PercRawMaterialTransformation],
        MS.[Is12DaysAnumAssistingBenificiaries],
        MS.[Is85PercLabourCostSAEmp],
        MS.[EditDate],
        MS.[EditUserID],
        MS.[CreatedDate],
        MS.[CreatedUserID]
        
	FROM
		LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
		INNER JOIN MasterBBBEEDetails BD
			ON BD.MasterBBBEEDetailsID = LMSBD.MasterBBBEEDetailsID
        INNER JOIN [MasterBBBEESBDDetails] MS
			ON MS.MasterBBBEEDetailsID = BD.MasterBBBEEDetailsID
	WHERE
		LMSBD.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
        
END
GO
