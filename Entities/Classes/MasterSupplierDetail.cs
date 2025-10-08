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
    public class MasterSupplierDetail : EntityBase
    {
        #region Properties
        public string SupplierNumber{ get; set; }
        public string SupplierInactiveReason { get; set; }
        public bool IsAssociated { get; set; }
        public bool IsActive { get; set; }
        public DateTime SupplierInactiveDate { get; set; }
        public int MasterSupplierDetailID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int SupplierClassificationID { get; set; }
        public int SupplierSubClassificationID { get; set; }
        public int GovernmentTypeID { get; set; }
        public int? IDTypeID { get; set; }
        public int CountryOfOriginID { get; set; }
        public int BusinessStatusID { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public bool CIPCSuppliedTradingName { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public string SACompanyNumber { get; set; }
        public string ForeignCompanyRegistrationNumber { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public string InternationalSecuritiesIdentificationNumber { get; set; }
        public string SATrustRegistrationNumber { get; set; }
        public string ForeignTrustRegistrationNumber { get; set; }
        public string AccountingOfficerInternalIdentificationNumber { get; set; }
        public int IndustryClasificationID { get; set; }
        public DateTime RegistrationDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public DateTime LastValidationDate { get; set; }
        public bool RecordExists { get; set; }
        public bool IsListedOnStockExchange { get; set; }
        public bool IsOwnedByNaturalSAPerson { get; set; }
        public string IdentificationNumber { get; set; }
        public int TotalAnnualTurnoverID { get;  set; }
        public string TotalAnnualTurnover { get;  set; }
        public DateTime FinancialYearStartDate { get;  set; }
        public string OoSIDNumber { get; set; }
        #endregion

        #region Select Methods

        public void GetDetails()
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                    SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    CountryOfOriginID = dt.GetDataCellValue(0, "CountryOfOriginID").ToInt32();
                    BusinessStatusID = dt.GetDataCellValue(0, "BusinessStatusID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    CIPCSuppliedTradingName = dt.GetDataCellValue(0, "CIPCSuppliedTradingName").ToBoolean();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    InternationalSecuritiesIdentificationNumber = dt.GetDataCellValue(0, "InternationalSecuritiesIdentificationNumber");
                    SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    AccountingOfficerInternalIdentificationNumber = dt.GetDataCellValue(0, "AccountingOfficerInternalIdentificationNumber");
                    NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    RegistrationDate = DateTime.Parse(dt.GetDataCellValue(0, "RegistrationDate"));

                    TotalAnnualTurnoverID = !string.IsNullOrEmpty(dt.GetDataCellValue(0, "TotalAnnualTurnoverID"))? dt.GetDataCellValue(0, "TotalAnnualTurnoverID").ToInt32():0;
                    TotalAnnualTurnover = dt.GetDataCellValue(0, "TotalAnnualTurnover");

                    FinancialYearStartDate = !string.IsNullOrEmpty(dt.GetDataCellValue(0, "FinancialYearStartDate"))? dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime() : DateTime.Parse("1900-01-01");


                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.SelectMasterSupplierDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Gets the details based on either the IDNumber or OoS number
        /// </summary>
        public List<MasterSupplierDetail> GetListPreLoadedAccounts()
        {
            List<MasterSupplierDetail> list = new List<MasterSupplierDetail>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailListPreLoadedAccounts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IdentificationNumber),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierDetail
                            {
                                MasterSupplierDetailID = d.Field<int>("MasterSupplierDetailID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetMasterSupplierDetailListPreLoadedAccounts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public SupplierDetailResponseSI GetDetailsSIbySupplierNumber(String MasterSupplierNumber)
        {
            RecordExists = false;
            SupplierDetailResponseSI responseSI = new SupplierDetailResponseSI();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetDetailsSIbySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    responseSI.UniqueRegistrationReferenceNumber = dt.GetDataCellValue(0, "UniqueRegistrationReferenceNumber").ToUpper();
                    responseSI.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    responseSI.SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    responseSI.SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    responseSI.IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    responseSI.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    responseSI.SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID");
                    responseSI.SupplierTypeCode = dt.GetDataCellValue(0, "SupplierTypeCode");
                    responseSI.SupplierTypeName = dt.GetDataCellValue(0, "SupplierTypeName");
                    responseSI.SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID");
                    responseSI.SupplierSubTypeCode = dt.GetDataCellValue(0, "SupplierSubTypeCode");
                    responseSI.SupplierSubTypeName = dt.GetDataCellValue(0, "SupplierSubTypeName");
                    responseSI.GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID");
                    responseSI.GovernmentTypeCode = dt.GetDataCellValue(0, "GovernmentTypeCode");
                    responseSI.GovernmentTypeName = dt.GetDataCellValue(0, "GovernmentTypeName");
                    responseSI.IDTypeID = dt.GetDataCellValue(0, "IDTypeID");
                    responseSI.IDTypeCode = dt.GetDataCellValue(0, "IDTypeCode");
                    responseSI.IDTypeName = dt.GetDataCellValue(0, "IDTypeName");
                    responseSI.CountryOfOriginCode = dt.GetDataCellValue(0, "CountryOfOriginCode");
                    responseSI.CountryOfOriginName = dt.GetDataCellValue(0, "CountryOfOriginName");
                    responseSI.BusinessStatusCode = dt.GetDataCellValue(0, "BusinessStatusCode");
                    responseSI.BusinessStatusName = dt.GetDataCellValue(0, "BusinessStatusName");
                    responseSI.IndustryClassificationCode = dt.GetDataCellValue(0, "IndustryClassificationCode");
                    responseSI.IndustryClassificationName = dt.GetDataCellValue(0, "IndustryClassificationName");
                    responseSI.LegalName = dt.GetDataCellValue(0, "LegalName");
                    responseSI.TradingName = dt.GetDataCellValue(0, "TradingName");
                    responseSI.SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    responseSI.ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    responseSI.ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    responseSI.InternationalSecurityIDNumber = dt.GetDataCellValue(0, "InternationalSecuritiesIdentificationNumber");
                    responseSI.WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    responseSI.SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    responseSI.ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    responseSI.SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    responseSI.ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    responseSI.RegistrationDate = DateTime.Parse(dt.GetDataCellValue(0, "RegistrationDate"));
                    responseSI.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    responseSI.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    responseSI.BusinessStatusLastVerificationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    responseSI.HaveBankAccount = dt.GetDataCellValue(0, "HaveBankAccount").ToBoolean();
                    responseSI.NonProfitOrganisation = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    responseSI.OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetDetailsSIbySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return responseSI;
        }


        public SupplierDetailResponseSIV2 GetDetailsSIbySupplierNumberV2(String MasterSupplierNumber)
        {
            RecordExists = false;
            SupplierDetailResponseSIV2 responseSI = new SupplierDetailResponseSIV2();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetDetailsSIbySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    responseSI.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    responseSI.UniqueRegistrationReferenceNumber = dt.GetDataCellValue(0, "UniqueRegistrationReferenceNumber").ToUpper();
                    responseSI.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    responseSI.SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    responseSI.SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    responseSI.SupplierStateCode = dt.GetDataCellValue(0, "SupplierStateCode");
                    responseSI.IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    responseSI.SupplierTypeCode = dt.GetDataCellValue(0, "SupplierTypeCode");
                    responseSI.SupplierSubTypeCode = dt.GetDataCellValue(0, "SupplierSubTypeCode");
                    responseSI.GovernmentTypeCode = dt.GetDataCellValue(0, "GovernmentTypeCode");
                    responseSI.CountryOfOriginCode = dt.GetDataCellValue(0, "CountryOfOriginCode");
                    responseSI.LegalName = dt.GetDataCellValue(0, "LegalName");
                    responseSI.TradingName = dt.GetDataCellValue(0, "TradingName");
                    responseSI.IDTypeCode = dt.GetDataCellValue(0, "IDTypeCode");
                    responseSI.SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    responseSI.ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    responseSI.ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    responseSI.WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    responseSI.SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    responseSI.RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    responseSI.ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    responseSI.SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    responseSI.ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    responseSI.NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    responseSI.OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    responseSI.DateOperationsStarted = dt.GetDataCellValue(0, "DateOperationStarted").ToDateTime();
                    responseSI.HaveBankAccount = dt.GetDataCellValue(0, "HaveBankAccount").ToBoolean();
                    responseSI.BusinessStatusCode = dt.GetDataCellValue(0, "BusinessStatusCode");
                    responseSI.BusinessStatusLastVerificationDate = dt.GetDataCellValue(0, "BusinessStatusLastVerificationDate").ToDateTime();
                    responseSI.IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    responseSI.IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    responseSI.TotalAnnualTurnoverCode = dt.GetDataCellValue(0, "TotalAnnualTurnoverCode");
                    responseSI.FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime();
                    responseSI.Field1 = dt.GetDataCellValue(0, "Field1");
                    responseSI.Field2 = dt.GetDataCellValue(0, "Field2");
                    responseSI.Field3 = dt.GetDataCellValue(0, "Field3");
                    responseSI.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    responseSI.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetDetailsSIbySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return responseSI;
        }

        /*
        public SubsetSIResponse GetBulkFileSubsetSI(String MasterSupplierNumber)
        {
            RecordExists = false;
            SubsetSIResponse responseSI = new SubsetSIResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetSI", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    responseSI.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    responseSI.UniqueRegistrationReferenceNumber = dt.GetDataCellValue(0, "UniqueRegistrationReferenceNumber").ToUpper();
                    responseSI.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    responseSI.SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    responseSI.SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    responseSI.SupplierStateCode = dt.GetDataCellValue(0, "SupplierStateCode");
                    responseSI.IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    responseSI.SupplierTypeCode = dt.GetDataCellValue(0, "SupplierTypeCode");
                    responseSI.SupplierSubTypeCode = dt.GetDataCellValue(0, "SupplierSubTypeCode");
                    responseSI.GovernmentTypeCode = dt.GetDataCellValue(0, "GovernmentTypeCode");
                    responseSI.CountryOfOriginCode = dt.GetDataCellValue(0, "CountryOfOriginCode");
                    responseSI.LegalName = dt.GetDataCellValue(0, "LegalName");
                    responseSI.TradingName = dt.GetDataCellValue(0, "TradingName");
                    responseSI.IDTypeCode = dt.GetDataCellValue(0, "IDTypeCode");
                    responseSI.SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    responseSI.ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    responseSI.ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    responseSI.WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    responseSI.SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    responseSI.RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    responseSI.ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    responseSI.SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    responseSI.ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    responseSI.NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    responseSI.OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    responseSI.DateOperationsStarted = dt.GetDataCellValue(0, "DateOperationStarted").ToDateTime();
                    responseSI.HaveBankAccount = dt.GetDataCellValue(0, "HaveBankAccount").ToBoolean();
                    responseSI.BusinessStatusCode = dt.GetDataCellValue(0, "BusinessStatusCode");
                    responseSI.BusinessStatusLastVerificationDate = dt.GetDataCellValue(0, "BusinessStatusLastVerificationDate").ToDateTime();
                    responseSI.IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    responseSI.IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    responseSI.TotalAnnualTurnoverCode = dt.GetDataCellValue(0, "TotalAnnualTurnoverCode");
                    responseSI.FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime();
                    responseSI.Field1 = dt.GetDataCellValue(0, "Field1");
                    responseSI.Field2 = dt.GetDataCellValue(0, "Field2");
                    responseSI.Field3 = dt.GetDataCellValue(0, "Field3");
                    responseSI.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    responseSI.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetBulkFileSubsetSI");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return responseSI;
        }
        */
        /// <summary>
        /// Selects the details for the specifiedMasterSupplierDetail
        /// </summary>
        /// <returns></returns>
        public void SelectMasterSupplierDetailDetails()
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierDetailID", SqlDbType.Int, MasterSupplierDetailID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                    SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    CountryOfOriginID = dt.GetDataCellValue(0, "CountryOfOriginID").ToInt32();
                    BusinessStatusID = dt.GetDataCellValue(0, "BusinessStatusID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    CIPCSuppliedTradingName = dt.GetDataCellValue(0, "CIPCSuppliedTradingName").ToBoolean();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    InternationalSecuritiesIdentificationNumber = dt.GetDataCellValue(0, "InternationalSecuritiesIdentificationNumber");
                    SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    AccountingOfficerInternalIdentificationNumber = dt.GetDataCellValue(0, "AccountingOfficerInternalIdentificationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.SelectMasterSupplierDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetMasterSupplierLegalName()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierLegalName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                    SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.SelectMasterSupplierDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetClassificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSuppliersClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                    SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterSupplierDetail
        /// </summary>
        public void AddUpdateMasterSupplierDetail()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterSupplierDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierDetailID", SqlDbType.Int, MasterSupplierDetailID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("CountryOfOriginID", SqlDbType.Int, CountryOfOriginID),
                    SQL.SQLParameter("BusinessStatusID", SqlDbType.Int, BusinessStatusID),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("CIPCSuppliedTradingName", SqlDbType.Bit, CIPCSuppliedTradingName),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, SACompanyNumber),
                    SQL.SQLParameter("ForeignCompanyRegistrationNumber", SqlDbType.VarChar, ForeignCompanyRegistrationNumber),
                    SQL.SQLParameter("InternationalSecuritiesIdentificationNumber", SqlDbType.VarChar, InternationalSecuritiesIdentificationNumber),
                    SQL.SQLParameter("IndustryClassificationID", SqlDbType.Int, IndustryClasificationID),
                    SQL.SQLParameter("SATrustRegistrationNumber", SqlDbType.VarChar, SATrustRegistrationNumber),
                    SQL.SQLParameter("ForeignTrustRegistrationNumber", SqlDbType.VarChar, ForeignTrustRegistrationNumber),
                    SQL.SQLParameter("AccountingOfficerInternalIdentificationNumber", SqlDbType.VarChar, AccountingOfficerInternalIdentificationNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisationNumber),
                    SQL.SQLParameter("RegistrationDate", SqlDbType.VarChar, RegistrationDate),

                    SQL.SQLParameter("TotalAnnualTurnoverID", SqlDbType.Int, TotalAnnualTurnoverID),
                    SQL.SQLParameter("FinancialYearStartDate", SqlDbType.DateTime, FinancialYearStartDate),

                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("IsListedOnStockExchange", SqlDbType.Bit, IsListedOnStockExchange),
                    SQL.SQLParameter("IsOwnedByNaturalSAPerson", SqlDbType.Bit, IsOwnedByNaturalSAPerson),
                    SQL.SQLParameter("MasterSupplierDetailIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterSupplierDetailIDOut"].Value != DBNull.Value)
                    {
                        MasterSupplierDetailID = (int)sqlManager.CurrentCommand.Parameters["MasterSupplierDetailIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.InsertUpdateMasterSupplierDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterSupplierDetail
        /// </summary>
        public void DeleteMasterSupplierDetail()
        {
            throw new NotImplementedException();
        }

        #endregion

    }
}
