using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class CommodityProvinceEntity : EntityBase
    {
        #region Properties

        public int RequestCommodityProvinceID { get; set; }
        public int MasterCommodityProvinceID { get; set; }
        public int RequestCommodityID { get; set; }
        public int MasterCommodityID { get; set; }
        public int ProvinceID { get; set; }
        public string ProvinceName { get; set; }
        public string ProvinceCode { get; set; }        

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestCommodityProvince
        /// </summary>
        /// <returns></returns>
        public void SelectRequestCommodityProvinceDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityProvinceDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityProvinceID", SqlDbType.Int, RequestCommodityProvinceID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestCommodityProvinceID = dt.GetDataCellValue(0, "RequestCommodityProvinceID").ToInt32();
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityProvince.SelectRequestCommodityProvinceDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestCommodityProvince for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<CommodityProvinceEntity> getProvinceList()
        {
            List<CommodityProvinceEntity> list = new List<CommodityProvinceEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityProvinces", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityProvinceEntity
                            {
                                RequestCommodityProvinceID = d.Field<int>("RequestCommodityProvinceID"),
                                MasterCommodityProvinceID = d.Field<int>("MasterCommodityProvinceID"),
                                ProvinceID = d.Field<int>("ProvinceID"),
                                ProvinceName = d.Field<string>("ProvinceName"),
                                ProvinceCode = d.Field<string>("ProvinceCode"),
                            }).ToList<CommodityProvinceEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityProvince.SelectRequestCommodityProvinceListSearch");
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
        /// Inserts or updates the specified RequestCommodityProvince
        /// </summary>
        public void AddUpdateRequestCommodityProvince()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCommodityProvince", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityProvinceID", SqlDbType.Int, RequestCommodityProvinceID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("RequestCommodityProvinceIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityProvince.InsertUpdateRequestCommodityProvince");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestCommodityProvince
        /// </summary>
        public void DeleteRequestCommodityProvinces()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodityProvinces", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityProvince.DeleteRequestCommodityProvince");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        public void MoveMasterProvincesToRequest()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("MoveMasterProvincesToRequest", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityLocation.MoveMasterProvincesToRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}