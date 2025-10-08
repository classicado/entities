using CentralSupplierDatabase.Framework;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class RequestBankAccount : EntityBase
    {
        #region Properties
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestBankAccountID { get; set; }
        public int MasterBankAccountID { get; set; }
        public int BankAccountTypeID { get; set; }
        public string BankName { get; set; }
        public string BranchNumber { get; set; }
        public string BranchName { get; set; }
        public string AccountNumber { get; set; }
        public string AccountHolder { get; set; }
        public bool IsPreferredAccount { get; set; }
        public DateTime ActiveStartDate { get; set; }
        public DateTime ActiveEndDate { get; set; }
        public bool IsActive { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public string BankAccountTypeName { get; set; }
        public string BankAccountTypeCode { get; set; }
        public string RequestStatus { get; set; }
        public int RequestID { get; set; }
        public int RequestDetailID { get; set; }
        public int SubsetStateId { get; set; }
        public bool RequestRemoved { get; set; }
        public int BankID { get; set; }
        public bool IsForeignBankAccount { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public int? CountryID { get; set; }
        public string Country { get; set; }
        public string PostalCode { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public bool? IsIdentifierLinkedAtBank { get; set; }
        public bool AccountExists { get; set; }
        public bool AccountExistsGlobal { get; set; }
        public bool AccountExistsMultiSupplier { get; set; }
        public bool IsSharedFundingAccount { get; set; }
        public bool IsSIImport { get; set; }
        public int BankVerificationStatusID { get; set; }
        public int BankVerificationStatusID2 { get; set; } //Used for round robin tracking
        public bool IsPersonalAccount { get; set; }
        public bool AllowRemove { get; set; }
        public int BankAccountStateID { get; set; }
        public DateTime SubmitDate { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetRequestBankAccountDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
                });

                if (dt.Rows.Count <= 0) return;
                RequestBankAccountID = dt.GetDataCellValue(0, "RequestBankAccountID").ToInt32();
                BankAccountTypeID = dt.GetDataCellValue(0, "BankAccountTypeID").ToInt32();
                BankName = dt.GetDataCellValue(0, "BankName");
                BranchNumber = dt.GetDataCellValue(0, "BranchNumber");
                BranchName = dt.GetDataCellValue(0, "BranchName");
                AccountNumber = dt.GetDataCellValue(0, "AccountNumber");
                AccountHolder = dt.GetDataCellValue(0, "AccountHolder");
                IsPreferredAccount = dt.GetDataCellValue(0, "IsPreferredAccount").ToBoolean();
                ActiveStartDate = dt.GetDataCellValue(0, "ActiveStartDate").ToDateTime();
                ActiveEndDate = dt.GetDataCellValue(0, "ActiveEndDate").ToDateTime();
                IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                MasterBankAccountID = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                BankAccountTypeName = dt.GetDataCellValue(0, "BankAccountTypeName");
                BankAccountTypeCode = dt.GetDataCellValue(0, "BankAccountTypeCode");
                RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                BankID = dt.GetDataCellValue(0, "BankID").ToInt32();
                IsForeignBankAccount = dt.GetDataCellValue(0, "IsForeignBankAccount").ToBoolean();
                AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                Country = dt.GetDataCellValue(0, "Country");
                PostalCode = dt.GetDataCellValue(0, "PostalCode");
                Title = dt.GetDataCellValue(0, "Title");
                Initials = dt.GetDataCellValue(0, "Initials");
                FirstName = dt.GetDataCellValue(0, "FirstName");
                LastName = dt.GetDataCellValue(0, "LastName");
                IsIdentifierLinkedAtBank = dt.GetDataCellValue(0, "IsIdentifierLinkedAtBank").ToBoolean();
                IsSharedFundingAccount = dt.GetDataCellValue(0, "IsSharedFundingAccount").ToBoolean();
                IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                BankVerificationStatusID = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                IsPersonalAccount = dt.GetDataCellValue(0, "IsPersonalAccount").ToBoolean();
                BankAccountStateID = dt.GetDataCellValue(0, "BankAccountStateID").ToInt32();
                SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBankAccount.GetRequestBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedRequestBankAccount to see if it al ready Exists
        /// </summary>
        public void GetRequestBankAccountDetailsExists()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBankAccountExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.VarChar, MasterBankAccountID),
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.VarChar, RequestBankAccountID),
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber),
                    SQL.SQLParameter("AccountExists", SqlDbType.Bit,1,ParameterDirection.Output),
                    SQL.SQLParameter("AccountExistsGlobal", SqlDbType.Bit,1,ParameterDirection.Output),
                    SQL.SQLParameter("AccountExistsMultiSupplier", SqlDbType.Bit,1,ParameterDirection.Output),
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankID),
                });

                //Set output values
                if (sqlManager.CurrentCommand == null) return;
                if (sqlManager.CurrentCommand.Parameters["AccountExists"].Value != DBNull.Value)
                {
                    AccountExists = (bool)sqlManager.CurrentCommand.Parameters["AccountExists"].Value;
                }
                else
                {
                    AccountExists = true;
                }
                if (sqlManager.CurrentCommand.Parameters["AccountExistsGlobal"].Value != DBNull.Value)
                {
                    AccountExistsGlobal = (bool)sqlManager.CurrentCommand.Parameters["AccountExistsGlobal"].Value;
                }
                else
                {
                    AccountExistsGlobal = true;
                }
                if (sqlManager.CurrentCommand.Parameters["AccountExistsMultiSupplier"].Value != DBNull.Value)
                {
                    AccountExistsMultiSupplier = (bool)sqlManager.CurrentCommand.Parameters["AccountExistsMultiSupplier"].Value;
                }
                else
                {
                    AccountExistsMultiSupplier = true;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBankAccount.GetRequestBankAccountDetailsExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RequestBankAccount> GetBankAccountRequestDetailRecords()
        {
            var list = new List<RequestBankAccount>();
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetRequestDetailBankAccountRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestBankAccount
                            {
                                RequestID = RequestID,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestBankAccountID = d.Field<int>("RequestBankAccountID"),
                                SubsetStateId = d.Field<int>("SubsetStateID"),
                                AllowRemove = d.Field<bool>("AllowRemove"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBankAccount.GetBankAccountRequestDetailRecords");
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
        /// Inserts or updates the specified RequestBankAccount
        /// </summary>
        public void AddUpdateRequestBankAccount()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("BankAccountTypeID", SqlDbType.Int, BankAccountTypeID),
                    SQL.SQLParameter("BankName", SqlDbType.VarChar, BankName),
                    SQL.SQLParameter("BranchNumber", SqlDbType.VarChar, BranchNumber),
                    SQL.SQLParameter("BranchName", SqlDbType.VarChar, BranchName),
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber),
                    SQL.SQLParameter("AccountHolder", SqlDbType.VarChar, AccountHolder),
                    SQL.SQLParameter("IsPreferredAccount", SqlDbType.Bit, IsPreferredAccount),
                    SQL.SQLParameter("ActiveStartDate", SqlDbType.DateTime, ActiveStartDate),
                    SQL.SQLParameter("ActiveEndDate", SqlDbType.DateTime, ActiveEndDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID),
                    SQL.SQLParameter("RequestBankAccountIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankID),
                    SQL.SQLParameter("IsForeignBankAccount", SqlDbType.Bit, IsForeignBankAccount),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("Initials", SqlDbType.VarChar, Initials),
                    SQL.SQLParameter("FirstName", SqlDbType.VarChar, FirstName),
                    SQL.SQLParameter("LastName", SqlDbType.VarChar, LastName),
                    SQL.SQLParameter("IsIdentifierLinkedAtBank", SqlDbType.Bit, IsIdentifierLinkedAtBank),
                    SQL.SQLParameter("IsSharedFundingAccount", SqlDbType.VarChar, IsSharedFundingAccount),
                     SQL.SQLParameter("IsSIImport", SqlDbType.Bit, IsSIImport),
                     SQL.SQLParameter("BankVerificationStatusID2", SqlDbType.Int, BankVerificationStatusID2),
                     SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusID),
                     SQL.SQLParameter("IsPersonalAccount", SqlDbType.Bit, IsPersonalAccount),
                     SQL.SQLParameter("BankAccountStateID", SqlDbType.Int, BankAccountStateID),
                     SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand == null) return;
                if (sqlManager.CurrentCommand.Parameters["RequestBankAccountIDOut"].Value != DBNull.Value)
                {
                    RequestBankAccountID = (int)sqlManager.CurrentCommand.Parameters["RequestBankAccountIDOut"].Value;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBankAccount.AddUpdateRequestBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestBankAccount
        /// </summary>
        public void DeleteRequestBankAccount()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteBankAccountRequest", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID),
                    SQL.SQLParameter("RequestRemoved", SqlDbType.Bit, 1, ParameterDirection.Output)
                });

                if (sqlManager.CurrentCommand == null) return;
                if (sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value != DBNull.Value)
                {
                    RequestRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value;
                }
            }
            catch (Exception ex)
            {
                RequestRemoved = false;
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBankAccount.DeleteRequestBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}