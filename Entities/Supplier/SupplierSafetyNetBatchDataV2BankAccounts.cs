using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierSafetyNetBatchDataV2BankAccounts : EntityBase
    {
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastNameLegalName { get; set; }
        public string MasterBankID { get; set; }
        public string BankCode { get; set; }
        public string BranchName { get; set; }
        public string BranchNumber { get; set; }
        public string AccountType { get; set; }
        public string AccountNumber { get; set; }
        public string BankAccountStatus { get; set; }

        /// <summary>
        /// Gets a list of master supplier bank accounts that require verification, this will return a list that can be used by safetynet
        /// </summary>
        /// <returns></returns>
        public List<SupplierSafetyNetBatchDataV2BankAccounts> GetSupplierBankAccountsRequireVerification(bool isPriorityUpload, string supplierNumber, bool isIdentifierLinkedAtBank, 
            string supplierSource, string supplierStatus)
        {
            List<SupplierSafetyNetBatchDataV2BankAccounts> list = new List<SupplierSafetyNetBatchDataV2BankAccounts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierBankAccountsRequireVerificationV2BankAccounts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IsPriorityUpload", SqlDbType.Bit, isPriorityUpload),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber),
                    SQL.SQLParameter("IsIdentifierLinkedAtBank", SqlDbType.Bit, isIdentifierLinkedAtBank),
                    SQL.SQLParameter("SupplierSource", SqlDbType.VarChar, supplierSource),
                    SQL.SQLParameter("SupplierStatus", SqlDbType.VarChar, supplierStatus),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSafetyNetBatchDataV2BankAccounts
                            {
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastNameLegalName = d.Field<string>("LastNameLegalName"),
                                MasterBankID = d.Field<int>("MasterBankID").ToString(),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountType = d.Field<string>("AccountType"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                                BankAccountStatus = d.Field<string>("BankAccountStatus"),
                            }).ToList<SupplierSafetyNetBatchDataV2BankAccounts>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSafetyNetBatchDataV2BankAccounts.GetSupplierBankAccountsRequireVerificationV2BankAccounts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
