using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierIdentification : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestSupplierDetailID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierIdentification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierIdentificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, RequestSupplierDetailID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestSupplierDetailID = dt.GetDataCellValue(0, "RequestSupplierDetailID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierIdentification.GetLinkRequestSupplierIdentificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierIdentification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierIdentification> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierIdentification> list = new List<LinkRequestSupplierIdentification>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierIdentificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplierIdentification
							{
								RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestSupplierDetailID = d.Field<int>("RequestSupplierDetailID"),
								
							}).ToList<LinkRequestSupplierIdentification>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierIdentification.GetLinkRequestSupplierIdentificationListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierIdentification
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, RequestSupplierDetailID)
    				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierIdentification.AddUpdateLinkRequestSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierIdentification
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, RequestSupplierDetailID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierIdentification.DeleteLinkRequestSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}