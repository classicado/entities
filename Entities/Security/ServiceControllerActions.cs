using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class ServiceControllerActions : EntityBase
    {
        #region Properties

        public int ServiceControllerActionID { get; set; }
        public int SystemActionID { get; set; }
        public int ServiceActionID { get; set; }
        public int ServiceControllerID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedServiceControllerActions
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetServiceControllerActionsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceControllerActionID", SqlDbType.Int, ServiceControllerActionID)
				});

                if (dt.Rows.Count > 0)
                {
                    ServiceControllerActionID = dt.GetDataCellValue(0, "ServiceControllerActionID").ToInt32();
                    SystemActionID = dt.GetDataCellValue(0, "SystemActionID").ToInt32();
                    ServiceActionID = dt.GetDataCellValue(0, "ServiceActionID").ToInt32();
                    ServiceControllerID = dt.GetDataCellValue(0, "ServiceControllerID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.GetServiceControllerActionsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all ServiceControllerActions for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<ServiceControllerActions> GetListSearch(string searchValue)
        {
            List<ServiceControllerActions> list = new List<ServiceControllerActions>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetServiceControllerActionsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ServiceControllerActions
                            {
                                ServiceControllerActionID = d.Field<int>("ServiceControllerActionID"),
                                SystemActionID = d.Field<int>("SystemActionID"),
                                ServiceActionID = d.Field<int>("ServiceActionID"),
                                ServiceControllerID = d.Field<int>("ServiceControllerID"),

                            }).ToList<ServiceControllerActions>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.GetServiceControllerActionsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Checks if the user is allowed to access the controller and action
        /// </summary>
        /// <param name="userID"></param>
        /// <param name="controllerName"></param>
        /// <param name="actionName"></param>
        /// <returns></returns>
        public bool CheckUserCanAccessService(int userID, string controllerName, string actionName)
        {
            bool returnValue = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckUserCanAccessService", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, userID),
					SQL.SQLParameter("ControllerName", SqlDbType.VarChar, controllerName),
					SQL.SQLParameter("ActionName", SqlDbType.VarChar, actionName),
					SQL.SQLParameter("CanAccess", SqlDbType.Bit, 1, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["CanAccess"].Value != DBNull.Value)
                    {
                        bool CanAccess = (bool)sqlManager.CurrentCommand.Parameters["CanAccess"].Value;
                        returnValue = CanAccess;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.CheckUserCanAccessService");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        /// <summary>
        /// Checks if the user is allowed to access the controller and action using the supplier association
        /// </summary>
        /// <param name="userID"></param>
        /// <param name="controllerName"></param>
        /// <param name="actionName"></param>
        /// <param name="supplierIdentificationID"></param>
        /// <returns></returns>
        public bool CheckUserCanAccessServiceBySupplier(int userID, string controllerName, string actionName,
            int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            bool returnValue = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckUserCanAccessServiceBySupplier", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, userID),
					SQL.SQLParameter("ControllerName", SqlDbType.VarChar, controllerName),
					SQL.SQLParameter("ActionName", SqlDbType.VarChar, actionName),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
					SQL.SQLParameter("CanAccess", SqlDbType.Bit, 1, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["CanAccess"].Value != DBNull.Value)
                    {
                        bool CanAccess = (bool)sqlManager.CurrentCommand.Parameters["CanAccess"].Value;
                        returnValue = CanAccess;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.CheckUserCanAccessServiceBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified ServiceControllerActions
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateServiceControllerActions", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("ServiceControllerActionID", SqlDbType.Int, ServiceControllerActionID),
					SQL.SQLParameter("SystemActionID", SqlDbType.Int, SystemActionID),
					SQL.SQLParameter("ServiceActionID", SqlDbType.Int, ServiceActionID),
					SQL.SQLParameter("ServiceControllerID", SqlDbType.Int, ServiceControllerID),
					SQL.SQLParameter("ServiceControllerActionIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["ServiceControllerActionIDOut"].Value != DBNull.Value)
                    {
                        ServiceControllerActionID = (int)sqlManager.CurrentCommand.Parameters["ServiceControllerActionIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.AddUpdateServiceControllerActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified ServiceControllerActions
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteServiceControllerActions", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ServiceControllerActionID", SqlDbType.Int, ServiceControllerActionID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.DeleteServiceControllerActions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}