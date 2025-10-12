USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBBBEEAPIDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- === === === === === === === === === === === === === === ===
--Author: Dezi van Vuuren
    --Create date:
    --Description: Selects the details
--for the specified RequestBBBEEDetails
--Usage: EXEC[dbo]. [GetMasterBBBEEAPIDetails] 5982
    -- === === === === === === === === === === === === === === ===
    CREATE   PROCEDURE[dbo].[GetMasterBBBEEAPIDetails]
    (
        @MasterSupplierIdentificationID Int
    )
AS
BEGIN
SET NOCOUNT ON;
SET Transaction Isolation Level Read Uncommitted;

SELECT
0 AS[RequestBBBEEDetailsID],
    MBD. [CertificateTypeID],
    CT.Code[CertificateTypeCode],
    CT.Name[CertificateType],
    MBD. [SectorCharterID],
    SC.Code[SectorCharterCode],
    SC.Name[SectorCharter],
    MBD. [SubSectorCharterID],
    SSC.Code[SubSectorCharterCode],
    SSC.Name[SubSectorCharter],
    MBD. [BBBEEVerificationRegulatorID],
    VR.Code[BBBEEVerificationRegulatorCode],
    VR.Name[BBBEEVerificationRegulator],
    MBD. [CertificateNumber],
    CASE WHEN MBD. [CertificateTypeID] = 2 THEN MBD.CertificateSignDate ELSE MBD. [CertificateIssueDate] END AS CertificateIssueDate,
    CASE WHEN MBD. [CertificateTypeID] = 2 THEN MBD.SwornAffidavitExpiryDate ELSE MBD. [CertificateIssueExpiryDate] END AS CertificateIssueExpiryDate,
    MBD. [VerificationRegulatorName],
    MBD. [VerificationRegulatorFirmName],
    MBD. [VerificationRegulatorFirmPracticeNumber],
    MBD. [VerificationRegulatorStatus],
    MBD. [BBBEEStatusLevelOfContributorID],
    SLC.Code[BBBEEStatusLevelOfContributorCode],
    SLC.Name[BBBEEStatusLevelOfContributor],
    (SELECT SUM(
        ISNULL(mo.OwnershipPercentage, 0.00)) FROM MasterOwnership MO LEFT JOIN MDDirectorType DT WITH(NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID LEFT JOIN MDCountry MC WITH(NOLOCK) ON MC.CountryID = mo.CountryID LEFT JOIN MDIDType MDT WITH(NOLOCK) ON MDT.IDTypeID = MO.IDTypeID LEFT JOIN MDDirectorStatus MDS WITH(NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID LEFT JOIN LinkMasterSupplierOwnership LMO WITH(NOLOCK) ON MO.MasterOwnershipID = LMO.MasterOwnershipID LEFT JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID LEFT JOIN MDGender MDGEN WITH(NOLOCK) ON MDGEN.GenderID = MO.GenderID LEFT JOIN MDEthnicGroup MDETH WITH(NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID LEFT JOIN LinkRequestOwnershipDemographics LMS ON LMS.RequestOwnershipID = MO.MasterOwnershipID WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND MDETH.Code IN('B', 'I', 'C')) AS 'BlackOwnership',
    (SELECT SUM(
            ISNULL(mo.OwnershipPercentage, 0.00))
        'OwnershipPercentage'
        FROM MasterOwnership MO LEFT JOIN MDDirectorType DT WITH(NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID LEFT JOIN MDCountry MC WITH(NOLOCK) ON MC.CountryID = mo.CountryID LEFT JOIN MDIDType MDT WITH(NOLOCK) ON MDT.IDTypeID = MO.IDTypeID LEFT JOIN MDDirectorStatus MDS WITH(NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID LEFT JOIN LinkMasterSupplierOwnership LMO WITH(NOLOCK) ON MO.MasterOwnershipID = LMO.MasterOwnershipID LEFT JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID LEFT JOIN MDGender MDGEN WITH(NOLOCK) ON MDGEN.GenderID = MO.GenderID LEFT JOIN MDEthnicGroup MDETH WITH(NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID LEFT JOIN LinkRequestOwnershipDemographics LMS ON LMS.RequestOwnershipID = MO.MasterOwnershipID WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND MDGEN.Code = 'F'
        AND MDETH.Code IN('B', 'I', 'C')) AS 'BlackWomanOwnership',
    convert(varchar(15), isnull((select sum(mo1.OwnershipPercentage) from MasterOwnership mo1 inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID = mo1.MasterOwnershipID inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID = mo1.MasterOwnershipID left join MDEthnicGroup mde on mde.EthnicGroupID = mo1.EthnicGroupID left JOIN MDDemographics MDD ON MDD.DemographicsID = lod1.DemographicsID left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID where lo1.MasterSupplierID = MSI.MasterSupplierIdentificationID AND MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID and mo1.IsOwner = 1 AND MDD.EventCode IN('DEM_YOUTH') and mde.EventCode in ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED') and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005', '002', '003', '008', '009'))), 0)) as BlackYouth,
    MBD.BlackDisabled,
    MBD.BlackUnemployed,
    MBD.BlackMilitaryVeterans,
    MBD.BlackLivingInRuralAreas,
    MBD.BlackLivingInTownships,
    MBD.BBBEEStatusID,
    MBD. [IsAcceptUnderstandAffidavid],
    MBD. [ValueAddingSupplier],
    MBD. [AccountingOfficer],
    MBD. [SAIPANumber],
    MBD. [SAICANumber],
    MBD. [CertificateSignByName],
    MBD. [CertificateSignDate],
    MBD. [EditDate],
    MBD. [EditUserID],
    MBD. [CreatedDate],
    MBD. [CreatedUserID],
    MBD. [MasterBBBEEDetailsID],
    MBD. [IRBARegisteredAuditorID],
    IRBA.Code[IRBARegisteredAuditorCode],
    IIF(MBD. [IRBARegisteredAuditorID] > 0, CONCAT(IRBA.AuditorName, ' from ', IRBA.AuditFirm, ' (', IRBA.PracticeNumber, ')'), '')[IRBARegisteredAuditor],
    MBD. [SANASAccreditedAgencyID],
    SANAS.Code[SANASAccreditedAgencyCode],
    IIF(MBD. [SANASAccreditedAgencyID] > 0, CONCAT(SANAS.Name, ' (', SANAS.Code, ')'), '') SANASAccreditedAgency,
    MBD. [OwnershipScore],
    MBD. [ManagementControlScore],
    MBD. [EmploymentEquityScore],
    MBD. [SkillsDevelopmentScore],
    MBD. [PreferentialProcurementScore],
    MBD. [EnterpriseDevelopmentScore],
    MBD. [SocioEconomicDevelopmentScore],
    MBD. [EnterpriseSupplierDevelopmentScore],
    MBD. [LandOwnershipScore],
    MBD. [EmpowermentFinancingScore],
    MBD. [AccessFinancialServicesScore],
    MBD. [EconomicDevelopmentScore],
    MBD. [ForeignOwnershipScore],
    MSD. [TotalAnnualTurnoverID],
    TAT. [Code][TotalAnnualTurnoverCode],
    TAT. [Name][TotalAnnualTurnover],
    MSD. [FinancialYearStartDate],
    MBD. [FinancialYearEndDate],
    MBD. [EmpoweringSupplier],
    (SELECT A.NAME FROM MDBBBEEStatus A WHERE A.BBBEEStatusID = MBD.BBBEEStatusID) AS 'BBBEECertificateStatus'
FROM
LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
INNER JOIN MasterSupplierDetail MSD WITH(NOLOCK) ON MSD.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID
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
