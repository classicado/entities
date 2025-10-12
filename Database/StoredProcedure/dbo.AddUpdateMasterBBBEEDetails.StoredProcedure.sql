USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBBBEEDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 21/03/2016
-- Description:	Inserts or updates a MasterBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterBBBEEDetails]
(
    @MasterBBBEEDetailsID int,
    @CertificateTypeID int,
    @SectorCharterID int,
	@SubSectorCharterID int,
    @BBBEEVerificationRegulatorID int,
    @CertificateNumber varchar(100),
    @CertificateIssueDate datetime,
    @CertificateIssueExpiryDate datetime,
    @SwornAffidavitExpiryDate datetime,
    @IsVerified bit,
    @VerificationRegulatorName varchar(100),
    @VerificationRegulatorFirmName varchar(100),
    @VerificationRegulatorFirmPracticeNumber varchar(100),
    @VerificationRegulatorStatus varchar(100),
    @BBBEEStatusLevelOfContributorID int,
    @BlackOwnership numeric(18,2),
    @BlackWomanOwnership numeric(18,2),
    @BlackYouth numeric(18,2),
    @BlackDisabled numeric(18,2),
    @BlackUnemployed numeric(18,2),
    @BlackMilitaryVeterans numeric(18,2),
    @BlackLivingInRuralAreas numeric(18,2),
    @BlackLivingInTownships numeric(18,2),
    
    @IsAcceptUnderstandAffidavid bit,
	@ValueAddingSupplier bit,
	@AccountingOfficer varchar(100),
	@SAIPANumber varchar(100),
	@SAICANumber varchar(100),
    @CertificateSignByName varchar(100),
    @CertificateSignDate datetime,
    @EditDate datetime,
    @EditUserID int,
    @CreatedDate datetime,
    @CreatedUserID int,
	@IRBARegisteredAuditorID int,
	@SANASAccreditedAgencyID int,
	@OwnershipScore numeric(18,2),
	@ManagementControlScore numeric(18,2),
	@EmploymentEquityScore numeric(18,2),
	@SkillsDevelopmentScore numeric(18,2),
	@PreferentialProcurementScore numeric(18,2),
	@EnterpriseDevelopmentScore numeric(18,2),
	@SocioEconomicDevelopmentScore numeric(18,2),
	@EnterpriseSupplierDevelopmentScore numeric(18,2),
	@LandOwnershipScore numeric(18,2),
	@EmpowermentFinancingScore numeric(18,2),
	@AccessFinancialServicesScore numeric(18,2),
	@EconomicDevelopmentScore numeric(18,2),
	@ForeignOwnershipScore numeric(18,2),
	@EmpoweringSupplier bit,
	@LastValidationDate datetime = NULL,
	@ValidationStatusID int = NULL,
	@BBBEEStatusID int = NULL,
    @MasterBBBEEDetailsIDOut int Output    
)
AS
BEGIN
	SET NOCOUNT ON;


IF (@LastValidationDate = '1900-01-01')
	SET @LastValidationDate = NULL

--Check to insert
IF(@MasterBBBEEDetailsID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterBBBEEDetails]
		(
			[CertificateTypeID],
			[SectorCharterID],
			[SubSectorCharterID],
			[BBBEEVerificationRegulatorID],
			[CertificateNumber],
			[CertificateIssueDate],
			[CertificateIssueExpiryDate],
			[SwornAffidavitExpiryDate],
    		[IsVerified],
			[VerificationRegulatorName],
			[VerificationRegulatorFirmName],
			[VerificationRegulatorFirmPracticeNumber],
			[VerificationRegulatorStatus],
			[BBBEEStatusLevelOfContributorID],
			[BlackOwnership],
			[BlackWomanOwnership],
			[BlackYouth],
			[BlackDisabled],
			[BlackUnemployed],
			[BlackMilitaryVeterans],
			[BlackLivingInRuralAreas],
			[BlackLivingInTownships], 
			[IsAcceptUnderstandAffidavid],
			[CertificateSignByName],
			[CertificateSignDate],
			[ValueAddingSupplier],
			[AccountingOfficer],
			[SAIPANumber],
			[SAICANumber],
			[EditDate],
			[EditUserID],
			[CreatedDate],
			[CreatedUserID],
			[IRBARegisteredAuditorID],
			[SANASAccreditedAgencyID],
			[OwnershipScore],
			[ManagementControlScore],
			[EmploymentEquityScore],
			[SkillsDevelopmentScore],
			[PreferentialProcurementScore],
			[EnterpriseDevelopmentScore],
			[SocioEconomicDevelopmentScore],
			[EnterpriseSupplierDevelopmentScore],
			[LandOwnershipScore],
			[EmpowermentFinancingScore],
			[AccessFinancialServicesScore],
			[EconomicDevelopmentScore],
			[ForeignOwnershipScore],
			[EmpoweringSupplier],
			[LastValidationDate],
			[ValidationStatusID],
			[BBBEEStatusID]
			 
		)
		VALUES
		(
			@CertificateTypeID,
			@SectorCharterID,
			@SubSectorCharterID,
			@BBBEEVerificationRegulatorID,
			@CertificateNumber,
			@CertificateIssueDate,
			@CertificateIssueExpiryDate,
			@SwornAffidavitExpiryDate,
    		@IsVerified,
			@VerificationRegulatorName,
			@VerificationRegulatorFirmName,
			@VerificationRegulatorFirmPracticeNumber,
			@VerificationRegulatorStatus,
			@BBBEEStatusLevelOfContributorID,
			@BlackOwnership,
			@BlackWomanOwnership,
			@BlackYouth,
			@BlackDisabled,
			@BlackUnemployed,
			@BlackMilitaryVeterans,
			@BlackLivingInRuralAreas,
			@BlackLivingInTownships, 
			@IsAcceptUnderstandAffidavid,
			@CertificateSignByName,
			@CertificateSignDate,
			@ValueAddingSupplier,
			@AccountingOfficer,
			@SAIPANumber,
			@SAICANumber,
			@EditDate,
			@EditUserID,
			@CreatedDate,
			@CreatedUserID,
			@IRBARegisteredAuditorID,
			@SANASAccreditedAgencyID,
			@OwnershipScore,
			@ManagementControlScore,
			@EmploymentEquityScore,
			@SkillsDevelopmentScore,
			@PreferentialProcurementScore,
			@EnterpriseDevelopmentScore,
			@SocioEconomicDevelopmentScore,
			@EnterpriseSupplierDevelopmentScore,
			@LandOwnershipScore,
			@EmpowermentFinancingScore,
			@AccessFinancialServicesScore,
			@EconomicDevelopmentScore,
			@ForeignOwnershipScore,
			@EmpoweringSupplier,
			@LastValidationDate,
			@ValidationStatusID,
			@BBBEEStatusID 
		)

		SET @MasterBBBEEDetailsIDOut = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

		UPDATE [dbo].[MasterBBBEEDetails]
		SET
			[CertificateTypeID] = @CertificateTypeID,
			[SectorCharterID] = @SectorCharterID,
			[SubSectorCharterID] = @SubSectorCharterID,
			[BBBEEVerificationRegulatorID] = @BBBEEVerificationRegulatorID,
			[CertificateNumber] = @CertificateNumber,
			[CertificateIssueDate] = @CertificateIssueDate,
			[CertificateIssueExpiryDate] = @CertificateIssueExpiryDate,
			SwornAffidavitExpiryDate = @SwornAffidavitExpiryDate,
    		IsVerified = @IsVerified,
			[VerificationRegulatorName] = @VerificationRegulatorName,
			[VerificationRegulatorFirmName] = @VerificationRegulatorFirmName,
			[VerificationRegulatorFirmPracticeNumber] = @VerificationRegulatorFirmPracticeNumber,
			[VerificationRegulatorStatus] = @VerificationRegulatorStatus,
			[BBBEEStatusLevelOfContributorID] = @BBBEEStatusLevelOfContributorID,
			[BlackOwnership] = @BlackOwnership,
			[BlackWomanOwnership] = @BlackWomanOwnership,
			[BlackYouth] = @BlackYouth,
			[BlackDisabled] = @BlackDisabled,
			[BlackUnemployed] = @BlackUnemployed,
			[BlackMilitaryVeterans] = @BlackMilitaryVeterans,
			[BlackLivingInRuralAreas] = @BlackLivingInRuralAreas,
			[BlackLivingInTownships] = @BlackLivingInTownships, 
			[IsAcceptUnderstandAffidavid] = @IsAcceptUnderstandAffidavid,
			[ValueAddingSupplier] = @ValueAddingSupplier,
			[AccountingOfficer] = @AccountingOfficer,
			[SAIPANumber] = @SAIPANumber,
			[SAICANumber] = @SAICANumber,
			[CertificateSignByName] = @CertificateSignByName,
			[CertificateSignDate] = @CertificateSignDate,
			[EditDate] = @EditDate,
			[EditUserID] = @EditUserID,
			[IRBARegisteredAuditorID] = @IRBARegisteredAuditorID,
			[SANASAccreditedAgencyID] = @SANASAccreditedAgencyID,
			[OwnershipScore] = @OwnershipScore,
			[ManagementControlScore] = @ManagementControlScore,
			[EmploymentEquityScore] = @EmploymentEquityScore,
			[SkillsDevelopmentScore] = @SkillsDevelopmentScore,
			[PreferentialProcurementScore] = @PreferentialProcurementScore,
			[EnterpriseDevelopmentScore] = @EnterpriseDevelopmentScore,
			[SocioEconomicDevelopmentScore] = @SocioEconomicDevelopmentScore,
			[EnterpriseSupplierDevelopmentScore] = @EnterpriseSupplierDevelopmentScore,
			[LandOwnershipScore] = @LandOwnershipScore,
			[EmpowermentFinancingScore] = @EmpowermentFinancingScore,
			[AccessFinancialServicesScore] = @AccessFinancialServicesScore,
			[EconomicDevelopmentScore] = @EconomicDevelopmentScore,
			[ForeignOwnershipScore] = @ForeignOwnershipScore,
			[EmpoweringSupplier] = @EmpoweringSupplier,
			[LastValidationDate] = @LastValidationDate,
			[ValidationStatusID] = @ValidationStatusID,
			[BBBEEStatusID] = @BBBEEStatusID
    
		WHERE
			[MasterBBBEEDetailsID] = @MasterBBBEEDetailsID
    

		SET @MasterBBBEEDetailsIDOut = @MasterBBBEEDetailsID

	END
END

GO
