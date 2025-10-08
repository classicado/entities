using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Notifications
{
    public class LinkRequestNotification : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestNotificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestNotification
        /// </summary>
        /// <returns></returns>
        public void SelectLinkRequestNotificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestNotificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestNotificationID = dt.GetDataCellValue(0, "RequestNotificationID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestNotification.SelectLinkRequestNotificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestNotification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestNotification> GetLinkRequestNotificationListSearch(string searchValue)
        {
            List<LinkRequestNotification> list = new List<LinkRequestNotification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestNotificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestNotification
                            {
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestNotificationID = d.Field<int>("RequestNotificationID"),
                                
                            }).ToList<LinkRequestNotification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestNotification.SelectLinkRequestNotificationListSearch");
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
        /// Inserts or updates the specified LinkRequestNotification
        /// </summary>
        public void AddUpdateLinkRequestNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestNotification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestNotificationID", SqlDbType.Int, RequestNotificationID),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestNotification.InsertUpdateLinkRequestNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestNotification
        /// </summary>
        public void DeleteLinkRequestNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestNotification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestNotification.DeleteLinkRequestNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}