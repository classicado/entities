using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterBankAccount : EntityBase
    {
        #region Properties
        public int MasterBankAccountId { get; set; }
        public int BankAccountTypeId { get; set; }
        public string BankName { get; set; }
        public string BranchNumber { get; set; }
        public string BranchName { get; set; }
        public string AccountNumber { get; set; }
        public string AccountHolder { get; set; }
        public bool IsPreferredAccount { get; set; }
        public DateTime ActiveStartDate { get; set; }
        public DateTime ActiveEndDate { get; set; }
        public bool IsActive { get; set; }
        public int CreatedUserId { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserId { get; set; }
        public DateTime EditDate { get; set; }
        public string BankAccountTypeName { get; set; }
        public string BankAccountTypeCode { get; set; }
        public string RequestStatus { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        public bool CanInactive { get; set; }
        public bool PrefferdInactivate { get; set; }
        public int RequestId { get; set; }
        public int BankVerificationStatusId { get; set; }
        public DateTime BankVerificationDate { get; set; }
        public int BankId { get; set; }
        public bool IsForeignBankAccount { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public int? CountryId { get; set; }
        public string Country { get; set; }
        public string PostalCode { get; set; }
        public bool RecordExists { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string BankVerificationResponse { get; set; }
        public List<MDBankVerificationResponse> VerRespList { get; set; }
        public bool? IsIdentifierLinkedAtBank { get; set; }
        public int BusinessDaysElapsed { get; set; }
        public bool IsSharedFundingAccount { get; set; }
        public bool IsSIImport { get; set; }
        public int BankVerificationStatusID2 { get; set; } //Used for round robin tracking
        public bool IsPersonalAccount { get; set; }
        public int BankAccountStateID { get; set; }
        public bool? SendPriotiryVerification { get; set; }
        public string BankVerificationStatusName { get; set; }
        public string BankVerificationStatusName2 { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetMasterBankAccountDetails()
        {
            RecordExists = false;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountId)
                });

                if (dt.Rows.Count <= 0) return;
                RecordExists = true;
                MasterBankAccountId = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                BankAccountTypeId = dt.GetDataCellValue(0, "BankAccountTypeID").ToInt32();
                BankName = dt.GetDataCellValue(0, "BankName");
                BranchNumber = dt.GetDataCellValue(0, "BranchNumber");
                BranchName = dt.GetDataCellValue(0, "BranchName");
                AccountNumber = dt.GetDataCellValue(0, "AccountNumber");
                AccountHolder = dt.GetDataCellValue(0, "AccountHolder");
                IsPreferredAccount = dt.GetDataCellValue(0, "IsPreferredAccount").ToBoolean();
                ActiveStartDate = dt.GetDataCellValue(0, "ActiveStartDate").ToDateTime();
                ActiveEndDate = dt.GetDataCellValue(0, "ActiveEndDate").ToDateTime();
                IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                CreatedUserId = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                EditUserId = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                BankAccountTypeName = dt.GetDataCellValue(0, "BankAccountTypeName");
                BankAccountTypeCode = dt.GetDataCellValue(0, "BankAccountTypeCode");
                RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                MasterSupplierIdentificationId = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                CanInactive = dt.GetDataCellValue(0, "CanInactive").ToBoolean();
                PrefferdInactivate = dt.GetDataCellValue(0, "PrefferdInactivate").ToBoolean();
                BankVerificationStatusId = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                BankVerificationDate = dt.GetDataCellValue(0, "BankVerificationDate").ToDateTime();
                BankId = dt.GetDataCellValue(0, "BankID").ToInt32();
                IsForeignBankAccount = dt.GetDataCellValue(0, "IsForeignBankAccount").ToBoolean();
                AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                CountryId = dt.GetDataCellValue(0, "CountryID").ToInt32();
                Country = dt.GetDataCellValue(0, "Country");
                PostalCode = dt.GetDataCellValue(0, "PostalCode");
                Title = dt.GetDataCellValue(0, "Title");
                Initials = dt.GetDataCellValue(0, "Initials");
                FirstName = dt.GetDataCellValue(0, "FirstName");
                LastName = dt.GetDataCellValue(0, "LastName");
                BankVerificationResponse = dt.GetDataCellValue(0, "BankVerificationResponse");
                IsIdentifierLinkedAtBank = dt.GetDataCellValue(0, "IsIdentifierLinkedAtBank").ToBoolean();
                BusinessDaysElapsed = (dt.Rows[0]["BusinessDaysElapsed"] == DBNull.Value? 0 : dt.GetDataCellValue(0, "BusinessDaysElapsed").ToInt32());
                IsSharedFundingAccount = dt.GetDataCellValue(0, "IsSharedFundingAccount").ToBoolean();
                IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                IsPersonalAccount = dt.GetDataCellValue(0, "IsPersonalAccount").ToBoolean();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.SelectMasterBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<MasterBankAccount> GetMasterBankAccoutListDetailsBySupplierNumber(string supplierNumber)
        {

            List<MasterBankAccount> list = new List<MasterBankAccount>();

            RecordExists = false;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBankAccoutListDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterBankAccount
                            {  // RecordExists = true,
                                MasterBankAccountId = d.Field<int>("MasterBankAccountID"),//int
                                BankAccountTypeId = d.Field<int>("BankAccountTypeId"), //int
                                BankName = d.Field<string>("BankName"), //varchar(50) -- required Field - 4 
                                BranchNumber = d.Field<string>("BranchNumber"), //varch(50) -- required Field - 5
                                BranchName = d.Field<string>("BranchName"), //varchar(50)
                                AccountNumber = d.Field<string>("AccountNumber"), //varchar(50) -- required Field -2
                                AccountHolder = d.Field<string>("AccountHolder"), //varchar(50) -- required Field -1
                                IsPreferredAccount = d.Field<bool>("IsPreferredAccount"), //bit -- required Field -6
                                ActiveStartDate = d.Field<DateTime>("ActiveStartDate"), //datetime.
                                ActiveEndDate = d.Field<DateTime>("ActiveEndDate"), //datetime 
                                IsActive = d.Field<bool>("IsActive"), //bit -- required Field - 7
                                CreatedUserId = d.Field<int>("CreatedUserId"), //int
                                CreatedDate = d.Field<DateTime>("CreatedDate"), //datetime
                                EditUserId = d.Field<int>("EditUserId"), // int
                                EditDate = d.Field<DateTime>("EditDate"), //datetime
                                BankAccountTypeName = d.Field<string>("BankAccountTypeName"), //varchar(50) -- this has two names --required Field -3
                                //RequestStatus = d.Field<string>("RequestStatus"), //required Field - 8
                                BankVerificationStatusId = d.Field<int>("BankVerificationStatusId"),//int    
                                 Title = d.Field<string>("Title"), //Varchar(6)
                                 Initials = d.Field<string>("Initials"), //varchar(8)
                                 FirstName = d.Field<string>("FirstName"), //nvarchar(35)
                                 LastName = d.Field<string>("LastName"), //varchar(60)
                                 BankVerificationStatusID2 = d.Field<int>("BankVerificationStatusID2"), //int
                                 BankAccountStateID = d.Field<int>("BankAccountStateID"), //int
                                 IsIdentifierLinkedAtBank = (d["IsIdentifierLinkedAtBank"]) != DBNull.Value ? d.Field<bool>("IsIdentifierLinkedAtBank") : false, //int
                                SendPriotiryVerification = (d["SendPriotiryVerification"]) != DBNull.Value ? d.Field<bool>("SendPriotiryVerification") : false,
                                BankVerificationStatusName = d.Field<string>("BankVerificationStatusName"),
                                BankVerificationStatusName2 = d.Field<string>("BankVerificationStatusName2")
                            }).ToList<MasterBankAccount>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.GetMasterBankAccoutListDetailsBySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        
        public void GetMasterBankAccountDetailsBySupplier(string supplierNumber)
        {
            RecordExists = false;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBankAccountDetailsBySupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count <= 0) return;
                RecordExists = true;
                MasterBankAccountId = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                BankAccountTypeId = dt.GetDataCellValue(0, "BankAccountTypeID").ToInt32();
                BankName = dt.GetDataCellValue(0, "BankName");
                BranchNumber = dt.GetDataCellValue(0, "BranchNumber");
                BranchName = dt.GetDataCellValue(0, "BranchName");
                AccountNumber = dt.GetDataCellValue(0, "AccountNumber");
                AccountHolder = dt.GetDataCellValue(0, "AccountHolder");
                IsPreferredAccount = dt.GetDataCellValue(0, "IsPreferredAccount").ToBoolean();
                ActiveStartDate = dt.GetDataCellValue(0, "ActiveStartDate").ToDateTime();
                ActiveEndDate = dt.GetDataCellValue(0, "ActiveEndDate").ToDateTime();
                IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                CreatedUserId = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                EditUserId = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                BankAccountTypeName = dt.GetDataCellValue(0, "BankAccountTypeName");
                BankAccountTypeCode = dt.GetDataCellValue(0, "BankAccountTypeCode");
                RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                MasterSupplierIdentificationId = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                CanInactive = dt.GetDataCellValue(0, "CanInactive").ToBoolean();
                PrefferdInactivate = dt.GetDataCellValue(0, "PrefferdInactivate").ToBoolean();
                BankVerificationStatusId = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                BankVerificationDate = dt.GetDataCellValue(0, "BankVerificationDate").ToDateTime();
                BankId = dt.GetDataCellValue(0, "BankID").ToInt32();
                IsForeignBankAccount = dt.GetDataCellValue(0, "IsForeignBankAccount").ToBoolean();
                AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                CountryId = dt.GetDataCellValue(0, "CountryID").ToInt32();
                Country = dt.GetDataCellValue(0, "Country");
                PostalCode = dt.GetDataCellValue(0, "PostalCode");
                Title = dt.GetDataCellValue(0, "Title");
                Initials = dt.GetDataCellValue(0, "Initials");
                FirstName = dt.GetDataCellValue(0, "FirstName");
                LastName = dt.GetDataCellValue(0, "LastName");
                IsIdentifierLinkedAtBank = dt.GetDataCellValue(0, "IsIdentifierLinkedAtBank").ToBoolean();
                IsSharedFundingAccount = dt.GetDataCellValue(0, "IsSharedFundingAccount").ToBoolean();
                IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                BankVerificationStatusID2 = dt.GetDataCellValue(0, "BankVerificationStatusID2").ToInt32();
                IsPersonalAccount = dt.GetDataCellValue(0, "IsPersonalAccount").ToBoolean();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.GetMasterBankAccountDetailsBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterBankAccount
        /// </summary>
        public void AddUpdateMasterBankAccount()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountId),
                    SQL.SQLParameter("BankAccountTypeID", SqlDbType.Int, BankAccountTypeId),
                    SQL.SQLParameter("BankName", SqlDbType.VarChar, BankName),
                    SQL.SQLParameter("BranchNumber", SqlDbType.VarChar, BranchNumber),
                    SQL.SQLParameter("BranchName", SqlDbType.VarChar, BranchName),
                    SQL.SQLParameter("AccountNumber", SqlDbType.VarChar, AccountNumber),
                    SQL.SQLParameter("AccountHolder", SqlDbType.VarChar, AccountHolder),
                    SQL.SQLParameter("IsPreferredAccount", SqlDbType.Bit, IsPreferredAccount),
                    SQL.SQLParameter("ActiveStartDate", SqlDbType.DateTime, ActiveStartDate),
                    SQL.SQLParameter("ActiveEndDate", SqlDbType.DateTime, ActiveEndDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserId),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserId),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId),
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusId),
                    SQL.SQLParameter("MasterBankAccountIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("BankVerificationDate", SqlDbType.DateTime, BankVerificationDate),
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankId),
                    SQL.SQLParameter("IsForeignBankAccount", SqlDbType.Bit, IsForeignBankAccount),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryId),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("Initials", SqlDbType.VarChar, Initials),
                    SQL.SQLParameter("FirstName", SqlDbType.VarChar, FirstName),
                    SQL.SQLParameter("LastName", SqlDbType.VarChar, LastName),
                    SQL.SQLParameter("IsIdentifierLinkedAtBank", SqlDbType.Bit, IsIdentifierLinkedAtBank),
                    SQL.SQLParameter("IsSharedFundingAccount", SqlDbType.Bit, IsSharedFundingAccount),
                    SQL.SQLParameter("IsSIImport", SqlDbType.Bit, IsSIImport),
                    SQL.SQLParameter("BankVerificationStatusID2", SqlDbType.Int, BankVerificationStatusID2),
                    SQL.SQLParameter("IsPersonalAccount", SqlDbType.Bit, IsPersonalAccount),
                    SQL.SQLParameter("SendPriotiryVerification", SqlDbType.Bit, SendPriotiryVerification)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterBankAccountIDOut"].Value != DBNull.Value)
                    {
                        MasterBankAccountId = (int)sqlManager.CurrentCommand.Parameters["MasterBankAccountIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.AddUpdateMasterBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Updates the specified MasterBankAccount bank verification status
        /// </summary>
        public void AddUpdateMasterBankAccountVerificationStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBankAccountVerificationStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountId),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserId),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusId),
                    SQL.SQLParameter("BankVerificationStatusID2", SqlDbType.Int, BankVerificationStatusID2),
                    SQL.SQLParameter("BankVerificationDate", SqlDbType.DateTime, BankVerificationDate)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.AddUpdateMasterBankAccountVerificationStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Updates the specified MasterBankAccount bank verification status
        /// </summary>
        public void AddMasterBankVerificationResponse()
        {
            foreach (MDBankVerificationResponse response in VerRespList)
            {
                try
                {
                    sqlManager.ExcecuteNonQuery("AddMasterBankVerificationResponse", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountId),
                    SQL.SQLParameter("ResponseDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("BankVerificationResponseID", SqlDbType.Int, response.BankVerificationResponseID)
                });
                }
                catch (Exception ex)
                {
                    LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccount.AddMasterBankVerificationResponse");
                }
                finally
                {
                    sqlManager.CloseConnectionNoTransaction();
                }
            }
        }
        
        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterBankAccount
        /// </summary>
        public void DeleteMasterBankAccount()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}