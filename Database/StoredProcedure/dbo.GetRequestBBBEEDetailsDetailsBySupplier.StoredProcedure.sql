USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEDetailsDetailsBySupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEEDetails
-- Usage:		EXEC [dbo].[GetRequestBBBEEDetailsDetailsBySupplier] 0, 2015
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEEDetailsDetailsBySupplier]
(
    @RequestSupplierIdentificationID Int,
	@MasterSupplierIdentificationID Int    
)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	CREATE TABLE #BBBEEDetails
	(
		[RequestBBBEEDetailsID] INT NULL,
		[CertificateTypeID] INT NULL,
		[CertificateTypeCode] Varchar(10) NULL,
		[CertificateType] Varchar(100) NULL,
		[SectorCharterID] INT NULL,
		[SectorCharterCode] Varchar(10) NULL,
		[SectorCharter] Varchar(100) NULL,
		[SubSectorCharterID] INT NULL,
		[SubSectorCharterCode] Varchar(10) NULL,
		[SubSectorCharter] Varchar(100) NULL,
		[BBBEEVerificationRegulatorID] INT NULL,
		[BBBEEVerificationRegulatorCode] Varchar(10) NULL,
		[BBBEEVerificationRegulator] Varchar(100) NULL,
		[CertificateNumber] Varchar(100),
		[CertificateIssueDate] datetime null,
		[CertificateIssueExpiryDate] datetime null,
		[VerificationRegulatorName] varchar(100) null,
		[VerificationRegulatorFirmName] varchar(100) null,
		[VerificationRegulatorFirmPracticeNumber] varchar(100) null,
		[VerificationRegulatorStatus] varchar(100) null,
		[BBBEEStatusLevelOfContributorID] int null,
		[BBBEEStatusLevelOfContributorCode] Varchar(10) null,
		[BBBEEStatusLevelOfContributor] varchar(100) null,
		[BlackOwnership] numeric(18,3) null,
		[BlackWomanOwnership] numeric(18,3) null,
		[BlackYouth] numeric(18,3) null,
		[BlackDisabled] numeric(18,3) null,
		[BlackUnemployed] numeric(18,3) null,
		[BlackMilitaryVeterans] numeric(18,3) null,
		[BlackLivingInRuralAreas] numeric(18,3) null,
		[BlackLivingInTownships] numeric(18,3) null, 
		[IsAcceptUnderstandAffidavid] bit null,
		[ValueAddingSupplier] bit null,
		[AccountingOfficer] varchar(100) null,
		[SAIPANumber] varchar(100) null,
		[SAICANumber] varchar(100) null,
		[CertificateSignByName] varchar(100) null,
		[CertificateSignDate] datetime null,
		[EditDate] datetime null,
		[EditUserID] int null,
		[CreatedDate] datetime null,
		[CreatedUserID] int null,
		[MasterBBBEEDetailsID] int null,
		[IRBARegisteredAuditorID] [int] NULL,
		[IRBARegisteredAuditorCode] Varchar(10) NULL,
		[IRBARegisteredAuditor] varchar(250) NULL,
		[SANASAccreditedAgencyID] [int] NULL,
		[SANASAccreditedAgencyCode] Varchar(10) NULL,
		[SANASAccreditedAgency] varchar(250) NULL,
		[OwnershipScore] numeric(18,3) NULL,
		[ManagementControlScore] numeric(18,3) NULL,
		[EmploymentEquityScore] numeric(18,3) NULL,
		[SkillsDevelopmentScore] numeric(18,3) NULL,
		[PreferentialProcurementScore] numeric(18,3) NULL,
		[EnterpriseDevelopmentScore] numeric(18,3) NULL,
		[SocioEconomicDevelopmentScore] numeric(18,3) NULL,
		[EnterpriseSupplierDevelopmentScore] numeric(18,3) NULL,
		[LandOwnershipScore] numeric(18,3) NULL,
		[EmpowermentFinancingScore] numeric(18,3) NULL,
		[AccessFinancialServicesScore] numeric(18,3) NULL,
		[EconomicDevelopmentScore] numeric(18,3) NULL,
		[ForeignOwnershipScore] numeric(18,3) NULL,
		[EmpoweringSupplier] [bit] NULL,
		[LastValidationDate] [datetime] NULL,
		[ValidationStatusID] int NULL,
		[BBBEEStatusID] int NULL,
		[ValidationStatusCode] varchar(10) NULL,
		[SubmitDate] datetime null
	)

	--Insert requests
	INSERT INTO #BBBEEDetails
	SELECT
		RBD.[RequestBBBEEDetailsID],
		RBD.[CertificateTypeID],
		CT.Code [CertificateCode],
		CT.Name [CertificateType],
		RBD.[SectorCharterID],
		SC.Code [SectorCharterCode],
		SC.Name [SectorCharter],
		RBD.[SubSectorCharterID],
		SSC.Code [SubSectorCharterCode],
		SSC.Name [SubSectorCharter],
		RBD.[BBBEEVerificationRegulatorID],
		VR.Code [BBBEEVerificationRegulatorCode],
		VR.Name [BBBEEVerificationRegulator],
		RBD.[CertificateNumber],
		RBD.[CertificateIssueDate],
		RBD.[CertificateIssueExpiryDate],
		RBD.[VerificationRegulatorName],
		RBD.[VerificationRegulatorFirmName],
		RBD.[VerificationRegulatorFirmPracticeNumber],
		RBD.[VerificationRegulatorStatus],
		RBD.[BBBEEStatusLevelOfContributorID],
		SLC.Code [BBBEEStatusLevelOfContributorCode],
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
		IRBA.Code [IRBARegisteredAuditorCode],
		IIF(RBD.[IRBARegisteredAuditorID]>0,CONCAT(IRBA.AuditorName, ' from ',IRBA.AuditFirm, ' (',IRBA.PracticeNumber,')'),'') [IRBARegisteredAuditor],
		RBD.[SANASAccreditedAgencyID],
		SANAS.Code [SANASAccreditedAgencyCode],
		IIF(RBD.[SANASAccreditedAgencyID]>0,CONCAT(SANAS.Name, ' (',SANAS.Code,')'),'') SANASAccreditedAgency,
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
		RBD.ValidationStatusID,
		RBD.BBBEEStatusID,
		VS.[Code] AS ValidationStatusCode,
		ISNULL(RBD.[SubmitDate], '1900/01/01') [SubmitDate]
	FROM
		LinkRequestSupplierBBBEEDetails LRSBD WITH (NOLOCK)
		INNER JOIN RequestBBBEEDetails RBD WITH (NOLOCK) ON LRSBD.RequestBBBEEDetailsID = RBD.RequestBBBEEDetailsID
		LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = RBD.BBBEEVerificationRegulatorID
		LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = RBD.BBBEEStatusLevelOfContributorID
		LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = RBD.IRBARegisteredAuditorID
		LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = RBD.SANASAccreditedAgencyID
		LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = RBD.SectorCharterID
		LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = RBD.SubSectorCharterID
		LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = RBD.CertificateTypeID
		LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON RBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
	WHERE
		(LRSBD.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)
	--Insert masters
	INSERT INTO #BBBEEDetails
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
		MBD.[BlackYouth],
		MBD.[BlackDisabled],
		MBD.[BlackUnemployed],
		MBD.[BlackMilitaryVeterans],
		MBD.[BlackLivingInRuralAreas],
		MBD.[BlackLivingInTownships],
		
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
		IIF(MBD.[IRBARegisteredAuditorID]>0,CONCAT(IRBA.AuditorName, ' from ',IRBA.AuditFirm, ' (',IRBA.PracticeNumber,')'),'') [IRBARegisteredAuditor],
		MBD.[SANASAccreditedAgencyID],
		SANAS.Code [SANASAccreditedAgencyCode],
		IIF(MBD.[SANASAccreditedAgencyID]>0,CONCAT(SANAS.Name, ' (',SANAS.Code,')'),'') SANASAccreditedAgency,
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
		MBD.[EmpoweringSupplier],
		MBD.[LastValidationDate],
		MBD.ValidationStatusID,
		MBD.BBBEEStatusID,
		VS.[Code] AS ValidationStatusCode,
		'1900-01-01 00:00:00' AS [SubmitDate]      
	FROM
		LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
		INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
		LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
		LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
		LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
		LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
		LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
		LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
		LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
		LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
	WHERE
		(LMSBD.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
		AND MBD.[MasterBBBEEDetailsID] NOT IN (SELECT [MasterBBBEEDetailsID] FROM #BBBEEDetails)
        
	--SELECT output
	SELECT * FROM #BBBEEDetails 

	DROP TABLE #BBBEEDetails
END
GO
