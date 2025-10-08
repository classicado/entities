using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDRequestState : EntityBase
    {
        #region Properties

        public int RequestStateID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string TaxDescription { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDRequestState
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequestStateDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					Description = dt.GetDataCellValue(0, "Description");
					TaxDescription = dt.GetDataCellValue(0, "TaxDescription");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestState.GetMDRequestStateDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDRequestState for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRequestState> GetListSearch(string searchValue)
        {
            List<MDRequestState> list = new List<MDRequestState>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequestStateListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDRequestState
							{
								RequestStateID = d.Field<int>("RequestStateID"),
								Name = d.Field<string>("Name"),
								Description = d.Field<string>("Description"),
								
							}).ToList<MDRequestState>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestState.GetMDRequestStateListSearch");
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
        /// Inserts or updates the specified MDRequestState
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDRequestState", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
					SQL.SQLParameter("RequestStateIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["RequestStateIDOut"].Value != DBNull.Value)
					{
						RequestStateID = (int)sqlManager.CurrentCommand.Parameters["RequestStateIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestState.AddUpdateMDRequestState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDRequestState
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteMDRequestState", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequestState.DeleteMDRequestState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}