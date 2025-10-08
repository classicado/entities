using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestTax : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int TaxID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestTax
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestTaxDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("TaxID", SqlDbType.Int, TaxID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
					TaxID = dt.GetDataCellValue(0, "TaxID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestTax.GetLinkRequestTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestTax for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestTax> GetListSearch(string searchValue)
        {
            List<LinkRequestTax> list = new List<LinkRequestTax>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestTaxListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestTax
							{
								RequestDetailID = d.Field<int>("RequestDetailID"),
								TaxID = d.Field<int>("TaxID"),
								
							}).ToList<LinkRequestTax>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestTax.GetLinkRequestTaxListSearch");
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
        /// Inserts or updates the specified LinkRequestTax
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestTax", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("TaxID", SqlDbType.Int, TaxID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestTax.AddUpdateLinkRequestTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestTax
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestTax", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("TaxID", SqlDbType.Int, TaxID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestTax.DeleteLinkRequestTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}