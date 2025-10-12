USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBBBEESBDDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestBBBEESBDDetails
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestBBBEESBDDetails]
(
    @RequestBBBEESBDDetailsID int,
    @RequestBBBEEDetailsID int,
    @IsStartupEnterprise bit,
    @AnnualTurnover numeric(18,2),
    @FinancialYearStartDate datetime,
    @FinancialYearEndDate datetime,
    @GrossAssetValue numeric(18,2),
	@IsScoredAsQSE bit,
	@IsScoredAsGeneric bit,
    @IsPastContractOrganStateTerminated bit,
    @PastContractOrganStateTerminatedDescription varchar(500),
    @IsPastBusinessExistDifferentName bit,
    @PastBusinessSupplierClassificationID int,
    @PastBusinessSupplierSubClassificationID int,
    @PastBusinessGovernmentTypeID int,
    @PastBusinessIDTypeID int,
    @PastBusinessCountryOfOriginID int,
    @PastBusinessBusinessStatusID int,
    @PastBusinessLegalName varchar(500),
    @PastBusinessSAIDNumber varchar(50),
    @PastBusinessForeignIDNumber varchar(50),
    @PastBusinessForeignPassportNumber varchar(50),
    @PastBusinessWorkPermitNumber varchar(50),
    @PastBusinessSACompanyNumber varchar(50),
    @PastBusinessForeignCompanyRegistrationNumber varchar(50),
    @PastBusinessSATrustRegistrationNumber varchar(50),
    @PastBusinessForeignTrustRegistrationNumber varchar(50),
    @IsNPBTMoreThan25PercAnnualTurnover bit,
    @Is25PercSalesFromLocalSupplier bit,
    @Is50PercJobsCreatedBlack bit,
    @Is25PercRawMaterialTransformation bit,
    @Is12DaysAnumAssistingBenificiaries bit,
    @Is85PercLabourCostSAEmp bit,
    @EditDate datetime,
    @EditUserID int,
    @CreatedDate datetime,
    @CreatedUserID int,
    @RequestBBBEESBDDetailsIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestBBBEESBDDetailsID = 0)
BEGIN

INSERT INTO [dbo].[RequestBBBEESBDDetails]
(
    [RequestBBBEEDetailsID],
    [IsStartupEnterprise],
    [AnnualTurnover],
    [FinancialYearStartDate],
    [FinancialYearEndDate],
    [GrossAssetValue],
	[IsScoredAsQSE],
	[IsScoredAsGeneric],
    [IsPastContractOrganStateTerminated],
    [PastContractOrganStateTerminatedDescription],
    [IsPastBusinessExistDifferentName],
    [PastBusinessSupplierClassificationID],
    [PastBusinessSupplierSubClassificationID],
    [PastBusinessGovernmentTypeID],
    [PastBusinessIDTypeID],
    [PastBusinessCountryOfOriginID],
    [PastBusinessBusinessStatusID],
    [PastBusinessLegalName],
    [PastBusinessSAIDNumber],
    [PastBusinessForeignIDNumber],
    [PastBusinessForeignPassportNumber],
    [PastBusinessWorkPermitNumber],
    [PastBusinessSACompanyNumber],
    [PastBusinessForeignCompanyRegistrationNumber],
    [PastBusinessSATrustRegistrationNumber],
    [PastBusinessForeignTrustRegistrationNumber],
    [IsNPBTMoreThan25PercAnnualTurnover],
    [Is25PercSalesFromLocalSupplier],
    [Is50PercJobsCreatedBlack],
    [Is25PercRawMaterialTransformation],
    [Is12DaysAnumAssistingBenificiaries],
    [Is85PercLabourCostSAEmp],
    [EditDate],
    [EditUserID],
    [CreatedDate],
    [CreatedUserID]
    
)
VALUES
(
    @RequestBBBEEDetailsID,
    @IsStartupEnterprise,
    @AnnualTurnover,
    @FinancialYearStartDate,
    @FinancialYearEndDate,
    @GrossAssetValue,
	@IsScoredAsQSE,
	@IsScoredAsGeneric,
    @IsPastContractOrganStateTerminated,
    @PastContractOrganStateTerminatedDescription,
    @IsPastBusinessExistDifferentName,
    @PastBusinessSupplierClassificationID,
    @PastBusinessSupplierSubClassificationID,
    @PastBusinessGovernmentTypeID,
    @PastBusinessIDTypeID,
    @PastBusinessCountryOfOriginID,
    @PastBusinessBusinessStatusID,
    @PastBusinessLegalName,
    @PastBusinessSAIDNumber,
    @PastBusinessForeignIDNumber,
    @PastBusinessForeignPassportNumber,
    @PastBusinessWorkPermitNumber,
    @PastBusinessSACompanyNumber,
    @PastBusinessForeignCompanyRegistrationNumber,
    @PastBusinessSATrustRegistrationNumber,
    @PastBusinessForeignTrustRegistrationNumber,
    @IsNPBTMoreThan25PercAnnualTurnover,
    @Is25PercSalesFromLocalSupplier,
    @Is50PercJobsCreatedBlack,
    @Is25PercRawMaterialTransformation,
    @Is12DaysAnumAssistingBenificiaries,
    @Is85PercLabourCostSAEmp,
    @EditDate,
    @EditUserID,
    @CreatedDate,
    @CreatedUserID
    
)

SET @RequestBBBEESBDDetailsIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestBBBEESBDDetails]
SET
    [RequestBBBEEDetailsID] = @RequestBBBEEDetailsID,
    [IsStartupEnterprise] = @IsStartupEnterprise,
    [AnnualTurnover] = @AnnualTurnover,
    [FinancialYearStartDate] = @FinancialYearStartDate,
    [FinancialYearEndDate] = @FinancialYearEndDate,
    [GrossAssetValue] = @GrossAssetValue,
	[IsScoredAsQSE] = @IsScoredAsQSE,
	[IsScoredAsGeneric] = @IsScoredAsGeneric,
    [IsPastContractOrganStateTerminated] = @IsPastContractOrganStateTerminated,
    [PastContractOrganStateTerminatedDescription] = @PastContractOrganStateTerminatedDescription,
    [IsPastBusinessExistDifferentName] = @IsPastBusinessExistDifferentName,
    [PastBusinessSupplierClassificationID] = @PastBusinessSupplierClassificationID,
    [PastBusinessSupplierSubClassificationID] = @PastBusinessSupplierSubClassificationID,
    [PastBusinessGovernmentTypeID] = @PastBusinessGovernmentTypeID,
    [PastBusinessIDTypeID] = @PastBusinessIDTypeID,
    [PastBusinessCountryOfOriginID] = @PastBusinessCountryOfOriginID,
    [PastBusinessBusinessStatusID] = @PastBusinessBusinessStatusID,
    [PastBusinessLegalName] = @PastBusinessLegalName,
    [PastBusinessSAIDNumber] = @PastBusinessSAIDNumber,
    [PastBusinessForeignIDNumber] = @PastBusinessForeignIDNumber,
    [PastBusinessForeignPassportNumber] = @PastBusinessForeignPassportNumber,
    [PastBusinessWorkPermitNumber] = @PastBusinessWorkPermitNumber,
    [PastBusinessSACompanyNumber] = @PastBusinessSACompanyNumber,
    [PastBusinessForeignCompanyRegistrationNumber] = @PastBusinessForeignCompanyRegistrationNumber,
    [PastBusinessSATrustRegistrationNumber] = @PastBusinessSATrustRegistrationNumber,
    [PastBusinessForeignTrustRegistrationNumber] = @PastBusinessForeignTrustRegistrationNumber,
    [IsNPBTMoreThan25PercAnnualTurnover] = @IsNPBTMoreThan25PercAnnualTurnover,
    [Is25PercSalesFromLocalSupplier] = @Is25PercSalesFromLocalSupplier,
    [Is50PercJobsCreatedBlack] = @Is50PercJobsCreatedBlack,
    [Is25PercRawMaterialTransformation] = @Is25PercRawMaterialTransformation,
    [Is12DaysAnumAssistingBenificiaries] = @Is12DaysAnumAssistingBenificiaries,
    [Is85PercLabourCostSAEmp] = @Is85PercLabourCostSAEmp,
    [EditDate] = @EditDate,
    [EditUserID] = @EditUserID
    
WHERE
    RequestBBBEESBDDetailsID = @RequestBBBEESBDDetailsID
    

SET @RequestBBBEESBDDetailsIDOut = @RequestBBBEESBDDetailsID

END
END
GO
