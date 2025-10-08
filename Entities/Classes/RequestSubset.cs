using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RequestSubset : EntityBase
    {
        #region Properties

        public int RequestSubsetID { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestSubset
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSubsetDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestSubsetID = dt.GetDataCellValue(0, "RequestSubsetID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSubset.GetRequestSubsetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestSubset for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestSubset> GetListSearch(string searchValue)
        {
            List<RequestSubset> list = new List<RequestSubset>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSubsetListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestSubset
                            {
                                RequestSubsetID = d.Field<int>("RequestSubsetID"),
                                Name = d.Field<string>("Name"),

                            }).ToList<RequestSubset>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSubset.GetRequestSubsetListSearch");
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
        /// Inserts or updates the specified RequestSubset
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestSubset", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("RequestSubsetIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestSubsetIDOut"].Value != DBNull.Value)
                    {
                        RequestSubsetID = (int)sqlManager.CurrentCommand.Parameters["RequestSubsetIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSubset.AddUpdateRequestSubset");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestSubset
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestSubset", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSubset.DeleteRequestSubset");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}