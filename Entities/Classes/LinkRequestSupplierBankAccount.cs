using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierBankAccount : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int RequestBankAccountID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
					SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
					RequestBankAccountID = dt.GetDataCellValue(0, "RequestBankAccountID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierBankAccount.GetLinkRequestSupplierBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierBankAccount for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierBankAccount> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierBankAccount> list = new List<LinkRequestSupplierBankAccount>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierBankAccountListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplierBankAccount
							{
								RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
								RequestBankAccountID = d.Field<int>("RequestBankAccountID"),
								
							}).ToList<LinkRequestSupplierBankAccount>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierBankAccount.GetLinkRequestSupplierBankAccountListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestSupplierBankAccount
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
					SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierBankAccount.AddUpdateLinkRequestSupplierBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierBankAccount
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierBankAccount", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
					SQL.SQLParameter("RequestBankAccountID", SqlDbType.Int, RequestBankAccountID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierBankAccount.DeleteLinkRequestSupplierBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}