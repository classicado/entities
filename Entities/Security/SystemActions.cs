using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SystemActions : EntityBase
    {
        #region Properties

        public int SystemActionID { get; set; }
        public string Name { get; set; }
        public string EventCode { get; set; }
        
        //Enums in PublicEnums class

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemActionID", SqlDbType.Int, SystemActionID)
				});

				if (dt.Rows.Count > 0)
				{
					SystemActionID = dt.GetDataCellValue(0, "SystemActionID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					EventCode = dt.GetDataCellValue(0, "EventCode");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemActions.GetSystemActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SystemActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemActions> GetListSearch(string searchValue)
        {
            List<SystemActions> list = new List<SystemActions>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new SystemActions
							{
								SystemActionID = d.Field<int>("SystemActionID"),
								Name = d.Field<string>("Name"),
								EventCode = d.Field<string>("EventCode"),
								
							}).ToList<SystemActions>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemActions.GetSystemActionsListSearch");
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
        /// Inserts or updates the specified SystemActions
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateSystemActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SystemActionID", SqlDbType.Int, SystemActionID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
					SQL.SQLParameter("SystemActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["SystemActionIDOut"].Value != DBNull.Value)
					{
						SystemActionID = (int)sqlManager.CurrentCommand.Parameters["SystemActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemActions.AddUpdateSystemActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemActions
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteSystemActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemActionID", SqlDbType.Int, SystemActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemActions.DeleteSystemActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}