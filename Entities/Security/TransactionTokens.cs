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
    public class TransactionTokens : EntityBase
    {
        #region Properties

        public int TransactionTokenID { get; set; }
        public int UserID { get; set; }
        public int TransactionTokenTypeID { get; set; }
        public Guid Token { get; set; }
        public DateTime TokenCreatedDateTime { get; set; }
        public DateTime TokenExpireDateTime { get; set; }

        public TransactionTokens()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedTransactionTokens
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetTransactionTokensDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("TransactionTokenID", SqlDbType.Int, TransactionTokenID)
				});

				if (dt.Rows.Count > 0)
				{
					TransactionTokenID = dt.GetDataCellValue(0, "TransactionTokenID").ToInt32();
					UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
					TransactionTokenTypeID = dt.GetDataCellValue(0, "TransactionTokenTypeID").ToInt32();
					Token = Guid.Parse(dt.GetDataCellValue(0, "Token"));
                    TokenCreatedDateTime = dt.GetDataCellValue(0, "TokenCreatedDateTime").ToDateTime();
                    TokenExpireDateTime = dt.GetDataCellValue(0, "TokenExpireDateTime").ToDateTime();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokens.GetTransactionTokensDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedTransactionTokens
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByToken()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetTransactionTokensDetailsByToken", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("Token", SqlDbType.UniqueIdentifier, Token)
				});

                if (dt.Rows.Count > 0)
                {
                    TransactionTokenID = dt.GetDataCellValue(0, "TransactionTokenID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    TransactionTokenTypeID = dt.GetDataCellValue(0, "TransactionTokenTypeID").ToInt32();
                    Token = Guid.Parse(dt.GetDataCellValue(0, "Token"));
                    TokenCreatedDateTime = dt.GetDataCellValue(0, "TokenCreatedDateTime").ToDateTime();
                    TokenExpireDateTime = dt.GetDataCellValue(0, "TokenExpireDateTime").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokens.GetTransactionTokensDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all TransactionTokens for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<TransactionTokens> GetListSearch(string searchValue)
        {
            List<TransactionTokens> list = new List<TransactionTokens>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetTransactionTokensListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new TransactionTokens
							{
								TransactionTokenID = d.Field<int>("TransactionTokenID"),
								UserID = d.Field<int>("UserID"),
								TransactionTokenTypeID = d.Field<int>("TransactionTokenTypeID"),
								Token = d.Field<Guid>("Token"),
								TokenCreatedDateTime = d.Field<DateTime>("TokenCreatedDateTime"),
								TokenExpireDateTime = d.Field<DateTime>("TokenExpireDateTime"),
								
							}).ToList<TransactionTokens>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokens.GetTransactionTokensListSearch");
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
        /// Inserts or updates the specified TransactionTokens
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateTransactionTokens", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("TransactionTokenID", SqlDbType.Int, TransactionTokenID),
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("TransactionTokenTypeID", SqlDbType.Int, TransactionTokenTypeID),
					SQL.SQLParameter("Token", SqlDbType.UniqueIdentifier, Token),
					SQL.SQLParameter("TokenCreatedDateTime", SqlDbType.DateTime, TokenCreatedDateTime),
					SQL.SQLParameter("TokenExpireDateTime", SqlDbType.DateTime, TokenExpireDateTime),
					SQL.SQLParameter("TransactionTokenIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["TransactionTokenIDOut"].Value != DBNull.Value)
					{
						TransactionTokenID = (int)sqlManager.CurrentCommand.Parameters["TransactionTokenIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokens.AddUpdateTransactionTokens");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified TransactionTokens
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteTransactionTokens", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("TransactionTokenID", SqlDbType.Int, TransactionTokenID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokens.DeleteTransactionTokens");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}