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
    public class LinkRequestBankAccountContacts : EntityBase
    {
        #region Properties

        public int RequestBankAccountID { get; set; }
        public int RequestContactID { get; set; }
        public int MasterContactID { get; set; }
        public bool ReceiveFundingPartnerOTP { get; set; }

        public SupplierContact Contact { get; set; }

        #endregion

        #region Select Methods

        public List<LinkRequestBankAccountContacts> GetList()
        {
            List<LinkRequestBankAccountContacts> list = new List<LinkRequestBankAccountContacts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestBankAccountContacts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestBankAccountContacts
                            {
                                RequestBankAccountID = d.Field<int>("RequestBankAccountID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                RequestContactID = d.Field<int>("RequestContactID"),
                                Contact = new SupplierContact(d.Field<int>("RequestContactID"), d.Field<int>("MasterContactID")),
                                ReceiveFundingPartnerOTP = d.Field<bool>("ReceiveFundingPartnerOTP"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestBankAccountContacts.GetLinkRequestBankAccountContacts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<LinkRequestBankAccountContacts> GetListIDsOnly()
        {
            List<LinkRequestBankAccountContacts> list = new List<LinkRequestBankAccountContacts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestBankAccountContacts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestBankAccountContacts
                            {
                                RequestBankAccountID = d.Field<int>("RequestBankAccountID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                RequestContactID = d.Field<int>("RequestContactID"),
                                ReceiveFundingPartnerOTP = d.Field<bool>("ReceiveFundingPartnerOTP"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestBankAccountContacts.GetListIDsOnly");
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
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestBankAccountContact", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID),
                    SQL.SQLParameter("ReceiveFundingPartnerOTP", SqlDbType.Bit, ReceiveFundingPartnerOTP)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestBankAccountContacts.AddUpdateLinkRequestBankAccountContact");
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
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestBankAccountContactsAll", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestBankAccountContacts.DeleteLinkRequestBankAccountContactsAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
