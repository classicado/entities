using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SystemGeneralNotifications : EntityBase
    {
        #region Properties
        public int SystemNotificationsID { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public int Severity { get; set; }
        public string Description { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        #endregion

        public SystemGeneralNotifications()
        {

        }

        public SystemGeneralNotifications(int systemNotificationsID)
        {
            SystemNotificationsID = systemNotificationsID;
            SelectSystemNotificationsDetails();
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemNotifications
        /// </summary>
        /// <returns></returns>
        public void SelectSystemNotificationsDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemNotificationsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNotificationsID", SqlDbType.Int, SystemNotificationsID)
                });

                if (dt.Rows.Count > 0)
                {
                    SystemNotificationsID = dt.GetDataCellValue(0, "SystemNotificationsID").ToInt32();
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    EndDate = dt.GetDataCellValue(0, "EndDate").ToDateTime();
                    Severity = dt.GetDataCellValue(0, "Severity").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNotifications.SelectSystemNotificationsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SystemNotifications for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemGeneralNotifications> GetSystemNotificationsListSearch()
        {
            List<SystemGeneralNotifications> list = new List<SystemGeneralNotifications>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemNotificationsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() { });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemGeneralNotifications
                            {
                                SystemNotificationsID = d.Field<int>("SystemNotificationsID"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                EndDate = d.Field<DateTime>("EndDate"),
                                Severity = d.Field<int>("Severity"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate")
                            }).ToList<SystemGeneralNotifications>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNotifications.SelectSystemNotificationsListSearch");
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
        /// Inserts or updates the specified SystemNotifications
        /// </summary>
        public void AddUpdateSystemNotifications()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSystemNotifications", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNotificationsID", SqlDbType.Int, SystemNotificationsID),
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, StartDate),
                    SQL.SQLParameter("EndDate", SqlDbType.DateTime, EndDate),
                    SQL.SQLParameter("Severity", SqlDbType.Int, Severity),
                    SQL.SQLParameter("Description", SqlDbType.Text, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("SystemNotificationsIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SystemNotificationsIDOut"].Value != DBNull.Value)
                    {
                        SystemNotificationsID = (int)sqlManager.CurrentCommand.Parameters["SystemNotificationsIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNotifications.InsertUpdateSystemNotifications");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemNotifications
        /// </summary>
        public void DeleteSystemNotifications()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSystemNotifications", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNotificationsID", SqlDbType.Int, SystemNotificationsID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNotifications.DeleteSystemNotifications");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
