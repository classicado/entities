using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterBBBEESBDDetails : EntityBase
    {
        #region Properties

        public int MasterBBBEESBDDetailsID { get; set; }
        public int MasterBBBEEDetailsID { get; set; }
        public bool IsStartupEnterprise { get; set; }
        public Decimal AnnualTurnover { get; set; }
        public DateTime FinancialYearStartDate { get; set; }
        public DateTime FinancialYearEndDate { get; set; }
        public Decimal GrossAssetValue { get; set; }
        public bool IsScoredAsQSE { get; set; }
        public bool IsScoredAsGeneric { get; set; }
        public bool IsPastContractOrganStateTerminated { get; set; }
        public string PastContractOrganStateTerminatedDescription { get; set; }
        public bool IsPastBusinessExistDifferentName { get; set; }
        public int PastBusinessSupplierClassificationID { get; set; }
        public int PastBusinessSupplierSubClassificationID { get; set; }
        public int PastBusinessGovernmentTypeID { get; set; }
        public int PastBusinessIDTypeID { get; set; }
        public int PastBusinessCountryOfOriginID { get; set; }
        public int PastBusinessBusinessStatusID { get; set; }
        public string PastBusinessLegalName { get; set; }
        public string PastBusinessSAIDNumber { get; set; }
        public string PastBusinessForeignIDNumber { get; set; }
        public string PastBusinessForeignPassportNumber { get; set; }
        public string PastBusinessWorkPermitNumber { get; set; }
        public string PastBusinessSACompanyNumber { get; set; }
        public string PastBusinessForeignCompanyRegistrationNumber { get; set; }
        public string PastBusinessSATrustRegistrationNumber { get; set; }
        public string PastBusinessForeignTrustRegistrationNumber { get; set; }
        public bool IsNPBTMoreThan25PercAnnualTurnover { get; set; }
        public bool Is25PercSalesFromLocalSupplier { get; set; }
        public bool Is50PercJobsCreatedBlack { get; set; }
        public bool Is25PercRawMaterialTransformation { get; set; }
        public bool Is12DaysAnumAssistingBenificiaries { get; set; }
        public bool Is85PercLabourCostSAEmp { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterBBBEESBDDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEESBDDetailsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEESBDDetailsID", SqlDbType.Int, MasterBBBEESBDDetailsID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterBBBEESBDDetailsID = dt.GetDataCellValue(0, "MasterBBBEESBDDetailsID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    IsStartupEnterprise = dt.GetDataCellValue(0, "IsStartupEnterprise").ToBoolean();
                    AnnualTurnover = decimal.Parse(dt.GetDataCellValue(0, "AnnualTurnover"));
                    FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime();
                    FinancialYearEndDate = dt.GetDataCellValue(0, "FinancialYearEndDate").ToDateTime();
                    GrossAssetValue = decimal.Parse(dt.GetDataCellValue(0, "GrossAssetValue"));
                    IsScoredAsQSE = dt.GetDataCellValue(0, "IsScoredAsQSE").ToBoolean();
                    IsScoredAsGeneric = dt.GetDataCellValue(0, "IsScoredAsGeneric").ToBoolean();
                    IsPastContractOrganStateTerminated = dt.GetDataCellValue(0, "IsPastContractOrganStateTerminated").ToBoolean();
                    PastContractOrganStateTerminatedDescription = dt.GetDataCellValue(0, "PastContractOrganStateTerminatedDescription");
                    IsPastBusinessExistDifferentName = dt.GetDataCellValue(0, "IsPastBusinessExistDifferentName").ToBoolean();
                    PastBusinessSupplierClassificationID = dt.GetDataCellValue(0, "PastBusinessSupplierClassificationID").ToInt32();
                    PastBusinessSupplierSubClassificationID = dt.GetDataCellValue(0, "PastBusinessSupplierSubClassificationID").ToInt32();
                    PastBusinessGovernmentTypeID = dt.GetDataCellValue(0, "PastBusinessGovernmentTypeID").ToInt32();
                    PastBusinessIDTypeID = dt.GetDataCellValue(0, "PastBusinessIDTypeID").ToInt32();
                    PastBusinessCountryOfOriginID = dt.GetDataCellValue(0, "PastBusinessCountryOfOriginID").ToInt32();
                    PastBusinessBusinessStatusID = dt.GetDataCellValue(0, "PastBusinessBusinessStatusID").ToInt32();
                    PastBusinessLegalName = dt.GetDataCellValue(0, "PastBusinessLegalName");
                    PastBusinessSAIDNumber = dt.GetDataCellValue(0, "PastBusinessSAIDNumber");
                    PastBusinessForeignIDNumber = dt.GetDataCellValue(0, "PastBusinessForeignIDNumber");
                    PastBusinessForeignPassportNumber = dt.GetDataCellValue(0, "PastBusinessForeignPassportNumber");
                    PastBusinessWorkPermitNumber = dt.GetDataCellValue(0, "PastBusinessWorkPermitNumber");
                    PastBusinessSACompanyNumber = dt.GetDataCellValue(0, "PastBusinessSACompanyNumber");
                    PastBusinessForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessForeignCompanyRegistrationNumber");
                    PastBusinessSATrustRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessSATrustRegistrationNumber");
                    PastBusinessForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessForeignTrustRegistrationNumber");
                    IsNPBTMoreThan25PercAnnualTurnover = dt.GetDataCellValue(0, "IsNPBTMoreThan25PercAnnualTurnover").ToBoolean();
                    Is25PercSalesFromLocalSupplier = dt.GetDataCellValue(0, "Is25PercSalesFromLocalSupplier").ToBoolean();
                    Is50PercJobsCreatedBlack = dt.GetDataCellValue(0, "Is50PercJobsCreatedBlack").ToBoolean();
                    Is25PercRawMaterialTransformation = dt.GetDataCellValue(0, "Is25PercRawMaterialTransformation").ToBoolean();
                    Is12DaysAnumAssistingBenificiaries = dt.GetDataCellValue(0, "Is12DaysAnumAssistingBenificiaries").ToBoolean();
                    Is85PercLabourCostSAEmp = dt.GetDataCellValue(0, "Is85PercLabourCostSAEmp").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEESBDDetails.SelectMasterBBBEESBDDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMasterBBBEESBDDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByMasterSupplier()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEESBDDetailsDetailsByMasterSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    MasterBBBEESBDDetailsID = dt.GetDataCellValue(0, "MasterBBBEESBDDetailsID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    IsStartupEnterprise = dt.GetDataCellValue(0, "IsStartupEnterprise").ToBoolean();
                    AnnualTurnover = decimal.Parse(dt.GetDataCellValue(0, "AnnualTurnover"));
                    FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime();
                    FinancialYearEndDate = dt.GetDataCellValue(0, "FinancialYearEndDate").ToDateTime();
                    GrossAssetValue = decimal.Parse(dt.GetDataCellValue(0, "GrossAssetValue"));
                    IsScoredAsQSE = dt.GetDataCellValue(0, "IsScoredAsQSE").ToBoolean();
                    IsScoredAsGeneric = dt.GetDataCellValue(0, "IsScoredAsGeneric").ToBoolean();
                    IsPastContractOrganStateTerminated = dt.GetDataCellValue(0, "IsPastContractOrganStateTerminated").ToBoolean();
                    PastContractOrganStateTerminatedDescription = dt.GetDataCellValue(0, "PastContractOrganStateTerminatedDescription");
                    IsPastBusinessExistDifferentName = dt.GetDataCellValue(0, "IsPastBusinessExistDifferentName").ToBoolean();
                    PastBusinessSupplierClassificationID = dt.GetDataCellValue(0, "PastBusinessSupplierClassificationID").ToInt32();
                    PastBusinessSupplierSubClassificationID = dt.GetDataCellValue(0, "PastBusinessSupplierSubClassificationID").ToInt32();
                    PastBusinessGovernmentTypeID = dt.GetDataCellValue(0, "PastBusinessGovernmentTypeID").ToInt32();
                    PastBusinessIDTypeID = dt.GetDataCellValue(0, "PastBusinessIDTypeID").ToInt32();
                    PastBusinessCountryOfOriginID = dt.GetDataCellValue(0, "PastBusinessCountryOfOriginID").ToInt32();
                    PastBusinessBusinessStatusID = dt.GetDataCellValue(0, "PastBusinessBusinessStatusID").ToInt32();
                    PastBusinessLegalName = dt.GetDataCellValue(0, "PastBusinessLegalName");
                    PastBusinessSAIDNumber = dt.GetDataCellValue(0, "PastBusinessSAIDNumber");
                    PastBusinessForeignIDNumber = dt.GetDataCellValue(0, "PastBusinessForeignIDNumber");
                    PastBusinessForeignPassportNumber = dt.GetDataCellValue(0, "PastBusinessForeignPassportNumber");
                    PastBusinessWorkPermitNumber = dt.GetDataCellValue(0, "PastBusinessWorkPermitNumber");
                    PastBusinessSACompanyNumber = dt.GetDataCellValue(0, "PastBusinessSACompanyNumber");
                    PastBusinessForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessForeignCompanyRegistrationNumber");
                    PastBusinessSATrustRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessSATrustRegistrationNumber");
                    PastBusinessForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "PastBusinessForeignTrustRegistrationNumber");
                    IsNPBTMoreThan25PercAnnualTurnover = dt.GetDataCellValue(0, "IsNPBTMoreThan25PercAnnualTurnover").ToBoolean();
                    Is25PercSalesFromLocalSupplier = dt.GetDataCellValue(0, "Is25PercSalesFromLocalSupplier").ToBoolean();
                    Is50PercJobsCreatedBlack = dt.GetDataCellValue(0, "Is50PercJobsCreatedBlack").ToBoolean();
                    Is25PercRawMaterialTransformation = dt.GetDataCellValue(0, "Is25PercRawMaterialTransformation").ToBoolean();
                    Is12DaysAnumAssistingBenificiaries = dt.GetDataCellValue(0, "Is12DaysAnumAssistingBenificiaries").ToBoolean();
                    Is85PercLabourCostSAEmp = dt.GetDataCellValue(0, "Is85PercLabourCostSAEmp").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEESBDDetails.GetMasterBBBEESBDDetailsDetailsByMasterSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterBBBEESBDDetails for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterBBBEESBDDetails> GetListSearch(string searchValue)
        {
            List<MasterBBBEESBDDetails> list = new List<MasterBBBEESBDDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEESBDDetailsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterBBBEESBDDetails
                            {
                                MasterBBBEESBDDetailsID = d.Field<int>("MasterBBBEESBDDetailsID"),
                                MasterBBBEEDetailsID = d.Field<int>("MasterBBBEEDetailsID"),
                                IsStartupEnterprise = d.Field<bool>("IsStartupEnterprise"),
                                AnnualTurnover = d.Field<Decimal>("AnnualTurnover"),
                                FinancialYearStartDate = d.Field<DateTime>("FinancialYearStartDate"),
                                FinancialYearEndDate = d.Field<DateTime>("FinancialYearEndDate"),
                                GrossAssetValue = d.Field<Decimal>("GrossAssetValue"),
                                IsPastContractOrganStateTerminated = d.Field<bool>("IsPastContractOrganStateTerminated"),
                                PastContractOrganStateTerminatedDescription = d.Field<string>("PastContractOrganStateTerminatedDescription"),
                                IsPastBusinessExistDifferentName = d.Field<bool>("IsPastBusinessExistDifferentName"),
                                PastBusinessSupplierClassificationID = d.Field<int>("PastBusinessSupplierClassificationID"),
                                PastBusinessSupplierSubClassificationID = d.Field<int>("PastBusinessSupplierSubClassificationID"),
                                PastBusinessGovernmentTypeID = d.Field<int>("PastBusinessGovernmentTypeID"),
                                PastBusinessIDTypeID = d.Field<int>("PastBusinessIDTypeID"),
                                PastBusinessCountryOfOriginID = d.Field<int>("PastBusinessCountryOfOriginID"),
                                PastBusinessBusinessStatusID = d.Field<int>("PastBusinessBusinessStatusID"),
                                PastBusinessLegalName = d.Field<string>("PastBusinessLegalName"),
                                PastBusinessSAIDNumber = d.Field<string>("PastBusinessSAIDNumber"),
                                PastBusinessForeignIDNumber = d.Field<string>("PastBusinessForeignIDNumber"),
                                PastBusinessForeignPassportNumber = d.Field<string>("PastBusinessForeignPassportNumber"),
                                PastBusinessWorkPermitNumber = d.Field<string>("PastBusinessWorkPermitNumber"),
                                PastBusinessSACompanyNumber = d.Field<string>("PastBusinessSACompanyNumber"),
                                PastBusinessForeignCompanyRegistrationNumber = d.Field<string>("PastBusinessForeignCompanyRegistrationNumber"),
                                PastBusinessSATrustRegistrationNumber = d.Field<string>("PastBusinessSATrustRegistrationNumber"),
                                PastBusinessForeignTrustRegistrationNumber = d.Field<string>("PastBusinessForeignTrustRegistrationNumber"),
                                IsNPBTMoreThan25PercAnnualTurnover = d.Field<bool>("IsNPBTMoreThan25PercAnnualTurnover"),
                                Is25PercSalesFromLocalSupplier = d.Field<bool>("Is25PercSalesFromLocalSupplier"),
                                Is50PercJobsCreatedBlack = d.Field<bool>("Is50PercJobsCreatedBlack"),
                                Is25PercRawMaterialTransformation = d.Field<bool>("Is25PercRawMaterialTransformation"),
                                Is12DaysAnumAssistingBenificiaries = d.Field<bool>("Is12DaysAnumAssistingBenificiaries"),
                                Is85PercLabourCostSAEmp = d.Field<bool>("Is85PercLabourCostSAEmp"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                
                            }).ToList<MasterBBBEESBDDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEESBDDetails.SelectMasterBBBEESBDDetailsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterBBBEESBDDetails
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBBBEESBDDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEESBDDetailsID", SqlDbType.Int, MasterBBBEESBDDetailsID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
                    SQL.SQLParameter("IsStartupEnterprise", SqlDbType.Bit, IsStartupEnterprise),
                    SQL.SQLParameter("AnnualTurnover", SqlDbType.Money, AnnualTurnover),
                    SQL.SQLParameter("FinancialYearStartDate", SqlDbType.DateTime, FinancialYearStartDate),
                    SQL.SQLParameter("FinancialYearEndDate", SqlDbType.DateTime, FinancialYearEndDate),
                    SQL.SQLParameter("GrossAssetValue", SqlDbType.Money, GrossAssetValue),
                    SQL.SQLParameter("IsScoredAsQSE", SqlDbType.Bit, IsScoredAsQSE),
                    SQL.SQLParameter("IsScoredAsGeneric", SqlDbType.Bit, IsScoredAsGeneric),
                    SQL.SQLParameter("IsPastContractOrganStateTerminated", SqlDbType.Bit, IsPastContractOrganStateTerminated),
                    SQL.SQLParameter("PastContractOrganStateTerminatedDescription", SqlDbType.VarChar, PastContractOrganStateTerminatedDescription),
                    SQL.SQLParameter("IsPastBusinessExistDifferentName", SqlDbType.Bit, IsPastBusinessExistDifferentName),
                    SQL.SQLParameter("PastBusinessSupplierClassificationID", SqlDbType.Int, PastBusinessSupplierClassificationID),
                    SQL.SQLParameter("PastBusinessSupplierSubClassificationID", SqlDbType.Int, PastBusinessSupplierSubClassificationID),
                    SQL.SQLParameter("PastBusinessGovernmentTypeID", SqlDbType.Int, PastBusinessGovernmentTypeID),
                    SQL.SQLParameter("PastBusinessIDTypeID", SqlDbType.Int, PastBusinessIDTypeID),
                    SQL.SQLParameter("PastBusinessCountryOfOriginID", SqlDbType.Int, PastBusinessCountryOfOriginID),
                    SQL.SQLParameter("PastBusinessBusinessStatusID", SqlDbType.Int, PastBusinessBusinessStatusID),
                    SQL.SQLParameter("PastBusinessLegalName", SqlDbType.VarChar, PastBusinessLegalName),
                    SQL.SQLParameter("PastBusinessSAIDNumber", SqlDbType.VarChar, PastBusinessSAIDNumber),
                    SQL.SQLParameter("PastBusinessForeignIDNumber", SqlDbType.VarChar, PastBusinessForeignIDNumber),
                    SQL.SQLParameter("PastBusinessForeignPassportNumber", SqlDbType.VarChar, PastBusinessForeignPassportNumber),
                    SQL.SQLParameter("PastBusinessWorkPermitNumber", SqlDbType.VarChar, PastBusinessWorkPermitNumber),
                    SQL.SQLParameter("PastBusinessSACompanyNumber", SqlDbType.VarChar, PastBusinessSACompanyNumber),
                    SQL.SQLParameter("PastBusinessForeignCompanyRegistrationNumber", SqlDbType.VarChar, PastBusinessForeignCompanyRegistrationNumber),
                    SQL.SQLParameter("PastBusinessSATrustRegistrationNumber", SqlDbType.VarChar, PastBusinessSATrustRegistrationNumber),
                    SQL.SQLParameter("PastBusinessForeignTrustRegistrationNumber", SqlDbType.VarChar, PastBusinessForeignTrustRegistrationNumber),
                    SQL.SQLParameter("IsNPBTMoreThan25PercAnnualTurnover", SqlDbType.Bit, IsNPBTMoreThan25PercAnnualTurnover),
                    SQL.SQLParameter("Is25PercSalesFromLocalSupplier", SqlDbType.Bit, Is25PercSalesFromLocalSupplier),
                    SQL.SQLParameter("Is50PercJobsCreatedBlack", SqlDbType.Bit, Is50PercJobsCreatedBlack),
                    SQL.SQLParameter("Is25PercRawMaterialTransformation", SqlDbType.Bit, Is25PercRawMaterialTransformation),
                    SQL.SQLParameter("Is12DaysAnumAssistingBenificiaries", SqlDbType.Bit, Is12DaysAnumAssistingBenificiaries),
                    SQL.SQLParameter("Is85PercLabourCostSAEmp", SqlDbType.Bit, Is85PercLabourCostSAEmp),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterBBBEESBDDetailsIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["MasterBBBEESBDDetailsIDOut"].Value != DBNull.Value)
                        {
                            MasterBBBEESBDDetailsID = (int)sqlManager.CurrentCommand.Parameters["MasterBBBEESBDDetailsIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEESBDDetails.InsertUpdateMasterBBBEESBDDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterBBBEESBDDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterBBBEESBDDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEESBDDetailsID", SqlDbType.Int, MasterBBBEESBDDetailsID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEESBDDetails.DeleteMasterBBBEESBDDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}