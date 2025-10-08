using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Response.BulkFile;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetBBBEE : EntityBase
    {
        #region Properties
        public string CertificateTypeCode { get; set; }
        public string CertificateTypeName { get; set; }
        public string VerificationRegulatorCode { get; set; }
        public string VerificationRegulatorName { get; set; }
        public string CertificateNumber { get; set; }
        public DateTime CertificateIssueDate { get; set; }
        public DateTime CertificateExpiryDate { get; set; }
        public string StatusLevelOfContributorCode { get; set; }
        public string StatusLevelOfContributorName { get; set; }
        public decimal BlackOwnership { get; set; }
        public decimal BlackWomanOwnership { get; set; }
        public decimal BlackYouth { get; set; }
        public decimal BlackDisabled { get; set; }
        public decimal BlackUnemployed { get; set; }
        public decimal BlackMilitaryVeterans { get; set; }
        public decimal BlackLivingInRuralAreas { get; set; }
        public decimal BlackLivingInTownships { get; set; }
        public bool IsAcceptUnderstandAffidavid { get; set; }
        public string CertificateSignedBy { get; set; }
        public DateTime CertificateSignDate { get; set; }
        public string SectorCharterCode { get; set; }
        public string SectorCharterName { get; set; }
        public string SubSectorCharterCode { get; set; }
        public string SubSectorCharterName { get; set; }
        public bool ValueAddingSupplier { get; set; }
        public bool EmpoweringSupplier { get; set; }
        public string IRBARegisteredAuditorCode { get; set; }
        public string IRBARegisteredAuditorName { get; set; }
        public string SANASAccreditedAgencyCode { get; set; }
        public string SANASAccreditedAgencyName { get; set; }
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
        public string TotalAnnualTurnoverCode { get; set; }
        public string TotalAnnualTurnoverName { get; set; }
        public string FinancialYearStartDate { get; set; }
        public string FinancialYearEndDate { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }

        //V2 stuff below
        public string StatusTypeCode { get; set; }
        public string LastVerificationDate { get; set; }
        public string Field1 { get; set; }
        public string Field2 { get; set; }
        public string Field3 { get; set; }
        #endregion

        #region second properties
        public int RequestBBBEEDetailsID { get; set; }
        public int? CertificateTypeID { get; set; }
        public string CertificateType { get; set; }
        public int? SectorCharterID { get; set; }
        public string SectorCharter { get; set; }
        public int? SubSectorCharterID { get; set; }
        public string SubSectorCharter { get; set; }
        public int? BBBEEVerificationRegulatorID { get; set; }
        public string BBBEEVerificationRegulatorCode { get; set; }
        public string BBBEEVerificationRegulator { get; set; }
        public DateTime CertificateIssueExpiryDate { get; set; }
        public DateTime SwornAffidavitExpiryDate { get; set; }
        public string VerificationRegulatorFirmName { get; set; }
        public string VerificationRegulatorFirmPracticeNumber { get; set; }
        public string VerificationRegulatorStatus { get; set; }
        public int? BBBEEStatusLevelOfContributorID { get; set; }
        public string BBBEEStatusLevelOfContributorCode { get; set; }
        public string BBBEEStatusLevelOfContributor { get; set; }

        public string CertificateSignByName { get; set; }
        public int EditUserID { get; set; }
        public int CreatedUserID { get; set; }
        public int MasterBBBEEDetailsID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string AccountingOfficer { get; set; }
        public string SAIPANumber { get; set; }
        public string SAICANumber { get; set; }
 
        public int? TotalAnnualTurnoverID { get; set; }
        public string TotalAnnualTurnover { get; set; }
        public DateTime LastValidationDate { get; set; }
        public int ValidationStatusID { get; set; }
        public int BBBEEStatusID { get; set; }
        public string ValidationStatusCode { get; set; }
        public DateTime SubmitDate { get; set; }
        public bool IsVerified { get; set; }
        public bool RecordExists { get; set; }
        #endregion

          
        public void GetBulkFileSubsetBBBEE()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetBBBEE", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["CertificateTypeID"];
                    BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 1 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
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
                /*    BlackYouth = decimal.Parse(dt.GetDataCellValue(0, "BlackYouth"));
                    BlackDisabled = decimal.Parse(dt.GetDataCellValue(0, "BlackDisabled"));
                    BlackUnemployed = decimal.Parse(dt.GetDataCellValue(0, "BlackUnemployed"));
                    BlackMilitaryVeterans = decimal.Parse(dt.GetDataCellValue(0, "BlackMilitaryVeterans"));
                    BlackLivingInRuralAreas = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInRuralAreas"));
                    BlackLivingInTownships = decimal.Parse(dt.GetDataCellValue(0, "BlackLivingInTownships"));
                    */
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
                  //  IRBARegisteredAuditorID = (dt.Rows[0]["IRBARegisteredAuditorID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                 //   SANASAccreditedAgencyID = (dt.Rows[0]["SANASAccreditedAgencyID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "SANASAccreditedAgencyID").ToInt32();
                    IRBARegisteredAuditorCode = dt.GetDataCellValue(0, "IRBARegisteredAuditorCode");
                    SANASAccreditedAgencyCode = dt.GetDataCellValue(0, "SANASAccreditedAgencyCode");
                    IRBARegisteredAuditorName = dt.GetDataCellValue(0, "IRBARegisteredAuditor");
                    SANASAccreditedAgencyName = dt.GetDataCellValue(0, "SANASAccreditedAgency");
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
                    FinancialYearStartDate =   dt.GetDataCellValue(0, "FinancialYearStartDate");
                    FinancialYearEndDate =  dt.GetDataCellValue(0, "FinancialYearEndDate");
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
 
    }
}
