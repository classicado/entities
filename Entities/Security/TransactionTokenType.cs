using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class TransactionTokenType : EntityBase
    {
        #region Properties

        public int TransactionTokenTypeID { get; set; }
        public string Name { get; set; }
        public string EventCode { get; set; }
        
        public enum TransactionTokenTypeList
        {
            TYPE_ACTIVATE_ACCOUNT = 1,
            TYPE_RESET_PASSWORD = 2,
            TYPE_RESET_CONTACTDETAILS = 3
        }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedTransactionTokenType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetTransactionTokenTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("TransactionTokenTypeID", SqlDbType.Int, TransactionTokenTypeID)
				});

				if (dt.Rows.Count > 0)
				{
					TransactionTokenTypeID = dt.GetDataCellValue(0, "TransactionTokenTypeID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					EventCode = dt.GetDataCellValue(0, "EventCode");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokenType.GetTransactionTokenTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all TransactionTokenType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<TransactionTokenType> GetListSearch(string searchValue)
        {
            List<TransactionTokenType> list = new List<TransactionTokenType>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetTransactionTokenTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new TransactionTokenType
							{
								TransactionTokenTypeID = d.Field<int>("TransactionTokenTypeID"),
								Name = d.Field<string>("Name"),
								EventCode = d.Field<string>("EventCode"),
								
							}).ToList<TransactionTokenType>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokenType.GetTransactionTokenTypeListSearch");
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
        /// Inserts or updates the specified TransactionTokenType
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateTransactionTokenType", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("TransactionTokenTypeID", SqlDbType.Int, TransactionTokenTypeID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
					SQL.SQLParameter("TransactionTokenTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["TransactionTokenTypeIDOut"].Value != DBNull.Value)
					{
						TransactionTokenTypeID = (int)sqlManager.CurrentCommand.Parameters["TransactionTokenTypeIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokenType.AddUpdateTransactionTokenType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified TransactionTokenType
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteTransactionTokenType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("TransactionTokenTypeID", SqlDbType.Int, TransactionTokenTypeID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TransactionTokenType.DeleteTransactionTokenType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}