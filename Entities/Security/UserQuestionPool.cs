using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class UserQuestionPool : EntityBase
    {
        #region Properties

        public int UserQuestionPoolID { get; set; }
        public string Question { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedUserQuestionPool
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserQuestionPoolDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    UserQuestionPoolID = dt.GetDataCellValue(0, "UserQuestionPoolID").ToInt32();
                    Question = dt.GetDataCellValue(0, "Question");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserQuestionPool.SelectUserQuestionPoolDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all UserQuestionPool for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<UserQuestionPool> GetListSearch(string searchValue)
        {
            List<UserQuestionPool> list = new List<UserQuestionPool>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserQuestionPoolListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UserQuestionPool
                            {
                                UserQuestionPoolID = d.Field<int>("UserQuestionPoolID"),
                                Question = d.Field<string>("Question"),

                            }).ToList<UserQuestionPool>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserQuestionPool.SelectUserQuestionPoolListSearch");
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
        /// Inserts or updates the specified UserQuestionPool
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUserQuestionPool", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID),
                    SQL.SQLParameter("Question", SqlDbType.VarChar, Question),
                    SQL.SQLParameter("UserQuestionPoolIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["UserQuestionPoolIDOut"].Value != DBNull.Value)
                        {
                            UserQuestionPoolID = (int)sqlManager.CurrentCommand.Parameters["UserQuestionPoolIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserQuestionPool.InsertUpdateUserQuestionPool");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified UserQuestionPool
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteUserQuestionPool", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserQuestionPoolID", SqlDbType.Int, UserQuestionPoolID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserQuestionPool.DeleteUserQuestionPool");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}