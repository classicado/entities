using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class LinkUserQuestionPool : EntityBase
    {
        #region Properties

        public int UserID { get; set; }
        public int UserQuestionPoolID { get; set; }
        public string UserValue { get; set; }

        public LinkUserQuestionPool()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkUserQuestionPool
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserQuestionPoolDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    UserQuestionPoolID = dt.GetDataCellValue(0, "UserQuestionPoolID").ToInt32();
                    UserValue = dt.GetDataCellValue(0, "UserValue");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.SelectLinkUserQuestionPoolDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkUserQuestionPool for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkUserQuestionPool> GetListSearch(string searchValue)
        {
            List<LinkUserQuestionPool> list = new List<LinkUserQuestionPool>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserQuestionPoolListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkUserQuestionPool
                            {
                                UserID = d.Field<int>("UserID"),
                                UserQuestionPoolID = d.Field<int>("UserQuestionPoolID"),
                                UserValue = d.Field<string>("UserValue"),

                            }).ToList<LinkUserQuestionPool>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.SelectLinkUserQuestionPoolListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<LinkUserQuestionPool> GetListAllByUser()
        {
            List<LinkUserQuestionPool> list = new List<LinkUserQuestionPool>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserQuestionPoolListAllByUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkUserQuestionPool
                            {
                                UserID = d.Field<int>("UserID"),
                                UserQuestionPoolID = d.Field<int>("UserQuestionPoolID"),
                                UserValue = d.Field<string>("UserValue"),

                            }).ToList<LinkUserQuestionPool>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.GetLinkUserQuestionPoolListAllByUser");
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
        /// Inserts or updates the specified LinkUserQuestionPool
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkUserQuestionPool", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID),
                    SQL.SQLParameter("UserValue", SqlDbType.VarChar, UserValue)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.InsertUpdateLinkUserQuestionPool");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkUserQuestionPool
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkUserQuestionPool", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.DeleteLinkUserQuestionPool");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Deletes the specified LinkUserQuestionPool
        /// </summary>
        public void DeleteAllForUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkUserQuestionPoolAllForUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserQuestionPool.DeleteLinkUserQuestionPoolAllForUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}