using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class ServiceControllers : EntityBase
    {
        #region Properties

        public int ServiceControllerID { get; set; }
        public string ControllerName { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedServiceControllers
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetServiceControllersDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceControllerID", SqlDbType.Int, ServiceControllerID)
				});

				if (dt.Rows.Count > 0)
				{
					ServiceControllerID = dt.GetDataCellValue(0, "ServiceControllerID").ToInt32();
					ControllerName = dt.GetDataCellValue(0, "ControllerName");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllers.GetServiceControllersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all ServiceControllers for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<ServiceControllers> GetListSearch(string searchValue)
        {
            List<ServiceControllers> list = new List<ServiceControllers>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetServiceControllersListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new ServiceControllers
							{
								ServiceControllerID = d.Field<int>("ServiceControllerID"),
								ControllerName = d.Field<string>("ControllerName"),
								
							}).ToList<ServiceControllers>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllers.GetServiceControllersListSearch");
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
        /// Inserts or updates the specified ServiceControllers
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateServiceControllers", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("ServiceControllerID", SqlDbType.Int, ServiceControllerID),
					SQL.SQLParameter("ControllerName", SqlDbType.VarChar, ControllerName),
					SQL.SQLParameter("ServiceControllerIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["ServiceControllerIDOut"].Value != DBNull.Value)
					{
						ServiceControllerID = (int)sqlManager.CurrentCommand.Parameters["ServiceControllerIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllers.AddUpdateServiceControllers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified ServiceControllers
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteServiceControllers", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceControllerID", SqlDbType.Int, ServiceControllerID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllers.DeleteServiceControllers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}