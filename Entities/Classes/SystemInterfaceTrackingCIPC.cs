using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SystemInterfaceTrackingCIPC : EntityBase
    {
        #region Properties

        public int SystemInterfaceTrackingCIPCID { get; set; }
        public int InterfaceTrackingStatusID { get; set; }
        public string SACompanyNumber { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the SystemInterfaceTrackingCIPC
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemInterfaceTrackingCIPCDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemInterfaceTrackingCIPCID", SqlDbType.Int, SystemInterfaceTrackingCIPCID)

                });

                if (dt.Rows.Count > 0)
                {
                    SystemInterfaceTrackingCIPCID = dt.GetDataCellValue(0, "SystemInterfaceTrackingCIPCID").ToInt32();
                    InterfaceTrackingStatusID = dt.GetDataCellValue(0, "InterfaceTrackingStatusID").ToInt32();
                    SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.GetSystemInterfaceTrackingCIPC");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the SystemInterfaceTrackingCIPC
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCompanyNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemInterfaceTrackingCIPCDetailsByCompanyNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, SACompanyNumber)

                });

                if (dt.Rows.Count > 0)
                {
                    SystemInterfaceTrackingCIPCID = dt.GetDataCellValue(0, "SystemInterfaceTrackingCIPCID").ToInt32();
                    InterfaceTrackingStatusID = dt.GetDataCellValue(0, "InterfaceTrackingStatusID").ToInt32();
                    SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.GetSystemInterfaceTrackingCIPCDetailsByCompanyNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SystemInterfaceTrackingCIPC for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemInterfaceTrackingCIPC> GetListSearch(string searchValue)
        {
            List<SystemInterfaceTrackingCIPC> list = new List<SystemInterfaceTrackingCIPC>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemInterfaceTrackingCIPCListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemInterfaceTrackingCIPC
                            {
                                SystemInterfaceTrackingCIPCID = d.Field<int>("SystemInterfaceTrackingCIPCID"),
                                InterfaceTrackingStatusID = d.Field<int>("InterfaceTrackingStatusID"),
                                SACompanyNumber = d.Field<string>("SACompanyNumber"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),

                            }).ToList<SystemInterfaceTrackingCIPC>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.GetSystemInterfaceTrackingCIPCListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public DateTime GetLasSuccessful()
        {
            DateTime returnValue = DateTime.Now.AddDays(-1);

            try
            {
                sqlManager.ExcecuteNonQuery("GetSystemInterfaceTrackingCIPCLastSuccess", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LasSuccessful", SqlDbType.DateTime, 8, ParameterDirection.Output),
                    SQL.SQLParameter("HasSuccess", SqlDbType.Bit, 1, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["HasSuccess"].Value != DBNull.Value)
                    {
                        bool hasSuccess = (bool)sqlManager.CurrentCommand.Parameters["HasSuccess"].Value;

                        if(hasSuccess)
                        {
                            if (sqlManager.CurrentCommand.Parameters["LasSuccessful"].Value != DBNull.Value)
                            {
                                returnValue = (DateTime)sqlManager.CurrentCommand.Parameters["LasSuccessful"].Value;
                            }
                        }
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.GetLasSuccessful");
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
        /// Inserts or updates the specified SystemInterfaceTrackingCIPC
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSystemInterfaceTrackingCIPC", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemInterfaceTrackingCIPCID", SqlDbType.Int, SystemInterfaceTrackingCIPCID),
                    SQL.SQLParameter("InterfaceTrackingStatusID", SqlDbType.Int, InterfaceTrackingStatusID),
                    SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, SACompanyNumber),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("SystemInterfaceTrackingCIPCIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SystemInterfaceTrackingCIPCIDOut"].Value != DBNull.Value)
                    {
                        SystemInterfaceTrackingCIPCID = (int)sqlManager.CurrentCommand.Parameters["SystemInterfaceTrackingCIPCIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.AddUpdateSystemInterfaceTrackingCIPC");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateEnterpriseLastValidationDates()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateSystemInterfaceTrackingCIPCOutstandingLastValidationDates", CommandType.StoredProcedure, new List<SqlParameter>());
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.UpdateSystemInterfaceTrackingCIPCOutstandingLastValidationDates");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateTrackingStatusAll()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateSystemInterfaceTrackingCIPCStatusAll", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("InterfaceTrackingStatusID", SqlDbType.Int, InterfaceTrackingStatusID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.UpdateSystemInterfaceTrackingCIPCStatusAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierState
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSystemInterfaceTrackingCIPC", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemInterfaceTrackingCIPCID", SqlDbType.Int, SystemInterfaceTrackingCIPCID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemInterfaceTrackingCIPC.DeleteSystemInterfaceTrackingCIPC");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}