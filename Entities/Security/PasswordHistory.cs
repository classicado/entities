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
    public class PasswordHistory : EntityBase
    {
        #region Properties

        public int PasswordHistoryID { get; set; }
        public int UserID { get; set; }
        public string Password { get; set; }
        public DateTime CreateDate { get; set; }

        public PasswordHistory()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedPasswordHistory
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetPasswordHistoryDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("PasswordHistoryID", SqlDbType.Int, PasswordHistoryID)
				});

				if (dt.Rows.Count > 0)
				{
					PasswordHistoryID = dt.GetDataCellValue(0, "PasswordHistoryID").ToInt32();
					UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
					Password = dt.GetDataCellValue(0, "Password");
					CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PasswordHistory.GetPasswordHistoryDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsByPassword()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPasswordHistoryDetailsByPassword", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("Password", SqlDbType.NVarChar, Password)
				});

                if (dt.Rows.Count > 0)
                {
                    PasswordHistoryID = dt.GetDataCellValue(0, "PasswordHistoryID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    Password = dt.GetDataCellValue(0, "Password");
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PasswordHistory.GetPasswordHistoryDetailsByPassword");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all PasswordHistory for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<PasswordHistory> GetListSearch(string searchValue)
        {
            List<PasswordHistory> list = new List<PasswordHistory>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetPasswordHistoryListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new PasswordHistory
							{
								PasswordHistoryID = d.Field<int>("PasswordHistoryID"),
								UserID = d.Field<int>("UserID"),
								Password = d.Field<string>("Password"),
								CreateDate = d.Field<DateTime>("CreateDate"),
								
							}).ToList<PasswordHistory>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PasswordHistory.GetPasswordHistoryListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Checks if the users password has been used before
        /// </summary>
        /// <param name="passwordHistoryConfig"></param>
        /// <returns></returns>
        public bool CheckPasswordUsedBefore(int passwordHistoryConfig)
        {
            bool returnValue = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckPasswordUsedBefore", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("Password", SqlDbType.NVarChar, Password),
					SQL.SQLParameter("PasswordHistoryConfig", SqlDbType.Int, passwordHistoryConfig),
					SQL.SQLParameter("PasswordUsed", SqlDbType.Bit, 1, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["PasswordUsed"].Value != DBNull.Value)
                    {
                        bool passwordUsed = (bool)sqlManager.CurrentCommand.Parameters["PasswordUsed"].Value;
                        returnValue = passwordUsed;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ServiceControllerActions.CheckUserCanAccessService");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified PasswordHistory
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdatePasswordHistory", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("PasswordHistoryID", SqlDbType.Int, PasswordHistoryID),
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("Password", SqlDbType.NVarChar, Password),
					SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
					SQL.SQLParameter("PasswordHistoryIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["PasswordHistoryIDOut"].Value != DBNull.Value)
					{
						PasswordHistoryID = (int)sqlManager.CurrentCommand.Parameters["PasswordHistoryIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PasswordHistory.AddUpdatePasswordHistory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified PasswordHistory
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeletePasswordHistory", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("PasswordHistoryID", SqlDbType.Int, PasswordHistoryID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PasswordHistory.DeletePasswordHistory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}