using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDNotificationCategory : EntityBase
    {
        #region Properties

        public int NotificationCategoryID { get; set; }
        public string Name { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDNotificationCategory
        /// </summary>
        /// <returns></returns>
        public void GetNotificationCategoryDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDNotificationCategoryDetails", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    NotificationCategoryID = dt.GetDataCellValue(0, "NotificationCategoryID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationCategory.SelectMDNotificationCategoryDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDNotificationCategory for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDNotificationCategory> GetNotificationCategories()
        {
            List<MDNotificationCategory> list = new List<MDNotificationCategory>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMDNotificationCategories", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDNotificationCategory
                            {
                                NotificationCategoryID = d.Field<int>("NotificationCategoryID"),
                                Name = d.Field<string>("Name"),
                                
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationCategory.SelectMDNotificationCategoryListSearch");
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
        /// Inserts or updates the specified MDNotificationCategory
        /// </summary>
        public void AddUpdateMDNotificationCategory()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDNotificationCategory", CommandType.StoredProcedure, new List<SqlParameter>
                {
                    SQL.SQLParameter("NotificationCategoryID", SqlDbType.Int, NotificationCategoryID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationCategory.InsertUpdateMDNotificationCategory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDNotificationCategory
        /// </summary>
        public void DeleteMDNotificationCategory()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDNotificationCategory", CommandType.StoredProcedure, new List<SqlParameter>());
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDNotificationCategory.DeleteMDNotificationCategory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}