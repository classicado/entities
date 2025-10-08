using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplier : EntityBase
    {
        #region Properties

        public int RequestID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplier
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplier.GetLinkRequestSupplierDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplier RequestID and RequestSupplierIdentificationID
        /// </summary>
        /// <returns></returns>
        public void GetRequestSupplierIdentificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierDetailsByIDs", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplier.GetLinkRequestSupplierDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplier for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplier> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplier> list = new List<LinkRequestSupplier>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplier
							{
								RequestID = d.Field<int>("RequestID"),
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
								
							}).ToList<LinkRequestSupplier>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplier.GetLinkRequestSupplierListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplier
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplier", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplier.AddUpdateLinkRequestSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplier
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplier.DeleteLinkRequestSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}