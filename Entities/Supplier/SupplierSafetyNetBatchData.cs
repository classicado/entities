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
    public class SupplierSafetyNetBatchData: EntityBase
    {
        public string SupplierNumber { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastNameLegalName { get; set; }
        public string IDCompanyNumber { get; set; }
        public string VatNumber { get; set; }
        public string TaxNumber { get; set; }
        public string PhoneNumber { get; set; }
        public string CellNumber { get; set; }
        public string Email { get; set; }
        public int MasterBankID { get; set; }
        public string BankCode { get; set; }
        public string BranchName { get; set; }
        public string BranchNumber { get; set; }
        public string AccountType { get; set; }
        public string AccountNumber { get; set; }

        /// <summary>
        /// Gets a list of master supplier bank accounts that require verification, this will return a list that can be used by safetynet
        /// </summary>
        /// <returns></returns>
        public List<SupplierSafetyNetBatchData> GetSupplierBankAccountsRequireVerification(bool isPriorityUpload)
        {
            List<SupplierSafetyNetBatchData> list = new List<SupplierSafetyNetBatchData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierBankAccountsRequireVerification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IsPriorityUpload", SqlDbType.Bit, isPriorityUpload)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSafetyNetBatchData
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                Title = d.Field<string>("Title"),
                                Initials = d.Field<string>("Initials"),
                                FirstName = d.Field<string>("FirstName"),
                                LastNameLegalName = d.Field<string>("LastNameLegalName"),
                                IDCompanyNumber = d.Field<string>("IDCompanyNumber"),
                                VatNumber = d.Field<string>("VatNumber"),
                                TaxNumber = d.Field<string>("TaxNumber"),
                                PhoneNumber = d.Field<string>("PhoneNumber"),
                                CellNumber = d.Field<string>("CellNumber"),
                                Email = d.Field<string>("Email"),
                                MasterBankID = d.Field<int>("MasterBankID"),
                                BankCode = d.Field<string>("BankCode"),
                                BranchName = d.Field<string>("BranchName"),
                                BranchNumber = d.Field<string>("BranchNumber"),
                                AccountType = d.Field<string>("AccountType"),
                                AccountNumber = d.Field<string>("AccountNumber"),
                            }).ToList<SupplierSafetyNetBatchData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSafetyNetBatchData.GetSupplierBankAccountsRequireVerification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
