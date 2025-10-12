USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetBBBEE]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEEDetails
-- Usage:		EXEC [dbo].[GetBulkFileSubsetBBBEE] 0, 2015
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetBBBEE]
(
	@MasterSupplierIdentificationID Int    
)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	SELECT
		0 AS [RequestBBBEEDetailsID],
		MBD.[CertificateTypeID],
		CT.Code [CertificateTypeCode],
		CT.Name [CertificateType],
		MBD.[SectorCharterID],
		SC.Code [SectorCharterCode],
		SC.Name [SectorCharter],
		MBD.[SubSectorCharterID],
		SSC.Code [SubSectorCharterCode],
		SSC.Name [SubSectorCharter],
		MBD.[BBBEEVerificationRegulatorID],
		VR.Code [BBBEEVerificationRegulatorCode],
		VR.Name [BBBEEVerificationRegulator],
		MBD.[CertificateNumber],
		MBD.[CertificateIssueDate],
		MBD.[CertificateIssueExpiryDate],
		MBD.[VerificationRegulatorName],
		MBD.[VerificationRegulatorFirmName],
		MBD.[VerificationRegulatorFirmPracticeNumber],
		MBD.[VerificationRegulatorStatus],
		MBD.[BBBEEStatusLevelOfContributorID],		
		SLC.Code [BBBEEStatusLevelOfContributorCode],
		SLC.Name [BBBEEStatusLevelOfContributor],
		MBD.[BlackOwnership],
		MBD.[BlackWomanOwnership],
		MBD.[IsAcceptUnderstandAffidavid],
		MBD.[ValueAddingSupplier],
		MBD.[AccountingOfficer],
		MBD.[SAIPANumber],
		MBD.[SAICANumber],
		MBD.[CertificateSignByName],
		MBD.[CertificateSignDate],
		MBD.[EditDate],
		MBD.[EditUserID],
		MBD.[CreatedDate],
		MBD.[CreatedUserID],
		MBD.[MasterBBBEEDetailsID],
		MBD.[IRBARegisteredAuditorID],
		IRBA.Code [IRBARegisteredAuditorCode],
		IRBA.AuditorName  [IRBARegisteredAuditor],
		MBD.[SANASAccreditedAgencyID],
		SANAS.Code [SANASAccreditedAgencyCode],
		SANAS.Name SANASAccreditedAgency,
		MBD.[OwnershipScore],
		MBD.[ManagementControlScore],
		MBD.[EmploymentEquityScore],
		MBD.[SkillsDevelopmentScore],
		MBD.[PreferentialProcurementScore],
		MBD.[EnterpriseDevelopmentScore],
		MBD.[SocioEconomicDevelopmentScore],
		MBD.[EnterpriseSupplierDevelopmentScore],
		MBD.[LandOwnershipScore],
		MBD.[EmpowermentFinancingScore],
		MBD.[AccessFinancialServicesScore],
		MBD.[EconomicDevelopmentScore],
		MBD.[ForeignOwnershipScore],    
		MSD.[TotalAnnualTurnoverID],
		TAT.[Code] [TotalAnnualTurnoverCode],
		TAT.[Name] [TotalAnnualTurnover],
		MSD.[FinancialYearStartDate],
		MBD.[FinancialYearEndDate],
		MBD.[EmpoweringSupplier],   
		MBD.BBBEEStatusID         
	FROM
		LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
		INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
		INNER JOIN MasterSupplierDetail MSD WITH (NOLOCK) ON MSD.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID
		LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
		LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
		LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
		LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
		LEFT JOIN MDBBBEETotalAnnualTurnover TAT WITH(NOLOCK) ON TAT.TotalAnnualTurnoverID = MSD.TotalAnnualTurnoverID
		LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
		LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
		LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
	WHERE
		(LMSBD.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
END
GO
