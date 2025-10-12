USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBBBEEDetailsDetailsByMasterSupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBBBEEDetailsDetailsByMasterSupplier]
(
    @MasterSupplierIdentificationID int    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
       MD.[MasterBBBEEDetailsID],
       MD.[CertificateTypeID],
       MD.[SectorCharterID],
	   MD.[SubSectorCharterID],
       MD.[BBBEEVerificationRegulatorID],
       MD.[CertificateNumber],
       MD.[CertificateIssueDate],
       MD.[CertificateIssueExpiryDate],
       MD.[VerificationRegulatorName],
       MD.[VerificationRegulatorFirmName],
       MD.[VerificationRegulatorFirmPracticeNumber],
       MD.[VerificationRegulatorStatus],
       MD.[BBBEEStatusLevelOfContributorID],
       MD.[BlackOwnership],
       MD.[BlackWomanOwnership],
	   MD.[BlackYouth],
	   MD.[BlackDisabled],
	   MD.[BlackUnemployed],
	   MD.[BlackMilitaryVeterans],
	   MD.[BlackLivingInRuralAreas],
	   MD.[BlackLivingInTownships], 
       MD.[IsAcceptUnderstandAffidavid],
	   MD.[ValueAddingSupplier],
	   MD.[AccountingOfficer],
	   MD.[SAIPANumber],
	   MD.[SAICANumber],
       MD.[CertificateSignByName],
       MD.[CertificateSignDate],
       MD.[EditDate],
       MD.[EditUserID],
       MD.[CreatedDate],
       MD.[CreatedUserID],
		MD.[IRBARegisteredAuditorID],
		MD.[SANASAccreditedAgencyID],
		MD.[OwnershipScore],
		MD.[ManagementControlScore],
		MD.[EmploymentEquityScore],
		MD.[SkillsDevelopmentScore],
		MD.[PreferentialProcurementScore],
		MD.[EnterpriseDevelopmentScore],
		MD.[SocioEconomicDevelopmentScore],
		MD.[EnterpriseSupplierDevelopmentScore],
		MD.[LandOwnershipScore],
		MD.[EmpowermentFinancingScore],
		MD.[AccessFinancialServicesScore],
		MD.[EconomicDevelopmentScore],
		MD.[ForeignOwnershipScore],  
		MD.[EmpoweringSupplier] 
	FROM
		LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
        INNER JOIN [MasterBBBEEDetails] MD WITH(NOLOCK)
			ON MD.MasterBBBEEDetailsID = LMSBD.MasterBBBEEDetailsID
	WHERE
		LMSBD.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
        
END

GO
