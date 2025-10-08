using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDPreLoadedBankAccounts: EntityBase
    {
        #region Properties

        public int PreLoadedBankAccountID { get; set; }
        public string IDNumber { get; set; }
        public string OoSNumber { get; set; }
        public string OoSType { get; set; }
        public bool IsVerified { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastNameCompanyName { get; set; }
        public string BankCode { get; set; }
        public string BranchName { get; set; }
        public string BranchNumber { get; set; }
        public string AccountType { get; set; }
        public string AccountNumber { get; set; }
        public string AccountStatus { get; set; }
        public string ReasonCode { get; set; }
        public bool RecordExists { get; set; }
        public int BankVerificationStatusID { get; set; }
        public int BankVerificationStatusID2 { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierState
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                RecordExists = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreLoadedBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("PreLoadedBankAccountID", SqlDbType.Int, PreLoadedBankAccountID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    PreLoadedBankAccountID = dt.GetDataCellValue(0, "PreLoadedBankAccountID").ToInt32();
                    IDNumber = dt.GetDataCellValue(0, "IDNumber");
                    OoSNumber = dt.GetDataCellValue(0, "OoSNumber");
                    OoSType = dt.GetDataCellValue(0, "OoSType");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    Title = dt.GetDataCellValue(0, "Title");
                    Initials = dt.GetDataCellValue(0, "Initials");
                    FirstName = dt.GetDataCellValue(0, "FirstName");
                    LastNameCompanyName = dt.GetDataCellValue(0, "LastNameCompanyName");
                    BankCode = dt.GetDataCellValue(0, "BankCode");
                    BranchName = dt.GetDataCellValue(0, "BranchName");
                    BranchNumber = dt.GetDataCellValue(0, "BranchNumber");
                    AccountType = dt.GetDataCellValue(0, "AccountType");
                    AccountNumber = dt.GetDataCellValue(0, "AccountNumber");
                    AccountStatus = dt.GetDataCellValue(0, "AccountStatus");
                    ReasonCode = dt.GetDataCellValue(0, "ReasonCode");
                    BankVerificationStatusID = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                    BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.GetMDPreLoadedBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDSupplierState
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByIDAcc()
        {
            try
            {
                RecordExists = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreLoadedBankAccountDetailsByIDNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("OoSNumber", SqlDbType.VarChar, OoSNumber),
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    PreLoadedBankAccountID = dt.GetDataCellValue(0, "PreLoadedBankAccountID").ToInt32();
                    IDNumber = dt.GetDataCellValue(0, "IDNumber");
                    OoSNumber = dt.GetDataCellValue(0, "OoSNumber");
                    OoSType = dt.GetDataCellValue(0, "OoSType");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    Title = dt.GetDataCellValue(0, "Title");
                    Initials = dt.GetDataCellValue(0, "Initials");
                    FirstName = dt.GetDataCellValue(0, "FirstName");
                    LastNameCompanyName = dt.GetDataCellValue(0, "LastNameCompanyName");
                    BankCode = dt.GetDataCellValue(0, "BankCode");
                    BranchName = dt.GetDataCellValue(0, "BranchName");
                    BranchNumber = dt.GetDataCellValue(0, "BranchNumber");
                    AccountType = dt.GetDataCellValue(0, "AccountType");
                    AccountNumber = dt.GetDataCellValue(0, "AccountNumber");
                    AccountStatus = dt.GetDataCellValue(0, "AccountStatus");
                    ReasonCode = dt.GetDataCellValue(0, "ReasonCode");
                    BankVerificationStatusID = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                    BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.GetMDPreLoadedBankAccountDetailsByIDNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public bool CheckBankAccountIsOoSPreLoadedAccount()
        {
            bool returnValue = false;

            try
            {
                RecordExists = false;

                sqlManager.ExcecuteNonQuery("CheckBankAccountIsOoSPreLoadedAccount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber),
                    SQL.SQLParameter("IsOoSAcc", SqlDbType.Bit, 1, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["IsOoSAcc"].Value != DBNull.Value)
                    {
                        returnValue = (bool)sqlManager.CurrentCommand.Parameters["IsOoSAcc"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.CheckBankAccountIsOoSPreLoadedAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        public List<MDPreLoadedBankAccounts> GetChangedTodayList()
        {
            List<MDPreLoadedBankAccounts> list = new List<MDPreLoadedBankAccounts>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreLoadedBankAccountChangedTodayList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CurrentDate", SqlDbType.DateTime, DateTime.Now)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MDPreLoadedBankAccounts
                            {
                                PreLoadedBankAccountID = d.Field<int>("PreLoadedBankAccountID"),
                                IDNumber = d.Field<string>("IDNumber"),
                                OoSNumber = d.Field<string>("OoSNumber"),
                                OoSType = d.Field<string>("OoSType"),
                                IsVerified = d.Field<bool>("IsVerified"),
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastNameCompanyName = d.Field<string>("LastNameCompanyName"),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountType = d.Field<string>("AccountType"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                AccountStatus = d.Field<string>("AccountStatus"),
                                ReasonCode = d.Field<string>("ReasonCode"),
                                BankVerificationStatusID = d.Field<int>("BankVerificationStatusID"),
                                BankVerificationStatusID2 = d.Field<int>("BankVerificationStatusID2"),
                            }).ToList<MDPreLoadedBankAccounts>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.GetChangedTodayList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDPreLoadedBankAccounts> GetVerifiedList()
        {
            List<MDPreLoadedBankAccounts> list = new List<MDPreLoadedBankAccounts>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreLoadedBankAccountVerifiedList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("OoSNumber", SqlDbType.VarChar, OoSNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MDPreLoadedBankAccounts
                            {
                                PreLoadedBankAccountID = d.Field<int>("PreLoadedBankAccountID"),
                                IDNumber = d.Field<string>("IDNumber"),
                                OoSNumber = d.Field<string>("OoSNumber"),
                                OoSType = d.Field<string>("OoSType"),
                                IsVerified = d.Field<bool>("IsVerified"),
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastNameCompanyName = d.Field<string>("LastNameCompanyName"),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountType = d.Field<string>("AccountType"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                AccountStatus = d.Field<string>("AccountStatus"),
                                ReasonCode = d.Field<string>("ReasonCode"),
                                BankVerificationStatusID = d.Field<int>("BankVerificationStatusID"),
                                BankVerificationStatusID2 = d.Field<int>("BankVerificationStatusID2"),
                            }).ToList<MDPreLoadedBankAccounts>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.GetChangedTodayList");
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
        /// Inserts or updates the specified MDSupplierState
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDPreLoadedBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("PreLoadedBankAccountID", SqlDbType.Int, PreLoadedBankAccountID),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("OoSNumber", SqlDbType.VarChar, OoSNumber),
                    SQL.SQLParameter("OoSType", SqlDbType.VarChar, OoSType),
                    SQL.SQLParameter("IsVerified", SqlDbType.Bit, IsVerified),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("Initials", SqlDbType.VarChar, Initials),
                    SQL.SQLParameter("FirstName", SqlDbType.VarChar, FirstName),
                    SQL.SQLParameter("LastNameCompanyName", SqlDbType.VarChar, LastNameCompanyName),
                    SQL.SQLParameter("BankCode", SqlDbType.VarChar, BankCode),
                    SQL.SQLParameter("BranchName", SqlDbType.VarChar, BranchName),
                    SQL.SQLParameter("BranchNumber", SqlDbType.VarChar, BranchNumber),
                    SQL.SQLParameter("AccountType", SqlDbType.VarChar, AccountType),
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber),
                    SQL.SQLParameter("AccountStatus", SqlDbType.VarChar, AccountStatus),
                    SQL.SQLParameter("ReasonCode", SqlDbType.VarChar, ReasonCode),
                    SQL.SQLParameter("PreLoadedBankAccountIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusID),
                    SQL.SQLParameter("BankVerificationStatusID2", SqlDbType.Int, BankVerificationStatusID2),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["PreLoadedBankAccountIDOut"].Value != DBNull.Value)
                    {
                        PreLoadedBankAccountID = (int)sqlManager.CurrentCommand.Parameters["PreLoadedBankAccountIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreLoadedBankAccounts.AddUpdateMDPreLoadedBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
