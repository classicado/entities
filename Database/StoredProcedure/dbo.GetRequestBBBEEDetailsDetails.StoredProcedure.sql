USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEDetailsDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEEDetailsDetails]
(
    @RequestBBBEEDetailsID int    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RBD.[RequestBBBEEDetailsID],
		RBD.[CertificateTypeID],
		RBD.[SectorCharterID],
		SC.Name [SectorCharter],
		RBD.[SubSectorCharterID],
		SSC.Name [SubSectorCharter],
		RBD.[BBBEEVerificationRegulatorID],
		VR.Name [BBBEEVerificationRegulator],
		RBD.[CertificateNumber],
		RBD.[CertificateIssueDate],
		RBD.[CertificateIssueExpiryDate],
		RBD.[VerificationRegulatorName],
		RBD.[VerificationRegulatorFirmName],
		RBD.[VerificationRegulatorFirmPracticeNumber],
		RBD.[VerificationRegulatorStatus],
		RBD.[BBBEEStatusLevelOfContributorID],
		SLC.Name [BBBEEStatusLevelOfContributor],
		RBD.[BlackOwnership],
		RBD.[BlackWomanOwnership],
		RBD.[BlackYouth],
		RBD.[BlackDisabled],
		RBD.[BlackUnemployed],
		RBD.[BlackMilitaryVeterans],
		RBD.[BlackLivingInRuralAreas],
		RBD.[BlackLivingInTownships],
		
		RBD.[IsAcceptUnderstandAffidavid],
		RBD.[ValueAddingSupplier],
		RBD.[AccountingOfficer],
		RBD.[SAIPANumber],
		RBD.[SAICANumber],
		RBD.[CertificateSignByName],
		RBD.[CertificateSignDate],
		RBD.[EditDate],
		RBD.[EditUserID],
		RBD.[CreatedDate],
		RBD.[CreatedUserID],
		RBD.[MasterBBBEEDetailsID],
		RBD.[IRBARegisteredAuditorID],
		CONCAT(IRBA.AuditorName, ' from ',IRBA.AuditFirm, ' (',IRBA.PracticeNumber,')') [IRBARegisteredAuditor],
		RBD.[SANASAccreditedAgencyID],
		CONCAT(SANAS.Name, ' (',SANAS.Code,')') SANASAccreditedAgency,
		RBD.[OwnershipScore],
		RBD.[ManagementControlScore],
		RBD.[EmploymentEquityScore],
		RBD.[SkillsDevelopmentScore],
		RBD.[PreferentialProcurementScore],
		RBD.[EnterpriseDevelopmentScore],
		RBD.[SocioEconomicDevelopmentScore],
		RBD.[EnterpriseSupplierDevelopmentScore],
		RBD.[LandOwnershipScore],
		RBD.[EmpowermentFinancingScore],
		RBD.[AccessFinancialServicesScore],
		RBD.[EconomicDevelopmentScore],
		RBD.[ForeignOwnershipScore],
		RBD.[EmpoweringSupplier],
		RBD.[LastValidationDate],
		RBD.[ValidationStatusID],
		RBD.[BBBEEStatusID],
		RBD.[IsVerified],
		RBD.[SwornAffidavitExpiryDate],
		ISNULL(RBD.[SubmitDate], '1900/01/01') [SubmitDate]
	FROM
        [RequestBBBEEDetails] RBD WITH(NOLOCK)
		LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = RBD.BBBEEVerificationRegulatorID
		LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = RBD.BBBEEStatusLevelOfContributorID
		LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = RBD.IRBARegisteredAuditorID
		LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = RBD.SANASAccreditedAgencyID
		LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = RBD.SectorCharterID
		LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = RBD.SubSectorCharterID
	WHERE
		RequestBBBEEDetailsID = @RequestBBBEEDetailsID
        
END
GO
