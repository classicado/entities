using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSystemNewsRoles : EntityBase
    {
        #region Properties

        public int SystemNewsID { get; set; }
        public int RoleID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkSystemNewsRoles
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemNewsRolesDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SystemNewsID = dt.GetDataCellValue(0, "SystemNewsID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSystemNewsRoles.SelectLinkSystemNewsRolesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<LinkSystemNewsRoles> GetListSearchByNews()
        {
            List<LinkSystemNewsRoles> list = new List<LinkSystemNewsRoles>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemNewsRolesListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSystemNewsRoles
                            {
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                RoleID = d.Field<int>("RoleID")
                            }).ToList<LinkSystemNewsRoles>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.GetLinkSystemNewsRolesListSearch");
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
        /// Inserts or updates the specified LinkSystemNewsRoles
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkSystemNewsRoles", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSystemNewsRoles.InsertUpdateLinkSystemNewsRoles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemNews
        /// </summary>
        public void DeleteAll()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkSystemNewsRolesAll", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.DeleteLinkSystemNewsRolesAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}