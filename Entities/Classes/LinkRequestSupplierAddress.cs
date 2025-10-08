using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierAddress : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int? RequestAddressID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
					RequestAddressID = dt.GetDataCellValue(0, "RequestAddressID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierAddress.GetLinkRequestSupplierAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierAddress for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierAddress> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierAddress> list = new List<LinkRequestSupplierAddress>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAddressListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplierAddress
							{
								RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
								RequestAddressID = d.Field<int>("RequestAddressID"),
								
							}).ToList<LinkRequestSupplierAddress>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierAddress.GetLinkRequestSupplierAddressListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierAddress
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierAddress", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierAddress.AddUpdateLinkRequestSupplierAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierAddress
        /// </summary>
        public void Delete()
        {
			try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierAddress.DeleteLinkRequestSupplierAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}