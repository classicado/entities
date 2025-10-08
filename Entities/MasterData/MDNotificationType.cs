using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDNotificationType : EntityBase
    {
        #region Properties

        public int NotificationTypeID { get; set; }
        public int NotificationCategoryID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDNotificationType
        /// </summary>
        /// <returns></returns>
        public void SelectMDNotificationTypeDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDNotificationTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    NotificationTypeID = dt.GetDataCellValue(0, "NotificationTypeID").ToInt32();
                    NotificationCategoryID = dt.GetDataCellValue(0, "NotificationCategoryID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationType.SelectMDNotificationTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDNotificationType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDNotificationType> GetNotificationTypes(int categoryID)
        {
            List<MDNotificationType> list = new List<MDNotificationType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDNotificationTypes", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("NotificationCategoryID", SqlDbType.Int, categoryID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDNotificationType
                            {
                                NotificationTypeID = d.Field<int>("NotificationTypeID"),
                                NotificationCategoryID = d.Field<int>("NotificationCategoryID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDNotificationType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationType.SelectMDNotificationTypeListSearch");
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
        /// Inserts or updates the specified MDNotificationType
        /// </summary>
        public void AddUpdateMDNotificationType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDNotificationType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("NotificationTypeID", SqlDbType.Int, NotificationTypeID),
                    SQL.SQLParameter("NotificationCategoryID", SqlDbType.Int, NotificationCategoryID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationType.InsertUpdateMDNotificationType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDNotificationType
        /// </summary>
        public void DeleteMDNotificationType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDNotificationType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationType.DeleteMDNotificationType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}