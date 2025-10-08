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
    public class SupplierSafetyNetBatchDataV2Suppliers : EntityBase
    {
        public string SupplierNumber { get; set; }
        public string SupplierStatus { get; set; }
        public string OoSIDNumber { get; set; }
        public string SupplierSource { get; set; }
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
        public bool IsIdentifierLinkedAtBank { get; set; }

        /// <summary>
        /// Gets a list of master supplier bank accounts that require verification, this will return a list that can be used by safetynet
        /// </summary>
        /// <returns></returns>
        public List<SupplierSafetyNetBatchDataV2Suppliers> GetSupplierBankAccountsRequireVerification(bool isPriorityUpload)
        {
            List<SupplierSafetyNetBatchDataV2Suppliers> list = new List<SupplierSafetyNetBatchDataV2Suppliers>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierBankAccountsRequireVerificationV2Suppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IsPriorityUpload", SqlDbType.Bit, isPriorityUpload)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSafetyNetBatchDataV2Suppliers
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierStatus = d.Field<string>("SupplierStatus"),
                                OoSIDNumber = d.Field<string>("OoSIDNumber"),
                                SupplierSource = d.Field<string>("SupplierSource"),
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
                                IsIdentifierLinkedAtBank = d.Field<bool>("IsIdentifierLinkedAtBank"),
                            }).ToList<SupplierSafetyNetBatchDataV2Suppliers>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSafetyNetBatchDataV2Suppliers.GetSupplierBankAccountsRequireVerificationV2Suppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
