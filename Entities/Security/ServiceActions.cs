using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class ServiceActions : EntityBase
    {
        #region Properties

        public int ServiceActionID { get; set; }
        public string ActionName { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedServiceActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetServiceActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceActionID", SqlDbType.Int, ServiceActionID)
				});

				if (dt.Rows.Count > 0)
				{
					ServiceActionID = dt.GetDataCellValue(0, "ServiceActionID").ToInt32();
					ActionName = dt.GetDataCellValue(0, "ActionName");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceActions.GetServiceActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedServiceActions
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByName()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetServiceActionsDetailsByName", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ActionName", SqlDbType.VarChar, ActionName)
				});

                if (dt.Rows.Count > 0)
                {
                    ServiceActionID = dt.GetDataCellValue(0, "ServiceActionID").ToInt32();
                    ActionName = dt.GetDataCellValue(0, "ActionName");

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceActions.GetServiceActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all ServiceActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<ServiceActions> GetListSearch(string searchValue)
        {
            List<ServiceActions> list = new List<ServiceActions>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetServiceActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new ServiceActions
							{
								ServiceActionID = d.Field<int>("ServiceActionID"),
								ActionName = d.Field<string>("ActionName"),
								
							}).ToList<ServiceActions>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceActions.GetServiceActionsListSearch");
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
        /// Inserts or updates the specified ServiceActions
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateServiceActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("ServiceActionID", SqlDbType.Int, ServiceActionID),
					SQL.SQLParameter("ActionName", SqlDbType.VarChar, ActionName),
					SQL.SQLParameter("ServiceActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["ServiceActionIDOut"].Value != DBNull.Value)
					{
						ServiceActionID = (int)sqlManager.CurrentCommand.Parameters["ServiceActionIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceActions.AddUpdateServiceActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified ServiceActions
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteServiceActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceActionID", SqlDbType.Int, ServiceActionID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceActions.DeleteServiceActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}