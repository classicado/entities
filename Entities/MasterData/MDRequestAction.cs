using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDRequestAction : EntityBase
    {
        #region Properties

        public int RequestActionID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDRequestAction
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequestActionDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestActionID = dt.GetDataCellValue(0, "RequestActionID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					Description = dt.GetDataCellValue(0, "Description");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestAction.GetMDRequestActionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDRequestAction for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRequestAction> GetListSearch(string searchValue)
        {
            List<MDRequestAction> list = new List<MDRequestAction>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequestActionListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDRequestAction
							{
								RequestActionID = d.Field<int>("RequestActionID"),
								Name = d.Field<string>("Name"),
								Description = d.Field<string>("Description"),
								
							}).ToList<MDRequestAction>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestAction.GetMDRequestActionListSearch");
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
        /// Inserts or updates the specified MDRequestAction
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDRequestAction", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
					SQL.SQLParameter("RequestActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["RequestActionIDOut"].Value != DBNull.Value)
					{
						RequestActionID = (int)sqlManager.CurrentCommand.Parameters["RequestActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestAction.AddUpdateMDRequestAction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDRequestAction
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteMDRequestAction", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestAction.DeleteMDRequestAction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}