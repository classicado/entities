using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkViewServiceActions : EntityBase
    {
        #region Properties

        public int LinkViewServiceActionID { get; set; }
        public int ServiceControllerActionID { get; set; }
        public int SystemViewID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkViewServiceActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkViewServiceActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkViewServiceActionID", SqlDbType.Int, LinkViewServiceActionID)
				});

				if (dt.Rows.Count > 0)
				{
					LinkViewServiceActionID = dt.GetDataCellValue(0, "LinkViewServiceActionID").ToInt32();
					ServiceControllerActionID = dt.GetDataCellValue(0, "ServiceControllerActionID").ToInt32();
					SystemViewID = dt.GetDataCellValue(0, "SystemViewID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewServiceActions.GetLinkViewServiceActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkViewServiceActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkViewServiceActions> GetListSearch(string searchValue)
        {
            List<LinkViewServiceActions> list = new List<LinkViewServiceActions>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkViewServiceActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkViewServiceActions
							{
								LinkViewServiceActionID = d.Field<int>("LinkViewServiceActionID"),
								ServiceControllerActionID = d.Field<int>("ServiceControllerActionID"),
								SystemViewID = d.Field<int>("SystemViewID"),
								
							}).ToList<LinkViewServiceActions>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewServiceActions.GetLinkViewServiceActionsListSearch");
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
        /// Inserts or updates the specified LinkViewServiceActions
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkViewServiceActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("LinkViewServiceActionID", SqlDbType.Int, LinkViewServiceActionID),
					SQL.SQLParameter("ServiceControllerActionID", SqlDbType.Int, ServiceControllerActionID),
					SQL.SQLParameter("SystemViewID", SqlDbType.Int, SystemViewID),
					SQL.SQLParameter("LinkViewServiceActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["LinkViewServiceActionIDOut"].Value != DBNull.Value)
					{
						LinkViewServiceActionID = (int)sqlManager.CurrentCommand.Parameters["LinkViewServiceActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewServiceActions.AddUpdateLinkViewServiceActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkViewServiceActions
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkViewServiceActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkViewServiceActionID", SqlDbType.Int, LinkViewServiceActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewServiceActions.DeleteLinkViewServiceActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}