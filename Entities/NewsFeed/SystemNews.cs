using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class SystemNews : EntityBase
    {
        #region Properties

        public int SystemNewsID { get; set; }
        public int SystemNewsCategoryID { get; set; }
        public string Title { get; set; }
        public bool IsActive { get; set; }
        public bool IsPinned { get; set; }
        public DateTime DatePosted { get; set; }
        public string Summary { get; set; }
        public string NewsContent { get; set; }
        public byte[] CoverImage { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public string CategoryName { get; set; }
        public string CategoryIconUrl { get; set; }
        public string CategoryIconColorCode { get; set; }
        public SystemNewsDetailsResponse results { get; set; }
        public int UserID { get; set; }
        public int UserNewsFeedID { get; set; }
        public DateTime ReadDate { get; set; }
        #endregion

        #region Select Methods


        /// <summary>
        /// Selects the details for the specifiedSystemNews
        /// </summary>
        /// <returns></returns>
        public void GetDetails(int userID, bool isAdminScreen)
        {

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemNewsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("IsAdminScreen", SqlDbType.Int, isAdminScreen)
                });

                if (dt.Rows.Count > 0)
                {
                    SystemNewsID = dt.GetDataCellValue(0, "SystemNewsID").ToInt32();
                    SystemNewsCategoryID = dt.GetDataCellValue(0, "SystemNewsCategoryID").ToInt32();
                    Title = dt.GetDataCellValue(0, "Title");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsPinned = dt.GetDataCellValue(0, "IsPinned").ToBoolean();
                    DatePosted = dt.GetDataCellValue(0, "DatePosted").ToDateTime();
                    Summary = dt.GetDataCellValue(0, "Summary");
                    NewsContent = dt.GetDataCellValue(0, "NewsContent");
                    if (dt.Rows[0]["CoverImage"] != DBNull.Value && dt.Rows[0]["CoverImage"] != null)
                    {
                        CoverImage = (byte[])dt.Rows[0]["CoverImage"];
                    }
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CategoryName = dt.GetDataCellValue(0, "CategoryName");
                    CategoryIconUrl = dt.GetDataCellValue(0, "IconUrl");
                    CategoryIconColorCode = dt.GetDataCellValue(0, "IconColorCode");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemNewsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void GetLatestNews(int userID, bool isAdminScreen)
        {
            try
            {
                results = new SystemNewsDetailsResponse();

                DataTable dt = sqlManager.ExcecuteDataTable("GetLatestSystemNews", CommandType.StoredProcedure, new List<SqlParameter>() {
                 
                });

                if (dt.Rows.Count > 0)
                {
                    results = new SystemNewsDetailsResponse
                    {

                        SystemNewsID = dt.GetDataCellValue(0, "SystemNewsID").ToInt32(),
                        SystemNewsCategoryID = dt.GetDataCellValue(0, "SystemNewsCategoryID").ToInt32(),
                        Title = dt.GetDataCellValue(0, "Title"),
                        IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean(),
                        IsPinned = dt.GetDataCellValue(0, "IsPinned").ToBoolean(),
                        DatePosted = dt.GetDataCellValue(0, "DatePosted").ToDateTime(),
                        Summary = dt.GetDataCellValue(0, "Summary"),
                        NewsContent = dt.GetDataCellValue(0, "NewsContent"),
                        CoverImage = (dt.Rows[0]["CoverImage"].ToString().Length > 0) ? dt.Rows[0]["CoverImage"].ToString() : "",
                        CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime(),
                        CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32(),
                        EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime(),
                        EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32(),
                        CategoryName = dt.GetDataCellValue(0, "CategoryName"),
                        CategoryIconUrl = dt.GetDataCellValue(0, "IconUrl"),
                        CategoryIconColorCode = dt.GetDataCellValue(0, "IconColorCode")
                    };
                }
              
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemLatestNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

        }

        public void GetLatestNewsByID(int SystemNewsID)
        {
            try
            {
                results = new SystemNewsDetailsResponse();

                DataTable dt = sqlManager.ExcecuteDataTable("GetLatestSystemNewsByID", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)
                });

                if (dt.Rows.Count > 0)
                {

                    SystemNewsID = dt.GetDataCellValue(0, "SystemNewsID").ToInt32();
                    SystemNewsCategoryID = dt.GetDataCellValue(0, "SystemNewsCategoryID").ToInt32();
                    Title = dt.GetDataCellValue(0, "Title");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsPinned = dt.GetDataCellValue(0, "IsPinned").ToBoolean();
                    DatePosted = dt.GetDataCellValue(0, "DatePosted").ToDateTime();
                    Summary = dt.GetDataCellValue(0, "Summary");
                    NewsContent = dt.GetDataCellValue(0, "NewsContent");
                //    CoverImage = (dt.Rows[0]["CoverImage"].ToString().Length > 0) ? dt.Rows[0]["CoverImage"].ToString() : "";
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CategoryName = dt.GetDataCellValue(0, "CategoryName");
                    CategoryIconUrl = dt.GetDataCellValue(0, "IconUrl");
                    CategoryIconColorCode = dt.GetDataCellValue(0, "IconColorCode");
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemLatestNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

        }

        /// <summary>
        /// Selects a list of all SystemNews for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemNews> GetListSearch(string searchValue, int userID, bool isAdminScreen)
        {
            List<SystemNews> list = new List<SystemNews>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemNewsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("SystemNewsCategoryID", SqlDbType.VarChar, SystemNewsCategoryID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("IsAdminScreen", SqlDbType.Int, isAdminScreen)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemNews
                            {
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                SystemNewsCategoryID = d.Field<int>("SystemNewsCategoryID"),
                                Title = d.Field<string>("Title"),
                                IsActive = d.Field<bool>("IsActive"),
                                IsPinned = d.Field<bool>("IsPinned"),
                                DatePosted = d.Field<DateTime>("DatePosted"),
                                Summary = d.Field<string>("Summary"),
                                NewsContent = d.Field<string>("NewsContent"),
                                CoverImage = d.Field<byte[]>("CoverImage"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CategoryName = d.Field<string>("CategoryName"),
                                CategoryIconUrl = d.Field<string>("IconUrl"),
                                CategoryIconColorCode = d.Field<string>("IconColorCode"),
                            }).ToList<SystemNews>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemNewsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SystemNews> GetUserSystemNewsList(int UserID)
        {
            List<SystemNews> list = new List<SystemNews>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserSystemNewsList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                   SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemNews
                            {
                                UserNewsFeedID = d.Field<int>("UserNewsFeedID"),
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                UserID = d.Field<int>("UserID"),
                            }).ToList<SystemNews>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemNewsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SystemNews> GetAllActiveSystemNews()
        {
            List<SystemNews> list = new List<SystemNews>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAllActiveSystemNews", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemNews
                            {
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                SystemNewsCategoryID = d.Field<int>("SystemNewsCategoryID"),
                                Title = d.Field<string>("Title"),
                                IsActive = d.Field<bool>("IsActive"),
                                IsPinned = d.Field<bool>("IsPinned"),
                                DatePosted = d.Field<DateTime>("DatePosted"),
                                Summary = d.Field<string>("Summary"),
                                NewsContent = d.Field<string>("NewsContent"),
                                CoverImage = d.Field<byte[]>("CoverImage"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CategoryName = d.Field<string>("CategoryName"),
                                CategoryIconUrl = d.Field<string>("IconUrl"),
                                CategoryIconColorCode = d.Field<string>("IconColorCode"),
                            }).ToList<SystemNews>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.GetAllActiveSystemNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public List<SystemNews> GetAllSystemNewsList()
        {
            List<SystemNews> list = new List<SystemNews>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAllSystemNewsList", CommandType.StoredProcedure, new List<SqlParameter>() {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemNews
                            {
                                SystemNewsID = d.Field<int>("SystemNewsID"),
                                SystemNewsCategoryID = d.Field<int>("SystemNewsCategoryID"),
                                Title = d.Field<string>("Title"),
                                IsActive = d.Field<bool>("IsActive"),
                                IsPinned = d.Field<bool>("IsPinned"),
                                DatePosted = d.Field<DateTime>("DatePosted"),
                                Summary = d.Field<string>("Summary"),
                                NewsContent = d.Field<string>("NewsContent"),
                                CoverImage = d.Field<byte[]>("CoverImage"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CategoryName = d.Field<string>("CategoryName"),
                                CategoryIconUrl = d.Field<string>("IconUrl"),
                                CategoryIconColorCode = d.Field<string>("IconColorCode"),
                            }).ToList<SystemNews>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.SelectSystemNewsListSearch");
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
        /// Inserts or updates the specified SystemNews
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSystemNews", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID),
                    SQL.SQLParameter("SystemNewsCategoryID", SqlDbType.Int, SystemNewsCategoryID),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("IsPinned", SqlDbType.Bit, IsPinned),
                    SQL.SQLParameter("DatePosted", SqlDbType.DateTime, DatePosted),
                    SQL.SQLParameter("Summary", SqlDbType.VarChar, Summary),
                    SQL.SQLParameter("NewsContent", SqlDbType.Text, NewsContent),
                    SQL.SQLParameter("CoverImage", SqlDbType.Image, CoverImage),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("SystemNewsIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SystemNewsIDOut"].Value != DBNull.Value)
                    {
                        SystemNewsID = (int)sqlManager.CurrentCommand.Parameters["SystemNewsIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.InsertUpdateSystemNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void AddUpdateUserNewsFeed()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUserNewsFeed", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID),
                    SQL.SQLParameter("UserNewsFeedID", SqlDbType.Int, UserNewsFeedID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("ReadDate", SqlDbType.DateTime, ReadDate),
                    SQL.SQLParameter("UserNewsFeedIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["UserNewsFeedIDOut"].Value != DBNull.Value)
                    {
                        UserNewsFeedID = (int)sqlManager.CurrentCommand.Parameters["UserNewsFeedIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.InsertUpdateSystemNews");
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
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSystemNews", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsID", SqlDbType.Int, SystemNewsID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.DeleteSystemNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}