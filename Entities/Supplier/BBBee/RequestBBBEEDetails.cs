using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class RequestBBBEEDetails : EntityBase
    {
        #region Properties

        public int RequestBBBEEDetailsID { get; set; }
        public int? CertificateTypeID { get; set; }
        public string CertificateTypeCode { get; set; }
        public string CertificateType { get; set; }
        public int? SectorCharterID { get; set; }
        public string SectorCharterCode { get; set; }
        public string SectorCharter { get; set; }
        public int? SubSectorCharterID { get; set; }
        public string SubSectorCharterCode { get; set; }
        public string SubSectorCharter { get; set; }
        public int? BBBEEVerificationRegulatorID { get; set; }
        public string BBBEEVerificationRegulatorCode { get; set; }
        public string BBBEEVerificationRegulator { get; set; }
        public string CertificateNumber { get; set; }
        public DateTime CertificateIssueDate { get; set; }
        public DateTime CertificateIssueExpiryDate { get; set; }
        public DateTime SwornAffidavitExpiryDate { get; set; }
        public string VerificationRegulatorName { get; set; }
        public string VerificationRegulatorFirmName { get; set; }
        public string VerificationRegulatorFirmPracticeNumber { get; set; }
        public string VerificationRegulatorStatus { get; set; }
        public int? BBBEEStatusLevelOfContributorID { get; set; }
        public string BBBEEStatusLevelOfContributorCode { get; set; }
        public string BBBEEStatusLevelOfContributor { get; set; }
        public Decimal BlackOwnership { get; set; }
        public Decimal BlackWomanOwnership { get; set; }
        public Decimal BlackYouth { get; set; }
        public Decimal BlackDisabled { get; set; }
        public Decimal BlackUnemployed { get; set; }
        public Decimal BlackMilitaryVeterans { get; set; }
        public Decimal BlackLivingInRuralAreas { get; set; }
        public Decimal BlackLivingInTownships { get; set; }
        
        public bool IsAcceptUnderstandAffidavid { get; set; }
        public string CertificateSignByName { get; set; }
        public DateTime CertificateSignDate { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public int MasterBBBEEDetailsID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public bool ValueAddingSupplier { get; set; }
        public string AccountingOfficer { get; set; }
        public string SAIPANumber { get; set; }
        public string SAICANumber { get; set; }
        public int? IRBARegisteredAuditorID { get; set; }
        public int? SANASAccreditedAgencyID { get; set; }
        public string IRBARegisteredAuditorCode { get; set; }
        public string SANASAccreditedAgencyCode { get; set; }
        public string IRBARegisteredAuditor { get; set; }
        public string SANASAccreditedAgency { get; set; }
        public decimal OwnershipScore { get; set; }
	    public decimal ManagementControlScore { get; set; }
	    public decimal EmploymentEquityScore { get; set; }
	    public decimal SkillsDevelopmentScore { get; set; }
	    public decimal PreferentialProcurementScore { get; set; }
	    public decimal EnterpriseDevelopmentScore { get; set; }
	    public decimal SocioEconomicDevelopmentScore { get; set; }
        public decimal EnterpriseSupplierDevelopmentScore { get; set; }
        public decimal LandOwnershipScore { get; set; }
	    public decimal EmpowermentFinancingScore { get; set; }
	    public decimal AccessFinancialServicesScore { get; set; }
	    public decimal EconomicDevelopmentScore { get; set; }
	    public decimal ForeignOwnershipScore { get; set; }
        public int? TotalAnnualTurnoverID { get; set; }
        public string TotalAnnualTurnoverCode { get; set; }
        public string TotalAnnualTurnover { get; set; }
        public DateTime FinancialYearStartDate { get; set; }
        public DateTime FinancialYearEndDate { get; set; }
        public bool EmpoweringSupplier { get; set; }
        public string TotalAnnualTurnoverName { get; set; }
        public DateTime LastValidationDate { get; set; }
        public int ValidationStatusID { get; set; }
        public int BBBEEStatusID { get; set; }
        public string ValidationStatusCode { get; set; }
        public string BBBEECertificateStatus { get; set; }
        public DateTime SubmitDate { get; set; }
        public bool IsVerified { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestBBBEEDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBBBEEDetailsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["CertificateTypeID"];
                    SectorCharterID = (dt.Rows[0]["SectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SectorCharterID"];
                    SubSectorCharterID = (dt.Rows[0]["SubSectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SubSectorCharterID"];
                    SectorCharter = dt.GetDataCellValue(0, "SectorCharter");
                    SubSectorCharter = dt.GetDataCellValue(0, "SubSectorCharter");
                    BBBEEVerificationRegulatorID = (dt.Rows[0]["BBBEEVerificationRegulatorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEVerificationRegulatorID"];
                    BBBEEVerificationRegulator = dt.GetDataCellValue(0, "BBBEEVerificationRegulator");
                    CertificateNumber = dt.GetDataCellValue(0, "CertificateNumber");
                    CertificateIssueDate = dt.GetDataCellValue(0, "CertificateIssueDate").ToDateTime();
                    CertificateIssueExpiryDate = dt.GetDataCellValue(0, "CertificateIssueExpiryDate").ToDateTime();
                    VerificationRegulatorName = dt.GetDataCellValue(0, "VerificationRegulatorName");
                    VerificationRegulatorFirmName = dt.GetDataCellValue(0, "VerificationRegulatorFirmName");
                    VerificationRegulatorFirmPracticeNumber = dt.GetDataCellValue(0, "VerificationRegulatorFirmPracticeNumber");
                    VerificationRegulatorStatus = dt.GetDataCellValue(0, "VerificationRegulatorStatus");
                    BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEStatusLevelOfContributorID"];
                    BBBEEStatusLevelOfContributor = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributor");
                    BlackOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackOwnership"));
                    BlackWomanOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackWomanOwnership"));
                    BlackYouth = decimal.Parse(dt.GetDataCellValue(0, "BlackYouth"));
                    BlackDisabled = decimal.Parse(dt.GetDataCellValue(0, "BlackDisabled"));
                    BlackUnemployed = decimal.Parse(dt.GetDataCellValue(0, "BlackUnemployed"));
                    BlackMilitaryVeterans = decimal.Parse(dt.GetDataCellValue(0, "BlackMilitaryVeterans"));
                    BlackLivingInRuralAreas = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInRuralAreas"));
                    BlackLivingInTownships = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInTownships"));
                    
                    IsAcceptUnderstandAffidavid = dt.GetDataCellValue(0, "IsAcceptUnderstandAffidavid").ToBoolean();
                    CertificateSignByName = dt.GetDataCellValue(0, "CertificateSignByName");
                    CertificateSignDate = dt.GetDataCellValue(0, "CertificateSignDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    ValueAddingSupplier = dt.GetDataCellValue(0, "ValueAddingSupplier").ToBoolean();
                    
                    AccountingOfficer = dt.GetDataCellValue(0, "AccountingOfficer");
                    SAICANumber = dt.GetDataCellValue(0, "SAICANumber");
                    SAIPANumber = dt.GetDataCellValue(0, "SAIPANumber");
                    IRBARegisteredAuditorID = (dt.Rows[0]["IRBARegisteredAuditorID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    SANASAccreditedAgencyID = (dt.Rows[0]["SANASAccreditedAgencyID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "SANASAccreditedAgencyID").ToInt32();
                    IRBARegisteredAuditor = dt.GetDataCellValue(0, "IRBARegisteredAuditor");
                    SANASAccreditedAgency = dt.GetDataCellValue(0, "SANASAccreditedAgency");
                    OwnershipScore = (dt.Rows[0]["OwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnershipScore"));
                    ManagementControlScore = (dt.Rows[0]["ManagementControlScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ManagementControlScore"));
                    EmploymentEquityScore = (dt.Rows[0]["EmploymentEquityScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmploymentEquityScore"));
                    SkillsDevelopmentScore = (dt.Rows[0]["SkillsDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SkillsDevelopmentScore"));
                    PreferentialProcurementScore = (dt.Rows[0]["PreferentialProcurementScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "PreferentialProcurementScore"));
                    EnterpriseDevelopmentScore = (dt.Rows[0]["EnterpriseDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseDevelopmentScore"));
                    SocioEconomicDevelopmentScore = (dt.Rows[0]["SocioEconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SocioEconomicDevelopmentScore"));
                    EnterpriseSupplierDevelopmentScore = (dt.Rows[0]["EnterpriseSupplierDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseSupplierDevelopmentScore"));
                    LandOwnershipScore = (dt.Rows[0]["LandOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "LandOwnershipScore"));
                    EmpowermentFinancingScore = (dt.Rows[0]["EmpowermentFinancingScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmpowermentFinancingScore"));
                    AccessFinancialServicesScore = (dt.Rows[0]["AccessFinancialServicesScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "AccessFinancialServicesScore"));
                    EconomicDevelopmentScore = (dt.Rows[0]["EconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EconomicDevelopmentScore"));
                    ForeignOwnershipScore = (dt.Rows[0]["ForeignOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ForeignOwnershipScore"));
                    LastValidationDate = (dt.Rows[0]["LastValidationDate"] == DBNull.Value) ? new DateTime(1900,1,1) : DateTime.Parse(dt.GetDataCellValue(0, "LastValidationDate"));
                    EmpoweringSupplier = (dt.Rows[0]["EmpoweringSupplier"] != DBNull.Value) && dt.GetDataCellValue(0, "EmpoweringSupplier").ToBoolean();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
                    IsVerified = (dt.Rows[0]["IsVerified"] != DBNull.Value) && dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    SwornAffidavitExpiryDate = (dt.Rows[0]["SwornAffidavitExpiryDate"] == DBNull.Value) ? new DateTime(1900, 1, 1) : DateTime.Parse(dt.GetDataCellValue(0, "SwornAffidavitExpiryDate"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDetails.SelectRequestBBBEEDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedRequestBBBEEDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsBySupplier()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBBBEEDetailsDetailsBySupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["CertificateTypeID"];
                    CertificateTypeCode = dt.GetDataCellValue(0, "CertificateTypeCode");
                    CertificateType = dt.GetDataCellValue(0, "CertificateType");
                    SectorCharterID = (dt.Rows[0]["SectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SectorCharterID"];
                    SubSectorCharterID = (dt.Rows[0]["SubSectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SubSectorCharterID"];
                    SectorCharterCode = dt.GetDataCellValue(0, "SectorCharterCode");
                    SubSectorCharterCode = dt.GetDataCellValue(0, "SubSectorCharterCode");
                    SectorCharter = dt.GetDataCellValue(0, "SectorCharter");
                    SubSectorCharter = dt.GetDataCellValue(0, "SubSectorCharter");
                    BBBEEVerificationRegulatorID = (dt.Rows[0]["BBBEEVerificationRegulatorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEVerificationRegulatorID"];
                    BBBEEVerificationRegulatorCode = dt.GetDataCellValue(0, "BBBEEVerificationRegulatorCode");
                    BBBEEVerificationRegulator = dt.GetDataCellValue(0, "BBBEEVerificationRegulator");
                    CertificateNumber = dt.GetDataCellValue(0, "CertificateNumber");
                    CertificateIssueDate = dt.GetDataCellValue(0, "CertificateIssueDate").ToDateTime();
                    CertificateIssueExpiryDate = dt.GetDataCellValue(0, "CertificateIssueExpiryDate").ToDateTime();
                    VerificationRegulatorName = dt.GetDataCellValue(0, "VerificationRegulatorName");
                    VerificationRegulatorFirmName = dt.GetDataCellValue(0, "VerificationRegulatorFirmName");
                    VerificationRegulatorFirmPracticeNumber = dt.GetDataCellValue(0, "VerificationRegulatorFirmPracticeNumber");
                    VerificationRegulatorStatus = dt.GetDataCellValue(0, "VerificationRegulatorStatus");
                    BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEStatusLevelOfContributorID"];
                    BBBEEStatusLevelOfContributorCode = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorCode");
                    BBBEEStatusLevelOfContributor = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributor");
                    BlackOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackOwnership"));
                    BlackWomanOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackWomanOwnership"));
                    BlackYouth = decimal.Parse(dt.GetDataCellValue(0, "BlackYouth"));
                    BlackDisabled = decimal.Parse(dt.GetDataCellValue(0, "BlackDisabled"));
                    BlackUnemployed = decimal.Parse(dt.GetDataCellValue(0, "BlackUnemployed"));
                    BlackMilitaryVeterans = decimal.Parse(dt.GetDataCellValue(0, "BlackMilitaryVeterans"));
                    BlackLivingInRuralAreas = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInRuralAreas"));
                    BlackLivingInTownships = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInTownships"));
                    
                    IsAcceptUnderstandAffidavid = dt.GetDataCellValue(0, "IsAcceptUnderstandAffidavid").ToBoolean();
                    CertificateSignByName = dt.GetDataCellValue(0, "CertificateSignByName");
                    CertificateSignDate = dt.GetDataCellValue(0, "CertificateSignDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    ValueAddingSupplier = dt.GetDataCellValue(0, "ValueAddingSupplier").ToBoolean();
                    AccountingOfficer = dt.GetDataCellValue(0, "AccountingOfficer");
                    SAICANumber = dt.GetDataCellValue(0, "SAICANumber");
                    SAIPANumber = dt.GetDataCellValue(0, "SAIPANumber");
                    IRBARegisteredAuditorID = (dt.Rows[0]["IRBARegisteredAuditorID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    SANASAccreditedAgencyID = (dt.Rows[0]["SANASAccreditedAgencyID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "SANASAccreditedAgencyID").ToInt32();
                    IRBARegisteredAuditorCode = dt.GetDataCellValue(0, "IRBARegisteredAuditorCode");
                    SANASAccreditedAgencyCode = dt.GetDataCellValue(0, "SANASAccreditedAgencyCode");
                    IRBARegisteredAuditor = dt.GetDataCellValue(0, "IRBARegisteredAuditor");
                    SANASAccreditedAgency = dt.GetDataCellValue(0, "SANASAccreditedAgency");
                    OwnershipScore = (dt.Rows[0]["OwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnershipScore"));
                    ManagementControlScore = (dt.Rows[0]["ManagementControlScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ManagementControlScore"));
                    EmploymentEquityScore = (dt.Rows[0]["EmploymentEquityScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmploymentEquityScore"));
                    SkillsDevelopmentScore = (dt.Rows[0]["SkillsDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SkillsDevelopmentScore"));
                    PreferentialProcurementScore = (dt.Rows[0]["PreferentialProcurementScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "PreferentialProcurementScore"));
                    EnterpriseDevelopmentScore = (dt.Rows[0]["EnterpriseDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseDevelopmentScore"));
                    SocioEconomicDevelopmentScore = (dt.Rows[0]["SocioEconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SocioEconomicDevelopmentScore"));
                    EnterpriseSupplierDevelopmentScore = (dt.Rows[0]["EnterpriseSupplierDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseSupplierDevelopmentScore"));
                    LandOwnershipScore = (dt.Rows[0]["LandOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "LandOwnershipScore"));
                    EmpowermentFinancingScore = (dt.Rows[0]["EmpowermentFinancingScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmpowermentFinancingScore"));
                    AccessFinancialServicesScore = (dt.Rows[0]["AccessFinancialServicesScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "AccessFinancialServicesScore"));
                    EconomicDevelopmentScore = (dt.Rows[0]["EconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EconomicDevelopmentScore"));
                    ForeignOwnershipScore = (dt.Rows[0]["ForeignOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ForeignOwnershipScore"));
                    EmpoweringSupplier = (dt.Rows[0]["EmpoweringSupplier"] != DBNull.Value) && dt.GetDataCellValue(0, "EmpoweringSupplier").ToBoolean();
                    LastValidationDate = dt.Rows[0]["LastValidationDate"] != DBNull.Value ?  dt.GetDataCellValue(0, "LastValidationDate").ToDateTime():new DateTime(1900,1,1);
                    ValidationStatusID = (dt.Rows[0]["ValidationStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "ValidationStatusID"));
                    BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
                    ValidationStatusCode = dt.GetDataCellValue(0, "ValidationStatusCode");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDetails.GetRequestBBBEEDetailsDetailsBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void GetMasterBBBEEAPIDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEAPIDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["CertificateTypeID"]; 
                    BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 1 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
                    BBBEECertificateStatus = dt.GetDataCellValue(0, "BBBEECertificateStatus");
                    CertificateTypeCode = dt.GetDataCellValue(0, "CertificateTypeCode");
                    CertificateType = dt.GetDataCellValue(0, "CertificateType");
                    SectorCharterID = (dt.Rows[0]["SectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SectorCharterID"];
                    SubSectorCharterID = (dt.Rows[0]["SubSectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SubSectorCharterID"];
                    SectorCharterCode = dt.GetDataCellValue(0, "SectorCharterCode");
                    SubSectorCharterCode = dt.GetDataCellValue(0, "SubSectorCharterCode");
                    SectorCharter = dt.GetDataCellValue(0, "SectorCharter");
                    SubSectorCharter = dt.GetDataCellValue(0, "SubSectorCharter");
                    BBBEEVerificationRegulatorID = (dt.Rows[0]["BBBEEVerificationRegulatorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEVerificationRegulatorID"];
                    BBBEEVerificationRegulatorCode = dt.GetDataCellValue(0, "BBBEEVerificationRegulatorCode");
                    BBBEEVerificationRegulator = dt.GetDataCellValue(0, "BBBEEVerificationRegulator");
                    CertificateNumber = dt.GetDataCellValue(0, "CertificateNumber");
                    CertificateIssueDate = dt.GetDataCellValue(0, "CertificateIssueDate").ToDateTime();
                    CertificateIssueExpiryDate = dt.GetDataCellValue(0, "CertificateIssueExpiryDate").ToDateTime();
                    VerificationRegulatorName = dt.GetDataCellValue(0, "VerificationRegulatorName");
                    VerificationRegulatorFirmName = dt.GetDataCellValue(0, "VerificationRegulatorFirmName");
                    VerificationRegulatorFirmPracticeNumber = dt.GetDataCellValue(0, "VerificationRegulatorFirmPracticeNumber");
                    VerificationRegulatorStatus = dt.GetDataCellValue(0, "VerificationRegulatorStatus");
                    BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEStatusLevelOfContributorID"];
                    BBBEEStatusLevelOfContributorCode = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorCode");
                    BBBEEStatusLevelOfContributor = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributor");
                    BlackOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackOwnership"));
                    BlackWomanOwnership = decimal.Parse(dt.GetDataCellValue(0, "BlackWomanOwnership"));
                    BlackYouth = decimal.Parse(dt.GetDataCellValue(0, "BlackYouth"));
                    BlackDisabled = decimal.Parse(dt.GetDataCellValue(0, "BlackDisabled"));
                    BlackUnemployed = decimal.Parse(dt.GetDataCellValue(0, "BlackUnemployed"));
                    BlackMilitaryVeterans = decimal.Parse(dt.GetDataCellValue(0, "BlackMilitaryVeterans"));
                    BlackLivingInRuralAreas = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInRuralAreas"));
                    BlackLivingInTownships = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInTownships"));
                    
                    IsAcceptUnderstandAffidavid = dt.GetDataCellValue(0, "IsAcceptUnderstandAffidavid").ToBoolean();
                    CertificateSignByName = dt.GetDataCellValue(0, "CertificateSignByName");
                    CertificateSignDate = dt.GetDataCellValue(0, "CertificateSignDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    ValueAddingSupplier = dt.GetDataCellValue(0, "ValueAddingSupplier").ToBoolean();
                    AccountingOfficer = dt.GetDataCellValue(0, "AccountingOfficer");
                    SAICANumber = dt.GetDataCellValue(0, "SAICANumber");
                    SAIPANumber = dt.GetDataCellValue(0, "SAIPANumber");
                    IRBARegisteredAuditorID = (dt.Rows[0]["IRBARegisteredAuditorID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    SANASAccreditedAgencyID = (dt.Rows[0]["SANASAccreditedAgencyID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "SANASAccreditedAgencyID").ToInt32();
                    IRBARegisteredAuditorCode = dt.GetDataCellValue(0, "IRBARegisteredAuditorCode");
                    SANASAccreditedAgencyCode = dt.GetDataCellValue(0, "SANASAccreditedAgencyCode");
                    IRBARegisteredAuditor = dt.GetDataCellValue(0, "IRBARegisteredAuditor");
                    SANASAccreditedAgency = dt.GetDataCellValue(0, "SANASAccreditedAgency");
                    OwnershipScore = (dt.Rows[0]["OwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnershipScore"));
                    ManagementControlScore = (dt.Rows[0]["ManagementControlScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ManagementControlScore"));
                    EmploymentEquityScore = (dt.Rows[0]["EmploymentEquityScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmploymentEquityScore"));
                    SkillsDevelopmentScore = (dt.Rows[0]["SkillsDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SkillsDevelopmentScore"));
                    PreferentialProcurementScore = (dt.Rows[0]["PreferentialProcurementScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "PreferentialProcurementScore"));
                    EnterpriseDevelopmentScore = (dt.Rows[0]["EnterpriseDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseDevelopmentScore"));
                    SocioEconomicDevelopmentScore = (dt.Rows[0]["SocioEconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "SocioEconomicDevelopmentScore"));
                    EnterpriseSupplierDevelopmentScore = (dt.Rows[0]["EnterpriseSupplierDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EnterpriseSupplierDevelopmentScore"));
                    LandOwnershipScore = (dt.Rows[0]["LandOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "LandOwnershipScore"));
                    EmpowermentFinancingScore = (dt.Rows[0]["EmpowermentFinancingScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EmpowermentFinancingScore"));
                    AccessFinancialServicesScore = (dt.Rows[0]["AccessFinancialServicesScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "AccessFinancialServicesScore"));
                    EconomicDevelopmentScore = (dt.Rows[0]["EconomicDevelopmentScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "EconomicDevelopmentScore"));
                    ForeignOwnershipScore = (dt.Rows[0]["ForeignOwnershipScore"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ForeignOwnershipScore"));
                    EmpoweringSupplier = (dt.Rows[0]["EmpoweringSupplier"] != DBNull.Value) && dt.GetDataCellValue(0, "EmpoweringSupplier").ToBoolean();
                    TotalAnnualTurnoverCode = dt.GetDataCellValue(0, "TotalAnnualTurnoverCode");
                    TotalAnnualTurnoverName = dt.GetDataCellValue(0, "TotalAnnualTurnover"); ;
                    TotalAnnualTurnoverID = (dt.Rows[0]["TotalAnnualTurnoverID"] == DBNull.Value) ? 0 : (int)dt.Rows[0]["TotalAnnualTurnoverID"];
                    TotalAnnualTurnover = dt.GetDataCellValue(0, "TotalAnnualTurnover");
                    FinancialYearStartDate = (dt.Rows[0]["FinancialYearStartDate"] == DBNull.Value) ? DateTime.Parse("1900/01/01") : dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime();
                    FinancialYearEndDate = (dt.Rows[0]["FinancialYearEndDate"] == DBNull.Value) ? DateTime.Parse("1900/01/01") : dt.GetDataCellValue(0, "FinancialYearEndDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDetails.GetRequestBBBEEDetailsDetailsBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestBBBEEDetails
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    SQL.SQLParameter("CertificateTypeID", SqlDbType.Int, CertificateTypeID),
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID),
                    SQL.SQLParameter("SubSectorCharterID", SqlDbType.Int, SubSectorCharterID),
                    SQL.SQLParameter("BBBEEVerificationRegulatorID", SqlDbType.Int, BBBEEVerificationRegulatorID),
                    SQL.SQLParameter("CertificateNumber", SqlDbType.VarChar, CertificateNumber),
                    SQL.SQLParameter("CertificateIssueDate", SqlDbType.DateTime, CertificateIssueDate),
                    SQL.SQLParameter("CertificateIssueExpiryDate", SqlDbType.DateTime, CertificateIssueExpiryDate),
                    SQL.SQLParameter("SwornAffidavitExpiryDate", SqlDbType.DateTime,  (SwornAffidavitExpiryDate==DateTime.MinValue?new DateTime(1900,1,1):SwornAffidavitExpiryDate)),
                    SQL.SQLParameter("IsVerified", SqlDbType.Bit, IsVerified),

                    SQL.SQLParameter("VerificationRegulatorName", SqlDbType.VarChar, VerificationRegulatorName),
                    SQL.SQLParameter("VerificationRegulatorFirmName", SqlDbType.VarChar, VerificationRegulatorFirmName),
                    SQL.SQLParameter("VerificationRegulatorFirmPracticeNumber", SqlDbType.VarChar, VerificationRegulatorFirmPracticeNumber),
                    SQL.SQLParameter("VerificationRegulatorStatus", SqlDbType.VarChar, VerificationRegulatorStatus),
                    SQL.SQLParameter("BBBEEStatusLevelOfContributorID", SqlDbType.Int, BBBEEStatusLevelOfContributorID),
                    SQL.SQLParameter("BlackOwnership", SqlDbType.Money, BlackOwnership),
                    SQL.SQLParameter("BlackWomanOwnership", SqlDbType.Money, BlackWomanOwnership),
                    SQL.SQLParameter("BlackYouth", SqlDbType.Money, BlackYouth),
                    SQL.SQLParameter("BlackDisabled", SqlDbType.Money, BlackDisabled),
                    SQL.SQLParameter("BlackUnemployed", SqlDbType.Money, BlackUnemployed),
                    SQL.SQLParameter("BlackMilitaryVeterans", SqlDbType.Money, BlackMilitaryVeterans),
                    SQL.SQLParameter("BlackLivingInRuralAreas", SqlDbType.Money, BlackLivingInRuralAreas),
                    SQL.SQLParameter("BlackLivingInTownships", SqlDbType.Money, BlackLivingInTownships),
                    
                    SQL.SQLParameter("IsAcceptUnderstandAffidavid", SqlDbType.Bit, IsAcceptUnderstandAffidavid),
                    SQL.SQLParameter("ValueAddingSupplier", SqlDbType.Bit, ValueAddingSupplier),
                    SQL.SQLParameter("AccountingOfficer", SqlDbType.VarChar, AccountingOfficer),
                    SQL.SQLParameter("SAIPANumber", SqlDbType.VarChar, SAIPANumber),
                    SQL.SQLParameter("SAICANumber", SqlDbType.VarChar, SAICANumber),
                    SQL.SQLParameter("CertificateSignByName", SqlDbType.VarChar, CertificateSignByName),
                    SQL.SQLParameter("CertificateSignDate", SqlDbType.DateTime, CertificateSignDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
                    SQL.SQLParameter("IRBARegisteredAuditorID", SqlDbType.Int, IRBARegisteredAuditorID),
                    SQL.SQLParameter("SANASAccreditedAgencyID", SqlDbType.Int, SANASAccreditedAgencyID),
                    SQL.SQLParameter("OwnershipScore", SqlDbType.Decimal, OwnershipScore),
                    SQL.SQLParameter("ManagementControlScore", SqlDbType.Decimal, ManagementControlScore),
                    SQL.SQLParameter("EmploymentEquityScore", SqlDbType.Decimal, EmploymentEquityScore),
                    SQL.SQLParameter("SkillsDevelopmentScore", SqlDbType.Decimal, SkillsDevelopmentScore),
                    SQL.SQLParameter("PreferentialProcurementScore", SqlDbType.Decimal, PreferentialProcurementScore),
                    SQL.SQLParameter("EnterpriseDevelopmentScore", SqlDbType.Decimal, EnterpriseDevelopmentScore),
                    SQL.SQLParameter("SocioEconomicDevelopmentScore", SqlDbType.Decimal, SocioEconomicDevelopmentScore),
                    SQL.SQLParameter("EnterpriseSupplierDevelopmentScore", SqlDbType.Decimal, EnterpriseSupplierDevelopmentScore),
                    SQL.SQLParameter("LandOwnershipScore", SqlDbType.Decimal, LandOwnershipScore),
                    SQL.SQLParameter("EmpowermentFinancingScore", SqlDbType.Decimal, EmpowermentFinancingScore),
                    SQL.SQLParameter("AccessFinancialServicesScore", SqlDbType.Decimal, AccessFinancialServicesScore),
                    SQL.SQLParameter("EconomicDevelopmentScore", SqlDbType.Decimal, EconomicDevelopmentScore),
                    SQL.SQLParameter("ForeignOwnershipScore", SqlDbType.Decimal, ForeignOwnershipScore),
                    SQL.SQLParameter("EmpoweringSupplier", SqlDbType.Bit, EmpoweringSupplier),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, (LastValidationDate==DateTime.MinValue?new DateTime(1900,1,1):LastValidationDate)),
                    SQL.SQLParameter("ValidationStatusID", SqlDbType.Int, (ValidationStatusID==0?null:(int?)ValidationStatusID)),
                    SQL.SQLParameter("BBBEEStatusID", SqlDbType.Int, (BBBEEStatusID==0?null:(int?)BBBEEStatusID)),
                    SQL.SQLParameter("RequestBBBEEDetailsIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestBBBEEDetailsIDOut"].Value != DBNull.Value)
                    {
                        RequestBBBEEDetailsID = (int)sqlManager.CurrentCommand.Parameters["RequestBBBEEDetailsIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDetails.InsertUpdateRequestBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestBBBEEDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDetails.DeleteRequestBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}