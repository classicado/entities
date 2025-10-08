using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Notifications
{
    public class LinkRequestSupplierNotification : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int RequestNotificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierNotification
        /// </summary>
        /// <returns></returns>
        public void SelectLinkRequestSupplierNotificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierNotificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    RequestNotificationID = dt.GetDataCellValue(0, "RequestNotificationID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierNotification.SelectLinkRequestSupplierNotificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierNotification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierNotification> GetLinkRequestSupplierNotificationListSearch(string searchValue)
        {
            List<LinkRequestSupplierNotification> list = new List<LinkRequestSupplierNotification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierNotificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierNotification
                            {
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                RequestNotificationID = d.Field<int>("RequestNotificationID"),
                                
                            }).ToList<LinkRequestSupplierNotification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierNotification.SelectLinkRequestSupplierNotificationListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierNotification
        /// </summary>
        public void AddUpdateLinkRequestSupplierNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierNotification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("RequestNotificationID", SqlDbType.Int, RequestNotificationID)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierNotification.InsertUpdateLinkRequestSupplierNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierNotification
        /// </summary>
        public void DeleteLinkRequestSupplierNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierNotification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierNotification.DeleteLinkRequestSupplierNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}