using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestBBBEEDetails : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestBBBEEDetailsID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestBBBEEDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestBBBEEDetailsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBBBEEDetails.SelectLinkRequestBBBEEDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestBBBEEDetails for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestBBBEEDetails> GetListSearch(string searchValue)
        {
            List<LinkRequestBBBEEDetails> list = new List<LinkRequestBBBEEDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestBBBEEDetailsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestBBBEEDetails
                            {
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestBBBEEDetailsID = d.Field<int>("RequestBBBEEDetailsID"),
                                
                            }).ToList<LinkRequestBBBEEDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBBBEEDetails.SelectLinkRequestBBBEEDetailsListSearch");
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
        /// Inserts or updates the specified LinkRequestBBBEEDetails
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBBBEEDetails.InsertUpdateLinkRequestBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestBBBEEDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestBBBEEDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBBBEEDetails.DeleteLinkRequestBBBEEDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}