using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class BankingSupport : EntityBase
    {
        #region Properties

        public string LogId { get; set; }
        public DateTime BatchDate { get; set; }
        public string UploadDownload { get; set; }
        public string RecordId { get; set; }
        public string FileName { get; set; }
        public string SupplierNumber { get; set; }
        public string LastNameLegalName { get; set; }
        public string IdCompanyNumber { get; set; }
        public string MasterBankId { get; set; }
        public string Verified { get; set; }
        public string ReasonCode { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string BranchNumber { get; set; }
        public string BranchName { get; set; }
        public string AccountNumber { get; set; }
        public string AccountHolder { get; set; }
        public bool IsPreferredAccount { get; set; }
        public string LastName { get; set; }
        public DateTime EditDate { get; set; }
        public string SupplierStatus { get; set; }
        public string ExportBatchNumber { get; set; }
        public string BankAccountStatus { get; set; }

        #endregion

        #region Select Methods

        public List<BankingSupport> GetBankAccountFileListDetails()
        {
            var list = new List<BankingSupport>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetSupplierBankFileData", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar,11, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BankingSupport
                            {
                                LogId = d.Field<int>("LogId").ToString(),
                                BatchDate = d.Field<DateTime>("BatchDate"),
                                UploadDownload = d.Field<string>("UploadDownload"),
                                RecordId = d.Field<int>("RecordId").ToString(),
                                FileName = d.Field<string>("FileName"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastNameLegalName = d.Field<string>("LastNameLegalName"),
                                IdCompanyNumber = d.Field<string>("IdCompanyNumber"),
                                MasterBankId = d.Field<int>("MasterBankId").ToString(),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                Verified = d.Field<bool>("Verified").ToString(),
                                ReasonCode = d.Field<string>("ReasonCode"),
                                SupplierStatus = d.Field<string>("SupplierStatus"),
                                ExportBatchNumber = d.Field<string>("ExportBatchNumber"),
                                BankAccountStatus = d.Field<string>("BankAccountStatus")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountFileListDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<BankingSupport> GetBankAccountRequestListDetails()
        {
            var list = new List<BankingSupport>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetSupplierBankRequestData", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar,11, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BankingSupport
                            {
                                AccountHolder = d.Field<string>("AccountHolder"),
                                IsPreferredAccount = d.Field<bool>("IsPreferredAccount"),
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastName = d.Field<string>("LastName"),
                                EditDate = d.Field<DateTime>("EditDate"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BankAccountDetails.GetBankAccountRequestListDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}
