using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSystemNotificationsSystemNews : EntityBase
    {
        #region Properties

        public int SystemNotificationsID { get; set; }
        public int SystemNewsID { get; set; }
        public SystemGeneralNotifications SystemNotification { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkSystemNotificationsSystemNews
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemNotificationsSystemNewsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID),
                    SQL.SQLParameter("SystemNotificationsID", SqlDbType.Int, SystemNotificationsID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SystemNotificationsID = dt.GetDataCellValue(0, "SystemNotificationsID").ToInt32();
                    SystemNewsID = dt.GetDataCellValue(0, "SystemNewsID").ToInt32();
                    SystemNotification = new SystemGeneralNotifications(SystemNotificationsID);
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSystemNotificationsSystemNews.SelectLinkSystemNotificationsSystemNewsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<LinkSystemNotificationsSystemNews> GetListSearchByNews()
        {
            List<LinkSystemNotificationsSystemNews> list = new List<LinkSystemNotificationsSystemNews>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemNotificationsSystemNewsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSystemNotificationsSystemNews
                            {
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                SystemNotificationsID = d.Field<int>("SystemNotificationsID"),
                                SystemNotification = new SystemGeneralNotifications(d.Field<int>("SystemNotificationsID"))
                            }).ToList<LinkSystemNotificationsSystemNews>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSystemNotificationsSystemNews.GetLinkSystemNotificationsSystemNewsListSearch");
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
        /// Inserts or updates the specified LinkSystemNotificationsSystemNews
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkSystemNotificationsSystemNews", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNotificationsID", SqlDbType.Int, SystemNotificationsID),
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSystemNotificationsSystemNews.InsertUpdateLinkSystemNotificationsSystemNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}