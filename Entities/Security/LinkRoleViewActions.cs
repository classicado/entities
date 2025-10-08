using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRoleViewActions : EntityBase
    {
        #region Properties

        public int LinkRoleViewActionID { get; set; }
        public int RoleID { get; set; }
        public int LinkViewActionID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRoleViewActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRoleViewActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkRoleViewActionID", SqlDbType.Int, LinkRoleViewActionID)
				});

				if (dt.Rows.Count > 0)
				{
					LinkRoleViewActionID = dt.GetDataCellValue(0, "LinkRoleViewActionID").ToInt32();
					RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
					LinkViewActionID = dt.GetDataCellValue(0, "LinkViewActionID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRoleViewActions.GetLinkRoleViewActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRoleViewActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRoleViewActions> GetListSearch(string searchValue)
        {
            List<LinkRoleViewActions> list = new List<LinkRoleViewActions>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRoleViewActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRoleViewActions
							{
								LinkRoleViewActionID = d.Field<int>("LinkRoleViewActionID"),
								RoleID = d.Field<int>("RoleID"),
								LinkViewActionID = d.Field<int>("LinkViewActionID"),
								
							}).ToList<LinkRoleViewActions>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRoleViewActions.GetLinkRoleViewActionsListSearch");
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
        /// Inserts or updates the specified LinkRoleViewActions
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRoleViewActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("LinkRoleViewActionID", SqlDbType.Int, LinkRoleViewActionID),
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
					SQL.SQLParameter("LinkViewActionID", SqlDbType.Int, LinkViewActionID),
					SQL.SQLParameter("LinkRoleViewActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["LinkRoleViewActionIDOut"].Value != DBNull.Value)
					{
						LinkRoleViewActionID = (int)sqlManager.CurrentCommand.Parameters["LinkRoleViewActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRoleViewActions.AddUpdateLinkRoleViewActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRoleViewActions
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRoleViewActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LinkRoleViewActionID", SqlDbType.Int, LinkRoleViewActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRoleViewActions.DeleteLinkRoleViewActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}