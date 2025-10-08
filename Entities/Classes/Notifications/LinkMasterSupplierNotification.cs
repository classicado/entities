using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Notifications
{
    public class LinkMasterSupplierNotification : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public int MasterNotificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierNotification
        /// </summary>
        /// <returns></returns>
        public void SelectLinkMasterSupplierNotificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierNotificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MasterNotificationID = dt.GetDataCellValue(0, "MasterNotificationID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierNotification.SelectLinkMasterSupplierNotificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierNotification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierNotification> GetLinkMasterSupplierNotificationListSearch(string searchValue)
        {
            List<LinkMasterSupplierNotification> list = new List<LinkMasterSupplierNotification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierNotificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierNotification
                            {
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                MasterNotificationID = d.Field<int>("MasterNotificationID"),
                                
                            }).ToList<LinkMasterSupplierNotification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierNotification.SelectLinkMasterSupplierNotificationListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierNotification
        /// </summary>
        public void AddUpdateLinkMasterSupplierNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierNotification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterNotificationID", SqlDbType.Int, MasterNotificationID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierNotification.InsertUpdateLinkMasterSupplierNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierNotification
        /// </summary>
        public void DeleteLinkMasterSupplierNotification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierNotification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierNotification.DeleteLinkMasterSupplierNotification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}