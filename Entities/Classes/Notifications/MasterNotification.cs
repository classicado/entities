using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Notifications
{
    public class MasterNotification : EntityBase
    {
        #region Properties

        public int MasterNotificationID { get; set; }
        public int NotificationTypeID { get; set; }
        public int NoticationCategoryID { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterNotification
        /// </summary>
        /// <returns></returns>
        public void SelectMasterNotificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterNotificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterNotificationID = dt.GetDataCellValue(0, "MasterNotificationID").ToInt32();
                    NotificationTypeID = dt.GetDataCellValue(0, "NotificationTypeID").ToInt32();
                    NoticationCategoryID = dt.GetDataCellValue(0, "NoticationCategoryID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterNotification.SelectMasterNotificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterNotification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterNotification> GetMasterNotificationListSearch(string searchValue)
        {
            List<MasterNotification> list = new List<MasterNotification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterNotificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterNotification
                            {
                                MasterNotificationID = d.Field<int>("MasterNotificationID"),
                                NotificationTypeID = d.Field<int>("NotificationTypeID"),
                                NoticationCategoryID = d.Field<int>("NoticationCategoryID"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                
                            }).ToList<MasterNotification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterNotification.SelectMasterNotificationListSearch");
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
        /// Inserts or updates the specified MasterNotification
        /// </summary>
        public void AddUpdateMasterNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterNotification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterNotificationID", SqlDbType.Int, MasterNotificationID),
                    SQL.SQLParameter("NotificationTypeID", SqlDbType.Int, NotificationTypeID),
                    SQL.SQLParameter("NoticationCategoryID", SqlDbType.Int, NoticationCategoryID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterNotificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterNotificationIDOut"].Value != DBNull.Value)
                    {
                        MasterNotificationID = (int)sqlManager.CurrentCommand.Parameters["MasterNotificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterNotification.InsertUpdateMasterNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterNotification
        /// </summary>
        public void ClearMasterNotificationSelections(int masterSupplierIdentificationID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterNotificationSelections", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterNotification.DeleteMasterNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}