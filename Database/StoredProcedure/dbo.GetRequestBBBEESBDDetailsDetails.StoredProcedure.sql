USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEESBDDetailsDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEESBDDetails
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEESBDDetailsDetails]
(
    @RequestSupplierIdentificationID Int,
	@MasterSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	CREATE TABLE #BBBEESBDDetails
	(
		[RequestBBBEESBDDetailsID] INT NULL,
		[MasterBBBEESBDDetailsID] INT NULL,
		[RequestBBBEEDetailsID] INT NULL,
		[MasterBBBEEDetailsID] INT NULL,
		[IsStartupEnterprise] BIT NULL,
		[AnnualTurnover] Numeric(18,2) NULL,
		[FinancialYearStartDate] DateTime NULL,
		[FinancialYearEndDate] DateTime NULL,
		[GrossAssetValue] Numeric(8,2) NULL,
		[IsScoredAsQSE] BIT NULL,
		[IsScoredAsGeneric] BIT NULL,
		[IsPastContractOrganStateTerminated] BIT NULL,
		[PastContractOrganStateTerminatedDescription] Varchar(500) NULL,
		[IsPastBusinessExistDifferentName] BIT NULL,
		[PastBusinessSupplierClassificationID] INT NULL,
		[PastBusinessSupplierSubClassificationID] INT NULL,
		[PastBusinessGovernmentTypeID] INT NULL,
		[PastBusinessIDTypeID] INT NULL,
		[PastBusinessCountryOfOriginID] INT NULL,
		[PastBusinessBusinessStatusID] INT NULL,
		[PastBusinessLegalName] varchar(500) NULL,
		[PastBusinessSAIDNumber] varchar(50) NULL,
		[PastBusinessForeignIDNumber] varchar(50) null,
		[PastBusinessForeignPassportNumber] varchar(50) NULL,
		[PastBusinessWorkPermitNumber] varchar(50) null,
		[PastBusinessSACompanyNumber] varchar(50) null,
		[PastBusinessForeignCompanyRegistrationNumber] varchar(50) null,
		[PastBusinessSATrustRegistrationNumber] varchar(50) null,
		[PastBusinessForeignTrustRegistrationNumber] varchar(50) null,
		[IsNPBTMoreThan25PercAnnualTurnover] bit null,
		[Is25PercSalesFromLocalSupplier] bit null,
		[Is50PercJobsCreatedBlack] bit null,
		[Is25PercRawMaterialTransformation] bit null,
		[Is12DaysAnumAssistingBenificiaries] bit null,
		[Is85PercLabourCostSAEmp] bit null,
		[EditDate] datetime null,
		[EditUserID] int null,
		[CreatedDate] datetime null,
		[CreatedUserID] int null
	)

	--Insert request
	INSERT INTO #BBBEESBDDetails
	SELECT
		RBSD.[RequestBBBEESBDDetailsID],
		0 AS [MasterBBBEESBDDetailsID],
		RBSD.[RequestBBBEEDetailsID],
		RBD.[MasterBBBEEDetailsID],
		RBSD.[IsStartupEnterprise],
		RBSD.[AnnualTurnover],
		RBSD.[FinancialYearStartDate],
		RBSD.[FinancialYearEndDate],
		RBSD.[GrossAssetValue],
		ISNULL(RBSD.[IsScoredAsQSE], 0) AS IsScoredAsQSE,
		ISNULL(RBSD.[IsScoredAsGeneric], 0) AS IsScoredAsGeneric,
		RBSD.[IsPastContractOrganStateTerminated],
		RBSD.[PastContractOrganStateTerminatedDescription],
		RBSD.[IsPastBusinessExistDifferentName],
		RBSD.[PastBusinessSupplierClassificationID],
		RBSD.[PastBusinessSupplierSubClassificationID],
		RBSD.[PastBusinessGovernmentTypeID],
		RBSD.[PastBusinessIDTypeID],
		RBSD.[PastBusinessCountryOfOriginID],
		RBSD.[PastBusinessBusinessStatusID],
		RBSD.[PastBusinessLegalName],
		RBSD.[PastBusinessSAIDNumber],
		RBSD.[PastBusinessForeignIDNumber],
		RBSD.[PastBusinessForeignPassportNumber],
		RBSD.[PastBusinessWorkPermitNumber],
		RBSD.[PastBusinessSACompanyNumber],
		RBSD.[PastBusinessForeignCompanyRegistrationNumber],
		RBSD.[PastBusinessSATrustRegistrationNumber],
		RBSD.[PastBusinessForeignTrustRegistrationNumber],
		RBSD.[IsNPBTMoreThan25PercAnnualTurnover],
		RBSD.[Is25PercSalesFromLocalSupplier],
		RBSD.[Is50PercJobsCreatedBlack],
		RBSD.[Is25PercRawMaterialTransformation],
		RBSD.[Is12DaysAnumAssistingBenificiaries],
		RBSD.[Is85PercLabourCostSAEmp],
		RBSD.[EditDate],
		RBSD.[EditUserID],
		RBSD.[CreatedDate],
		RBSD.[CreatedUserID]        
	FROM
		LinkRequestSupplierBBBEEDetails LRSBD
		INNER JOIN RequestBBBEEDetails RBD
			ON LRSBD.RequestBBBEEDetailsID = RBD.RequestBBBEEDetailsID
		INNER JOIN [RequestBBBEESBDDetails] RBSD
			ON RBSD.RequestBBBEEDetailsID = RBD.RequestBBBEEDetailsID
	WHERE
		(LRSBD.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)
	
	--Insert masters
	INSERT INTO #BBBEESBDDetails
	SELECT
		0 AS [RequestBBBEESBDDetailsID],
		MBSD.[MasterBBBEESBDDetailsID],
		0 AS [RequestBBBEEDetailsID],
		MBSD.[MasterBBBEEDetailsID],
		MBSD.[IsStartupEnterprise],
		MBSD.[AnnualTurnover],
		MBSD.[FinancialYearStartDate],
		MBSD.[FinancialYearEndDate],
		MBSD.[GrossAssetValue],
		ISNULL(MBSD.IsScoredAsQSE, 0) AS IsScoredAsQSE,
		ISNULL(MBSD.IsScoredAsGeneric, 0) AS IsScoredAsGeneric,
		MBSD.[IsPastContractOrganStateTerminated],
		MBSD.[PastContractOrganStateTerminatedDescription],
		MBSD.[IsPastBusinessExistDifferentName],
		MBSD.[PastBusinessSupplierClassificationID],
		MBSD.[PastBusinessSupplierSubClassificationID],
		MBSD.[PastBusinessGovernmentTypeID],
		MBSD.[PastBusinessIDTypeID],
		MBSD.[PastBusinessCountryOfOriginID],
		MBSD.[PastBusinessBusinessStatusID],
		MBSD.[PastBusinessLegalName],
		MBSD.[PastBusinessSAIDNumber],
		MBSD.[PastBusinessForeignIDNumber],
		MBSD.[PastBusinessForeignPassportNumber],
		MBSD.[PastBusinessWorkPermitNumber],
		MBSD.[PastBusinessSACompanyNumber],
		MBSD.[PastBusinessForeignCompanyRegistrationNumber],
		MBSD.[PastBusinessSATrustRegistrationNumber],
		MBSD.[PastBusinessForeignTrustRegistrationNumber],
		MBSD.[IsNPBTMoreThan25PercAnnualTurnover],
		MBSD.[Is25PercSalesFromLocalSupplier],
		MBSD.[Is50PercJobsCreatedBlack],
		MBSD.[Is25PercRawMaterialTransformation],
		MBSD.[Is12DaysAnumAssistingBenificiaries],
		MBSD.[Is85PercLabourCostSAEmp],
		MBSD.[EditDate],
		MBSD.[EditUserID],
		MBSD.[CreatedDate],
		MBSD.[CreatedUserID]        
	FROM
		LinkMasterSupplierBBBEEDetails LMSBD
		INNER JOIN MasterBBBEEDetails MBD
			ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
		INNER JOIN [MasterBBBEESBDDetails] MBSD
			ON MBSD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
	WHERE
		(LMSBD.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
		AND MBSD.[MasterBBBEEDetailsID] NOT IN (SELECT [MasterBBBEEDetailsID] FROM #BBBEESBDDetails)
		
	--Select output
	SELECT * FROM #BBBEESBDDetails

	DROP TABLE #BBBEESBDDetails
END
GO
