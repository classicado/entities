using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models;

namespace CentralSupplierDatabase.Entities
{
    public class BankAccountDetails : EntityBase
    {
        #region Properties
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int RequestBankAccountID { get; set; }
        public int MasterBankAccountID { get; set; }
        public string BankAccountTypeName { get; set; }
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
        public string AccountStatus { get; set; }
        public string BankAccountType { get; set; }
        public string RequestStatus { get; set; }
        public bool IsPreferredMaster { get; set; }
        public string BankVerificationStatus { get; set; }
        public bool IsForeignBankAccount { get; set; }
        public int BankVerificationStatusId { get; set; }
        public bool IsIdentifierLinkedAtBank { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public int CountryId { get; set; }
        public string PostalCode { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public int BankAccountTypeId { get; set; }
        public int BankId { get; set; }
        public bool IsSharedFundingAccount { get; set; }
        public bool AllowRemove { get; set; }
        public bool IsSIImport { get; set; }
        public int BankVerificationStatusID2 { get; set; }
        public bool IsPersonalAccount { get; set; }

        public bool ResultsFound { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MasterBankAccount for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<BankAccountDetails> GetBankAccountList()
         {
            ResultsFound = false;
            List<BankAccountDetails> list = new List<BankAccountDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBankAccountDetailsList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("PrefferedCount", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    list = (from d in dt.AsEnumerable()
                            select new BankAccountDetails
                            {
                                RequestBankAccountID = d.Field<int>("RequestBankAccountID"),
                                MasterBankAccountID = d.Field<int>("MasterBankAccountID"),
                                BankAccountType = d.Field<string>("BankAccountType"),
                                BankName = d.Field<string>("BankName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                BranchName = d.Field<string>("BranchName"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                AccountHolder = d.Field<string>("AccountHolder"),
                                IsPreferredAccount = d.Field<bool>("IsPreferredAccount"),
                                ActiveStartDate = d.Field<DateTime>("ActiveStartDate"),
                                ActiveEndDate = d.Field<DateTime>("ActiveEndDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                AccountStatus = d.Field<string>("AccountStatus"),
                                RequestStatus = d.Field<string>("RequestStatus"),
                                IsPreferredMaster = d.Field<bool>("IsPreferredMaster"),
                                BankVerificationStatus = d.Field<string>("BankVerificationStatus"),
                                IsForeignBankAccount = d.Field<bool>("IsForeignBankAccount"),
                                BankVerificationStatusId = d.Field<int>("BankVerificationStatusID"),
                                IsIdentifierLinkedAtBank = d.Field<bool>("IsIdentifierLinkedAtBank"),
                                IsSharedFundingAccount = d.Field<bool>("IsSharedFundingAccount"),
                                BankId = d.Field<int>("BankID"),
                                AllowRemove = d.Field<bool>("AllowRemove"),
                                IsSIImport = d.Field<bool>("IsSIImport"),
                                BankVerificationStatusID2 = d.Field<int>("BankVerificationStatusID2"),
                                IsPersonalAccount = d.Field<bool>("IsPersonalAccount"),
                                FirstName = d.Field<string>("FirstName"),
                                LastName = d.Field<string>("LastName"),
                                Initials = d.Field<string>("Initials"),
                                Title = d.Field<string>("Title"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MasterBankAccountDetail> GetMasterBankAccountList(string supplierNumber)
        {
            ResultsFound = false;
            List<MasterBankAccountDetail> list = new List<MasterBankAccountDetail>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBankingDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    list = (from d in dt.AsEnumerable()
                            select new MasterBankAccountDetail
                            {
                                BankAccountID = d.Field<int>("MasterBankAccountID"),
                                AccountHolder = d.Field<string>("AccountHolder"),
                                BankAccountTypeCode = d.Field<string>("BankAccountTypeCode"),
                                BankAccountTypeName = d.Field<string>("BankAccountTypeName"),
                                BankAccountStatusCode = d.Field<string>("BankAccountStatusCode"),
                                BankAccountStatusName = d.Field<string>("BankAccountStatusName"),
                                IsForeignBankAccount = d.Field<bool?>("IsForeignBankAccount"),
                                BankName = d.Field<string>("BankName"),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                CountryCode = d.Field<string>("CountryCode"),
                                CountryName = d.Field<string>("CountryName"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                AddressLine2 = d.Field<string>("AddressLine2"),
                                ZipCode = d.Field<string>("PostalCode"),
                                CreatedDate = d.Field<DateTime?>("CreatedDate"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                IsPreferred = d.Field<bool?>("IsPreferredAccount")
                            }).ToList<MasterBankAccountDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MasterBankAccountDetailV2> GetMasterBankAccountListV2(string supplierNumber)
        {
            ResultsFound = false;
            List<MasterBankAccountDetailV2> list = new List<MasterBankAccountDetailV2>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterBankingDetailsBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    list = (from d in dt.AsEnumerable()
                            select new MasterBankAccountDetailV2
                            {
                                BankAccountID = d.Field<int>("BankAccountID"),
                                IsPreferred = d.Field<bool?>("IsPreferred"),
                                IsActive = d.Field<bool?>("IsActive"),
                                IsForeignBankAccount = d.Field<bool?>("IsForeignBankAccount"),
                                AccountHolder = d.Field<string>("AccountHolder"),
                                BankAccountTypeCode = d.Field<string>("BankAccountTypeCode"),
                                BankName = d.Field<string>("BankName"),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                BankAccountStatusCode = d.Field<string>("BankAccountStatusCode"),
                                BankAccountVerificationDate = d.Field<DateTime?>("BankAccountVerificationDate"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                AddressLine2 = d.Field<string>("AddressLine2"),
                                CountryCode = d.Field<string>("CountryCode"),
                                ZipCode = d.Field<string>("ZipCode"),
                                FirstName = d.Field<string>("FirstName"),
                                Initials = d.Field<string>("Initials"),
                                LastName = d.Field<string>("LastName"),
                                Title = d.Field<string>("Title"),
                                IsIdentifierLinkedAtBank = d.Field<bool?>("IsIdentifierLinkedAtBank"),
                                IsSharedFundingAccount = d.Field<bool?>("IsSharedFundingAccount"),
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3"),
                                CreatedDate = d.Field<DateTime?>("CreatedDate"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<MasterBankAccountFundingContactDetailV2> GetMasterBankAccountFundingContactListV2(int masterBankID)
        {
            ResultsFound = false;
            List<MasterBankAccountFundingContactDetailV2> list = new List<MasterBankAccountFundingContactDetailV2>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterBankingFundingContactDetailsBankIDV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankID", SqlDbType.Int, masterBankID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    list = (from d in dt.AsEnumerable()
                            select new MasterBankAccountFundingContactDetailV2
                            {
                                FundingContactID = d.Field<int>("FundingContactID"),
                                ReceiveFundingPartnerOTP = d.Field<bool>("ReceiveFundingPartnerOTP")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetPreferredBankAccountDetails()
        {
            ResultsFound = false;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPreferredBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    RequestBankAccountID = dt.GetDataCellValue(0, "RequestBankAccountID").ToInt32();
                    MasterBankAccountID = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                    BankAccountTypeName = dt.GetDataCellValue(0, "BankAccountType");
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
                    AccountStatus = dt.GetDataCellValue(0, "AccountStatus");
                    RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                    BankVerificationStatus = dt.GetDataCellValue(0, "BankVerificationStatus");
                    IsForeignBankAccount = dt.GetDataCellValue(0, "IsForeignBankAccount").ToBoolean();
                    IsIdentifierLinkedAtBank = dt.GetDataCellValue(0, "IsIdentifierLinkedAtBank").ToBoolean();
                    AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                    AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                    CountryId = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    PostalCode = dt.GetDataCellValue(0, "PostalCode");
                    Title = dt.GetDataCellValue(0, "Title");
                    Initials = dt.GetDataCellValue(0, "Initials");
                    FirstName = dt.GetDataCellValue(0, "FirstName");
                    LastName = dt.GetDataCellValue(0, "LastName");
                    BankAccountTypeId = dt.GetDataCellValue(0, "BankAccountTypeID").ToInt32();
                    BankId = dt.GetDataCellValue(0, "BankID").ToInt32();
                    IsSharedFundingAccount = dt.GetDataCellValue(0, "IsSharedFundingAccount").ToBoolean();
                    IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                    BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                    IsPersonalAccount = dt.GetDataCellValue(0, "IsPersonalAccount").ToBoolean();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        #endregion
    }
}
