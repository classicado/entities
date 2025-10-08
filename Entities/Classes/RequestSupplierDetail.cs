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
    public class RequestSupplierDetail : EntityBase
    {
        #region Properties

        public int RequestSupplierDetailID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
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
        public string InternationalSecuritiesIdentificationNumber { get; set; }
        public string SATrustRegistrationNumber { get; set; }
        public string ForeignTrustRegistrationNumber { get; set; }
        public string AccountingOfficerInternalIdentificationNumber { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public DateTime RegistrationDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int MasterSupplierDetailID { get; set; }
        public string SupplierSubClassificationCode { get; set; }
        public int IndustryClassificationId { get; set; }
        public bool RecordExists { get; set; }
        public DateTime? LastValidationDate { get; set; }
        public bool IsListedOnStockExchange { get; set; }
        public bool IsOwnedByNaturalSAPerson { get; set; }
        public string IdentificationNumber { get; set; }
        public int TotalAnnualTurnoverID { get; set; }
        public string TotalAnnualTurnover { get; set; }
        public DateTime FinancialYearStartDate { get; set; }
        public string OoSIDNumber { get; set; }
        public DateTime SubmitDate { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestSupplierDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, RequestSupplierDetailID)
				});

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestSupplierDetailID = dt.GetDataCellValue(0, "RequestSupplierDetailID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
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
                    NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    AccountingOfficerInternalIdentificationNumber = dt.GetDataCellValue(0, "AccountingOfficerInternalIdentificationNumber");
                    SupplierSubClassificationCode = dt.GetDataCellValue(0, "SupplierSubClassificationCode");
                    TotalAnnualTurnoverID = dt.GetDataCellValue(0, "TotalAnnualTurnoverID")!=""?dt.GetDataCellValue(0, "TotalAnnualTurnoverID").ToInt32():0;
                    FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate")!=""? dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime():DateTime.MinValue;
                 
                    if (dt.GetDataCellValue(0, "RegistrationDate") == "")
                    {
                        RegistrationDate = DateTime.Parse("1900-01-01");
                    }
                    else
                    {
                        RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    }

                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.GetRequestSupplierDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specified RequestSupplierDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetailsBySupplierID()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierDetailDetailsBySupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID )
				});

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestSupplierDetailID = dt.GetDataCellValue(0, "RequestSupplierDetailID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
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
                    SupplierSubClassificationCode = dt.GetDataCellValue(0, "SupplierSubClassificationCode");
                    IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();

                    if (dt.GetDataCellValue(0, "RegistrationDate") == "")
                    {
                        RegistrationDate = DateTime.Parse("1900-01-01");
                    }
                    else
                    {
                        RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    }

                    TotalAnnualTurnoverID = !string.IsNullOrEmpty(dt.GetDataCellValue(0, "TotalAnnualTurnoverID"))? dt.GetDataCellValue(0, "TotalAnnualTurnoverID").ToInt32():0;
                    TotalAnnualTurnover  = dt.GetDataCellValue(0, "TotalAnnualTurnover");
                    FinancialYearStartDate = !string.IsNullOrEmpty(dt.GetDataCellValue(0, "FinancialYearStartDate"))? dt.GetDataCellValue(0, "FinancialYearStartDate").ToDateTime() : DateTime.Parse("1900-01-01");

                    IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();

                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.GetRequestSupplierDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetLegalNameBySupplierID()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierLegalName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID )
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestSupplierDetailID = dt.GetDataCellValue(0, "RequestSupplierDetailID").ToInt32();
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
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.GetRequestSupplierDetailDetails");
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
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSuppliersClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    if (dt.Rows.Count > 0)
                    {
                        RequestSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                        SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                        SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                        GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                        IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                        IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                        IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();
                        IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    }
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.GetClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        //    /// <summary>
        //    /// Selects a list of all RequestSupplierDetail for the search criteria
        //    /// </summary>
        //    /// <returns></returns>
        //    public List<RequestSupplierDetail> GetListSearch(string searchValue)
        //    {
        //        List<RequestSupplierDetail> list = new List<RequestSupplierDetail>();

        //        try
        //        {
        //            DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierDetailListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
        //	SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
        //});

        //            if (dt.Rows.Count > 0)
        //            {
        //                list = (from d in dt.AsEnumerable()
        //                        select new RequestSupplierDetail
        //                        {
        //                            RequestSupplierDetailID = d.Field<int>("RequestSupplierDetailID"),
        //                            RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
        //                            SupplierClassificationID = d.Field<int>("SupplierClassificationID"),
        //                            SupplierSubClassificationID = d.Field<int>("SupplierSubClassificationID"),
        //                            GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
        //                            IDTypeID = d.Field<int>("IDTypeID"),
        //                            CountryOfOriginID = d.Field<int>("CountryOfOriginID"),
        //                            BusinessStatusID = d.Field<int>("BusinessStatusID"),
        //                            LegalName = d.Field<string>("LegalName"),
        //                            TradingName = d.Field<string>("TradingName"),
        //                            SAIDNumber = d.Field<string>("SAIDNumber"),
        //                            ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
        //                            ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
        //                            WorkPermitNumber = d.Field<string>("WorkPermitNumber"),
        //                            SACompanyNumber = d.Field<string>("SACompanyNumber"),
        //                            ForeignCompanyRegistrationNumber = d.Field<string>("ForeignCompanyRegistrationNumber"),
        //                            InternationalSecuritiesIdentificationNumber = d.Field<string>("InternationalSecuritiesIdentificationNumber"),
        //                            SATrustRegistrationNumber = d.Field<string>("SATrustRegistrationNumber"),
        //                            ForeignTrustRegistrationNumber = d.Field<string>("ForeignTrustRegistrationNumber"),
        //                            AccountingOfficerInternalIdentificationNumber = d.Field<string>("AccountingOfficerInternalIdentificationNumber"),
        //                            RegistrationDate = d.Field<DateTime>("RegistrationDate"),
        //                            CreatedUserID = d.Field<int>("CreatedUserID"),
        //                            CreatedDate = d.Field<DateTime>("CreatedDate"),
        //                            EditUserID = d.Field<int>("EditUserID"),
        //                            EditDate = d.Field<DateTime>("EditDate"),
        //                            MasterSupplierDetailID = d.Field<int>("MasterSupplierDetailID"),
        //                            IndustryClassificationId = d.Field<int>("IndustryClassificationID"),

        //                        }).ToList<RequestSupplierDetail>();
        //            }
        //        }
        //        catch (Exception ex)
        //        {
        //            LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.GetRequestSupplierDetailListSearch");
        //        }
        //        finally
        //        {
        //            sqlManager.CloseConnectionNoTransaction();
        //        }

        //        return list;
        //    }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestSupplierDetail
        /// </summary>
        public void AddUpdate()
        {
                        
            try
            { 
                List<SqlParameter> ListParam = new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, RequestSupplierDetailID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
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
                    SQL.SQLParameter("SATrustRegistrationNumber", SqlDbType.VarChar, SATrustRegistrationNumber),
                    SQL.SQLParameter("ForeignTrustRegistrationNumber", SqlDbType.VarChar, ForeignTrustRegistrationNumber),
                    SQL.SQLParameter("AccountingOfficerInternalIdentificationNumber", SqlDbType.VarChar, AccountingOfficerInternalIdentificationNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisationNumber),
                    SQL.SQLParameter("RegistrationDate", SqlDbType.VarChar, RegistrationDate.ToString()),

                    SQL.SQLParameter("TotalAnnualTurnoverID", SqlDbType.Int, TotalAnnualTurnoverID),
                    SQL.SQLParameter("FinancialYearStartDate", SqlDbType.DateTime, FinancialYearStartDate),

                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterSupplierDetailID", SqlDbType.Int, MasterSupplierDetailID),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("IsListedOnStockExchange", SqlDbType.Bit, IsListedOnStockExchange),
                    SQL.SQLParameter("IsOwnedByNaturalSAPerson", SqlDbType.Bit, IsOwnedByNaturalSAPerson),
                    SQL.SQLParameter("RequestSupplierDetailIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                };

                sqlManager.ExcecuteNonQuery("AddUpdateRequestSupplierDetail", CommandType.StoredProcedure, ListParam);

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestSupplierDetailIDOut"].Value != DBNull.Value)
                    {
                        RequestSupplierDetailID = (int)sqlManager.CurrentCommand.Parameters["RequestSupplierDetailIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierDetail.AddUpdateRequestSupplierDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestSupplierDetail
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}