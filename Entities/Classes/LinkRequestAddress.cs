using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestAddress : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int? RequestAddressID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
					RequestAddressID = dt.GetDataCellValue(0, "RequestAddressID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAddress.GetLinkRequestAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestAddress for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestAddress> GetListSearch(string searchValue)
        {
            List<LinkRequestAddress> list = new List<LinkRequestAddress>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestAddressListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestAddress
							{
								RequestDetailID = d.Field<int>("RequestDetailID"),
								RequestAddressID = d.Field<int>("RequestAddressID"),
								
							}).ToList<LinkRequestAddress>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAddress.GetLinkRequestAddressListSearch");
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
        /// Inserts or updates the specified LinkRequestAddress
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAddress.AddUpdateLinkRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestAddress
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAddress.DeleteLinkRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}