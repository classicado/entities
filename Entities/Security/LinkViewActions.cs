using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkViewActions : EntityBase
    {
        #region Properties

        public int LinkViewActionID { get; set; }
        public int SystemViewID { get; set; }
        public int SystemActionID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkViewActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkViewActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkViewActionID", SqlDbType.Int, LinkViewActionID)
				});

				if (dt.Rows.Count > 0)
				{
					LinkViewActionID = dt.GetDataCellValue(0, "LinkViewActionID").ToInt32();
					SystemViewID = dt.GetDataCellValue(0, "SystemViewID").ToInt32();
					SystemActionID = dt.GetDataCellValue(0, "SystemActionID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewActions.GetLinkViewActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsByUserControllerAction(int userID, string controllerName, string actionName)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetDetailsByUserControllerAction", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, userID),
					SQL.SQLParameter("ControllerName", SqlDbType.VarChar, controllerName),
					SQL.SQLParameter("ActionName", SqlDbType.VarChar, actionName),
				});

                if (dt.Rows.Count > 0)
                {
                    LinkViewActionID = dt.GetDataCellValue(0, "LinkViewActionID").ToInt32();
                    SystemViewID = dt.GetDataCellValue(0, "SystemViewID").ToInt32();
                    SystemActionID = dt.GetDataCellValue(0, "SystemActionID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewActions.GetDetailsByUserControllerAction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkViewActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkViewActions> GetListSearch(string searchValue)
        {
            List<LinkViewActions> list = new List<LinkViewActions>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkViewActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkViewActions
							{
								LinkViewActionID = d.Field<int>("LinkViewActionID"),
								SystemViewID = d.Field<int>("SystemViewID"),
								SystemActionID = d.Field<int>("SystemActionID"),
								
							}).ToList<LinkViewActions>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewActions.GetLinkViewActionsListSearch");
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
        /// Inserts or updates the specified LinkViewActions
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkViewActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("LinkViewActionID", SqlDbType.Int, LinkViewActionID),
					SQL.SQLParameter("SystemViewID", SqlDbType.Int, SystemViewID),
					SQL.SQLParameter("SystemActionID", SqlDbType.Int, SystemActionID),
					SQL.SQLParameter("LinkViewActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["LinkViewActionIDOut"].Value != DBNull.Value)
					{
						LinkViewActionID = (int)sqlManager.CurrentCommand.Parameters["LinkViewActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewActions.AddUpdateLinkViewActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkViewActions
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkViewActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkViewActionID", SqlDbType.Int, LinkViewActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkViewActions.DeleteLinkViewActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}