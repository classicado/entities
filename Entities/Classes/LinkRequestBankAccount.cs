using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestBankAccount : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestBankAccountID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetLinkRequestBankAccountDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestBankAccountID = dt.GetDataCellValue(0, "RequestBankAccountID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBankAccount.GetLinkRequestBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestBankAccount
        /// </summary>
        public void AddUpdateLinkRequestBankAccount()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBankAccount.AddUpdateLinkRequestBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestBankAccount
        /// </summary>
        public void DeleteLinkRequestBankAccount()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}