using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier.Banking
{
    public class BankAccountContacts : EntityBase
    {
        #region Properties

        public string Name { get; set; }
        public string Surname { get; set; }
        public string EmailAddress { get; set; }
        public string CellphoneNumber { get; set; }
        public bool IsPrimaryUser { get; set; }

        #endregion

        #region Select Methods

        public List<BankAccountContacts> GetBankAccountNtfContactList(int requestSupplierIdentificationID, int masterSupplierIdentificationID, int requestBankAccountID, int masterBankAccountID)
        {
            List<BankAccountContacts> list = new List<BankAccountContacts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBankAccountSupplierNtfContactList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, requestBankAccountID),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, masterBankAccountID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BankAccountContacts
                            {
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                IsPrimaryUser = d.Field<bool>("IsPrimaryUser"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Banking.BankAccountContacts.GetBankAccountSupplierNtfContactList");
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
