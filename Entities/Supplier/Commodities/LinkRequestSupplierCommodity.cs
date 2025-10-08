using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierCommodity : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int RequestCommodityID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierCommodity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierCommodityDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierCommodity.SelectLinkRequestSupplierCommodityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierCommodity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierCommodity> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierCommodity> list = new List<LinkRequestSupplierCommodity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierCommodityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierCommodity
                            {
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                RequestCommodityID = d.Field<int>("RequestCommodityID"),

                            }).ToList<LinkRequestSupplierCommodity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierCommodity.SelectLinkRequestSupplierCommodityListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierCommodity
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierCommodity.InsertUpdateLinkRequestSupplierCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierCommodity
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierCommodity.DeleteLinkRequestSupplierCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}