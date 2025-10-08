using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkMasterBankAccountContacts : EntityBase
    {
        #region Properties

        public int MasterBankAccountID { get; set; }
        public int MasterContactID { get; set; }
        public bool ReceiveFundingPartnerOTP { get; set; }

        public SupplierContact Contact { get; set; }

        #endregion

        #region Select Methods

        public List<LinkMasterBankAccountContacts> GetList()
        {
            List<LinkMasterBankAccountContacts> list = new List<LinkMasterBankAccountContacts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterBankAccountContacts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterBankAccountContacts
                            {
                                MasterBankAccountID = d.Field<int>("MasterBankAccountID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                Contact = new SupplierContact(0, d.Field<int>("MasterContactID")),
                                ReceiveFundingPartnerOTP = d.Field<bool>("ReceiveFundingPartnerOTP"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterBankAccountContacts.GetLinkMasterBankAccountContacts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterBankAccountContact", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID),
                    SQL.SQLParameter("ReceiveFundingPartnerOTP", SqlDbType.Bit, ReceiveFundingPartnerOTP)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterBankAccountContacts.AddUpdateLinkMasterBankAccountContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        public void DeleteAll()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterBankAccountContactsAll", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterBankAccountContacts.DeleteLinkMasterBankAccountContactsAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
