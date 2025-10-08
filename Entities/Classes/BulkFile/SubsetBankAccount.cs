using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;
using CentralSupplierDatabase.Models;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetBankAccount : EntityBase
    {
        #region Properties
        public string IsPreferred { get; set; }
        public int BankAccountID { get; set; }
        public string AccountHolder { get; set; }
        public string BankAccountStatusCode { get; set; }
        public string BankAccountStatusName { get; set; }
        public string BankAccountTypeCode { get; set; }
        public string BankAccountTypeName { get; set; }
        public string IsForeignBankAccount { get; set; }
        public string BankName { get; set; }
        public string BankCode { get; set; }
        public string BranchName { get; set; }
        public string BranchNumber { get; set; }
        public string AccountNumber { get; set; }
        public string CountryCode { get; set; }
        public string CountryName { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string ZipCode { get; set; }
        public DateTime? CreatedDate { get; set; }
        public DateTime? EditDate { get; set; }
        public bool? IsActive { get; set; }
        public DateTime? BankAccountVerificationDate { get; set; }
        public string FirstName { get; set; }
        public string Initials { get; set; }
        public string LastName { get; set; }
        public string Title { get; set; }
        public bool? IsIdentifierLinkedAtBank { get; set; }
        public bool? IsSharedFundingAccount { get; set; }
        public MasterBankAccountFundingContactsV2 FundingContacts { get; set; }
        public string Field1 { get; set; } // Placeholder property
        public string Field2 { get; set; } // Placeholder property
        public string Field3 { get; set; } // Placeholder property      
        #endregion

        public List<SubsetBankAccount> GetBulkFileSubsetBankAccountList(string supplierNumber)
        {
            var list = new List<SubsetBankAccount>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetBankAccount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SubsetBankAccount
                            {
                                BankAccountID = d.Field<int>("MasterBankAccountID"),
                                AccountHolder = d.Field<string>("AccountHolder"),
                                BankAccountTypeCode = d.Field<string>("BankAccountTypeCode"),
                                BankAccountTypeName = d.Field<string>("BankAccountTypeName"),
                                BankAccountStatusCode = d.Field<string>("BankAccountStatusCode"),
                                BankAccountStatusName = d.Field<string>("BankAccountStatusName"),
                                IsForeignBankAccount = d.Field<string>("IsForeignBankAccount"),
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
                                CreatedDate = (d["CreatedDate"] == DBNull.Value) ? null : (DateTime?)d["CreatedDate"],
                                EditDate = (d["EditDate"] == DBNull.Value) ? null : (DateTime?)d["EditDate"],
                                IsPreferred = d.Field<string>("IsPreferredAccount"),

                               // IsActive = (d["IsActive"] == DBNull.Value) ? null : (bool?)d["IsActive"],
                                
                               /*  BankAccountVerificationDate = d.Field<DateTime?>("BankAccountVerificationDate"),
                                FirstName = d.Field<string>("FirstName"),
                                Initials = d.Field<string>("Initials"),
                                LastName = d.Field<string>("LastName"),
                                Title = d.Field<string>("Title"),
                                IsIdentifierLinkedAtBank = d.Field<bool?>("IsIdentifierLinkedAtBank"),
                                IsSharedFundingAccount = d.Field<bool?>("IsSharedFundingAccount"),
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3"), */
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
 
    }
}
