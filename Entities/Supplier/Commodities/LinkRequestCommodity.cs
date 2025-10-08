using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestCommodity : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestCommodityID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestCommodity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestCommodityDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestCommodity.SelectLinkRequestCommodityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestCommodity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestCommodity> GetListSearch(string searchValue)
        {
            List<LinkRequestCommodity> list = new List<LinkRequestCommodity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestCommodityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestCommodity
                            {
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestCommodityID = d.Field<int>("RequestCommodityID"),

                            }).ToList<LinkRequestCommodity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestCommodity.SelectLinkRequestCommodityListSearch");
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
        /// Inserts or updates the specified LinkRequestCommodity
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestCommodity.InsertUpdateLinkRequestCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestCommodity
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestCommodity.DeleteLinkRequestCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}