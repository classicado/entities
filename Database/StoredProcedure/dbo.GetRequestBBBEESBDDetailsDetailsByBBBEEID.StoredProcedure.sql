USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEESBDDetailsDetailsByBBBEEID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEESBDDetails
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEESBDDetailsDetailsByBBBEEID]
(
    @RequestBBBEEDetailsID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestBBBEESBDDetailsID,
		RequestBBBEEDetailsID,
		IsStartupEnterprise,
		AnnualTurnover,
		FinancialYearStartDate,
		FinancialYearEndDate,
		GrossAssetValue,
		ISNULL(IsScoredAsQSE, 0) AS IsScoredAsQSE,
		ISNULL(IsScoredAsGeneric, 0) AS IsScoredAsGeneric,
		IsPastContractOrganStateTerminated,
		PastContractOrganStateTerminatedDescription,
		IsPastBusinessExistDifferentName,
		PastBusinessSupplierClassificationID,
		PastBusinessSupplierSubClassificationID,
		PastBusinessGovernmentTypeID,
		PastBusinessIDTypeID,
		PastBusinessCountryOfOriginID,
		PastBusinessBusinessStatusID,
		PastBusinessLegalName,
		PastBusinessSAIDNumber,
		PastBusinessForeignIDNumber,
		PastBusinessForeignPassportNumber,
		PastBusinessWorkPermitNumber,
		PastBusinessSACompanyNumber,
		PastBusinessForeignCompanyRegistrationNumber,
		PastBusinessSATrustRegistrationNumber,
		PastBusinessForeignTrustRegistrationNumber,
		IsNPBTMoreThan25PercAnnualTurnover,
		Is25PercSalesFromLocalSupplier,
		Is50PercJobsCreatedBlack,
		Is25PercRawMaterialTransformation,
		Is12DaysAnumAssistingBenificiaries,
		Is85PercLabourCostSAEmp,
		EditDate,
		EditUserID,
		CreatedDate,
		CreatedUserID
        
	FROM
        [RequestBBBEESBDDetails] WITH(NOLOCK)
	WHERE
		RequestBBBEEDetailsID = @RequestBBBEEDetailsID
END
GO
