using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterBBBEEDetails : EntityBase
    {
        #region Properties

        public int MasterBBBEEDetailsID { get; set; }
        public int? CertificateTypeID { get; set; }
        public int? SectorCharterID { get; set; }
        public int? SubSectorCharterID { get; set; }
        public int? BBBEEVerificationRegulatorID { get; set; }
        public string CertificateNumber { get; set; }
        public DateTime CertificateIssueDate { get; set; }
        public DateTime CertificateIssueExpiryDate { get; set; }
        public DateTime SwornAffidavitExpiryDate { get; set; }
        public string VerificationRegulatorName { get; set; }
        public string VerificationRegulatorFirmName { get; set; }
        public string VerificationRegulatorFirmPracticeNumber { get; set; }
        public string VerificationRegulatorStatus { get; set; }
        public int? BBBEEStatusLevelOfContributorID { get; set; }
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
        public bool ValueAddingSupplier { get; set; }
        public string AccountingOfficer { get; set; }
        public string SAIPANumber { get; set; }
        public string SAICANumber { get; set; }
        public int? IRBARegisteredAuditorID { get; set; }
        public int? SANASAccreditedAgencyID { get; set; }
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
        public bool EmpoweringSupplier { get; set; }

        public int MasterSupplierIdentificationID { get; set; }
        public DateTime LastValidationDate { get; set; }
        public int ValidationStatusID { get; set; }
        public int BBBEEStatusID { get; set; }
        public bool IsVerified { get; set; }
        public bool RecordExists { get; set; }

        public int RequestBBBEEDetailsID { get; set; }
        #endregion

        #region Select Methods


        /// <summary>
        /// Selects the details for the specifiedMasterBBBEEDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByMasterSupplier()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEDetailsDetailsByMasterSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    CertificateTypeID = dt.GetDataCellValue(0, "CertificateTypeID").ToInt32();
                    SectorCharterID = (dt.Rows[0]["SectorCharterID"] == DBNull.Value) ? null : (int?) dt.GetDataCellValue(0, "SectorCharterID").ToInt32();
                    SubSectorCharterID = (dt.Rows[0]["SubSectorCharterID"] == DBNull.Value) ? null : (int?) dt.GetDataCellValue(0, "SubSectorCharterID").ToInt32();
                    BBBEEVerificationRegulatorID = (dt.Rows[0]["BBBEEVerificationRegulatorID"] == DBNull.Value) ? null : (int?) dt.GetDataCellValue(0, "BBBEEVerificationRegulatorID").ToInt32();
                    CertificateNumber = dt.GetDataCellValue(0, "CertificateNumber");
                    CertificateIssueDate = dt.GetDataCellValue(0, "CertificateIssueDate").ToDateTime();
                    CertificateIssueExpiryDate = dt.GetDataCellValue(0, "CertificateIssueExpiryDate").ToDateTime();
                    VerificationRegulatorName = dt.GetDataCellValue(0, "VerificationRegulatorName");
                    VerificationRegulatorFirmName = dt.GetDataCellValue(0, "VerificationRegulatorFirmName");
                    VerificationRegulatorFirmPracticeNumber = dt.GetDataCellValue(0, "VerificationRegulatorFirmPracticeNumber");
                    VerificationRegulatorStatus = dt.GetDataCellValue(0, "VerificationRegulatorStatus");
                    BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? null : (int?) dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorID").ToInt32();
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
                    ValueAddingSupplier = dt.GetDataCellValue(0, "ValueAddingSupplier").ToBoolean();

                    AccountingOfficer = dt.GetDataCellValue(0, "AccountingOfficer");
                    SAICANumber = dt.GetDataCellValue(0, "SAICANumber");
                    SAIPANumber = dt.GetDataCellValue(0, "SAIPANumber");
                    IRBARegisteredAuditorID = (dt.Rows[0]["IRBARegisteredAuditorID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    SANASAccreditedAgencyID = (dt.Rows[0]["SANASAccreditedAgencyID"] == DBNull.Value) ? 0 : dt.GetDataCellValue(0, "SANASAccreditedAgencyID").ToInt32();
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
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEDetails.SelectMasterBBBEEDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEDetailsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID)

                });
              
                if (dt.Rows.Count > 0)
                {
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["CertificateTypeID"];
                    SectorCharterID = (dt.Rows[0]["SectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SectorCharterID"];
                    SubSectorCharterID = (dt.Rows[0]["SubSectorCharterID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["SubSectorCharterID"];
                    //SectorCharter = dt.GetDataCellValue(0, "SectorCharter");
                    //SubSectorCharter = dt.GetDataCellValue(0, "SubSectorCharter");
                    BBBEEVerificationRegulatorID = (dt.Rows[0]["BBBEEVerificationRegulatorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEVerificationRegulatorID"];
                    //BBBEEVerificationRegulator = dt.GetDataCellValue(0, "BBBEEVerificationRegulator");
                    CertificateNumber = dt.GetDataCellValue(0, "CertificateNumber");
                    CertificateIssueDate = dt.GetDataCellValue(0, "CertificateIssueDate").ToDateTime();
                    CertificateIssueExpiryDate = dt.GetDataCellValue(0, "CertificateIssueExpiryDate").ToDateTime();
                    VerificationRegulatorName = dt.GetDataCellValue(0, "VerificationRegulatorName");
                    VerificationRegulatorFirmName = dt.GetDataCellValue(0, "VerificationRegulatorFirmName");
                    VerificationRegulatorFirmPracticeNumber = dt.GetDataCellValue(0, "VerificationRegulatorFirmPracticeNumber");
                    VerificationRegulatorStatus = dt.GetDataCellValue(0, "VerificationRegulatorStatus");
                    BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? null : (int?)dt.Rows[0]["BBBEEStatusLevelOfContributorID"];
                    //BBBEEStatusLevelOfContributor = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributor");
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
                    //IRBARegisteredAuditor = dt.GetDataCellValue(0, "IRBARegisteredAuditor");
                    //SANASAccreditedAgency = dt.GetDataCellValue(0, "SANASAccreditedAgency");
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
                    LastValidationDate = (dt.Rows[0]["LastValidationDate"] == DBNull.Value) ? new DateTime(1900, 1, 1) : DateTime.Parse(dt.GetDataCellValue(0, "LastValidationDate"));
                    EmpoweringSupplier = (dt.Rows[0]["EmpoweringSupplier"] != DBNull.Value) && dt.GetDataCellValue(0, "EmpoweringSupplier").ToBoolean();
                    //SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
                    IsVerified = (dt.Rows[0]["IsVerified"] != DBNull.Value) && dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    SwornAffidavitExpiryDate = (dt.Rows[0]["SwornAffidavitExpiryDate"] == DBNull.Value) ? new DateTime(1900, 1, 1) : DateTime.Parse(dt.GetDataCellValue(0, "SwornAffidavitExpiryDate"));
                    RecordExists = true;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEDetails.SelectMasterBBBEEDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterBBBEEDetails
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
                    SQL.SQLParameter("CertificateTypeID", SqlDbType.Int, CertificateTypeID),
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID),
                    SQL.SQLParameter("SubSectorCharterID", SqlDbType.Int, SubSectorCharterID),
                    SQL.SQLParameter("BBBEEVerificationRegulatorID", SqlDbType.Int, BBBEEVerificationRegulatorID),
                    SQL.SQLParameter("CertificateNumber", SqlDbType.VarChar, CertificateNumber),
                    SQL.SQLParameter("CertificateIssueDate", SqlDbType.DateTime, CertificateIssueDate),
                    SQL.SQLParameter("CertificateIssueExpiryDate", SqlDbType.DateTime, CertificateIssueExpiryDate),
                    SQL.SQLParameter("SwornAffidavitExpiryDate", SqlDbType.DateTime, SwornAffidavitExpiryDate),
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
                    SQL.SQLParameter("BBBEEStatusID", SqlDbType.Int,  (BBBEEStatusID==0?null:(int?)BBBEEStatusID)),
                    SQL.SQLParameter("MasterBBBEEDetailsIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["MasterBBBEEDetailsIDOut"].Value != DBNull.Value)
                        {
                            MasterBBBEEDetailsID = (int)sqlManager.CurrentCommand.Parameters["MasterBBBEEDetailsIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEDetails.InsertUpdateMasterBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterBBBEEDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEDetails.DeleteMasterBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}