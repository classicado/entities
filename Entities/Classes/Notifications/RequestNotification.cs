using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using CentralSupplierDatabase.Framework;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Notifications
{
    public class RequestNotification : EntityBase
    {
        #region Properties

        public int RequestNotificationID { get; set; }
        public int MasterNotificationID { get; set; }
        public int NotificationTypeID { get; set; }
        public int NotificationCategoryID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public bool IsSelected { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestNotification
        /// </summary>
        /// <returns></returns>
        public void SelectRequestNotificationDetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetRequestNotificationDetails", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count <= 0) return;
                RequestNotificationID = dt.GetDataCellValue(0, "RequestNotificationID").ToInt32();
                NotificationTypeID = dt.GetDataCellValue(0, "NotificationTypeID").ToInt32();
                NotificationCategoryID = dt.GetDataCellValue(0, "NotificationCategoryID").ToInt32();
                IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestNotification.SelectRequestNotificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestNotification for the search criteria
        /// </summary>
        /// <returns></returns>
        public IEnumerable<RequestNotification> GetNotifications(int requestSupplierIdentificationId, int masterSupplierIdentificationId, int notificationCategory)
        {
            var list = new List<RequestNotification>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetNotifications", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationId),
                    SQL.SQLParameter("NotificationCategoryID", SqlDbType.Int, notificationCategory)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestNotification
                            {
                                NotificationTypeID = d.Field<int>("NotificationTypeID"),
                                NotificationCategoryID = d.Field<int>("NotificationCategoryID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                IsSelected = d.Field<bool>("IsSelected")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestNotification.SelectRequestNotificationListSearch");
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
        /// Inserts or updates the specified RequestNotification
        /// </summary>
        public void AddUpdateRequestNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestNotification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestNotificationID", SqlDbType.Int, RequestNotificationID),
                    SQL.SQLParameter("NotificationTypeID", SqlDbType.Int, NotificationTypeID),
                    SQL.SQLParameter("NotificationCategoryID", SqlDbType.Int, NotificationCategoryID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("RequestNotificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestNotificationIDOut"].Value != DBNull.Value)
                    {
                        RequestNotificationID = (int)sqlManager.CurrentCommand.Parameters["RequestNotificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestNotification.InsertUpdateRequestNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestNotification
        /// </summary>
        public void DeleteRequestNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestNotification", CommandType.StoredProcedure, new List<SqlParameter>());
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestNotification.DeleteRequestNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        public void ClearNotifications(int requestId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestNotificationSelections", CommandType.StoredProcedure, new List<SqlParameter>
                {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, requestId),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestNotification.DeleteRequestNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}