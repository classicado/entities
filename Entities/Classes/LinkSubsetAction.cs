using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSubsetAction : EntityBase
    {
        #region Properties

        public int RequestSubsetID { get; set; }
        public int RequestActionID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkSubsetAction
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSubsetActionDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestSubsetID = dt.GetDataCellValue(0, "RequestSubsetID").ToInt32();
					RequestActionID = dt.GetDataCellValue(0, "RequestActionID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSubsetAction.GetLinkSubsetActionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkSubsetAction for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkSubsetAction> GetListSearch(string searchValue)
        {
            List<LinkSubsetAction> list = new List<LinkSubsetAction>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSubsetActionListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkSubsetAction
							{
								RequestSubsetID = d.Field<int>("RequestSubsetID"),
								RequestActionID = d.Field<int>("RequestActionID"),
								
							}).ToList<LinkSubsetAction>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSubsetAction.GetLinkSubsetActionListSearch");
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
        /// Inserts or updates the specified LinkSubsetAction
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkSubsetAction", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSubsetAction.AddUpdateLinkSubsetAction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkSubsetAction
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkSubsetAction", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSubsetAction.DeleteLinkSubsetAction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}