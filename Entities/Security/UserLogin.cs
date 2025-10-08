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
    public class UserLogin : EntityBase
    {
        #region Properties

        public int UserID { get; set; }
        public Guid Token { get; set; }
        public DateTime TokenCreatedDateTime { get; set; }
        public DateTime TokenExpireDateTime { get; set; }

        public UserLogin()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedUserLogin
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserLoginDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
				});

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    Token = Guid.Parse(dt.GetDataCellValue(0, "Token"));
                    TokenCreatedDateTime = dt.GetDataCellValue(0, "TokenCreatedDateTime").ToDateTime();
                    TokenExpireDateTime = dt.GetDataCellValue(0, "TokenExpireDateTime").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserLogin.GetUserLoginDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedUserLogin
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByToken()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserLoginDetailsByToken", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("Token", SqlDbType.UniqueIdentifier, Token)
				});

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    Token = Guid.Parse(dt.GetDataCellValue(0, "Token"));
                    TokenCreatedDateTime = dt.GetDataCellValue(0, "TokenCreatedDateTime").ToDateTime();
                    TokenExpireDateTime = dt.GetDataCellValue(0, "TokenExpireDateTime").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserLogin.GetUserLoginDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all UserLogin for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<UserLogin> GetListSearch(string searchValue)
        {
            List<UserLogin> list = new List<UserLogin>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserLoginListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UserLogin
                            {
                                UserID = d.Field<int>("UserID"),
                                Token = d.Field<Guid>("Token"),
                                TokenCreatedDateTime = d.Field<DateTime>("TokenCreatedDateTime"),
                                TokenExpireDateTime = d.Field<DateTime>("TokenExpireDateTime"),

                            }).ToList<UserLogin>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserLogin.GetUserLoginListSearch");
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
        /// Inserts or updates the specified UserLogin
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUserLogin", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("Token", SqlDbType.UniqueIdentifier, Token),
					SQL.SQLParameter("TokenCreatedDateTime", SqlDbType.DateTime, TokenCreatedDateTime),
					SQL.SQLParameter("TokenExpireDateTime", SqlDbType.DateTime, TokenExpireDateTime)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserLogin.AddUpdateUserLogin");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified UserLogin
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteUserLogin", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserLogin.DeleteUserLogin");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}