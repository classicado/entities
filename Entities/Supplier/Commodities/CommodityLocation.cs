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
    public class CommodityLocationEntity : EntityBase
    {
        #region Properties

        public Int64 RequestCommodityLocationID { get; set; }
        public Int64 MasterCommodityLocationID { get; set; }

        public int RequestCommodityID { get; set; }
        public int MasterCommodityID { get; set; }
        public int ProvinceID { get; set; }
        public string ProvinceName { get; set; }
        public int DistrictID { get; set; }
        public string DistrictName { get; set; }
        public int WardID { get; set; }
        public string WardCode { get; set; }
        public int MunicipalityCount { get; set; }
        public int CityCount { get; set; }
        public int SuburbCount { get; set; }
        public int WardCount { get; set; }
        public string WardNumber { get; set; }
        public string SuburbName { get; set; }
        public string SuburbCode { get; set; }
        public string CityName { get; set; }
        public string CityCode { get; set; }
        public bool CanDelete { get; set; }
        public string MunicipalityCode { get; set; }
        public string MunicipalityName { get; set; }
        public string DistrictCode { get; set; }
        public string ProvinceCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestCommodityLocation
        /// </summary>
        /// <returns></returns>
        public void SelectRequestCommodityLocationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityLocationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityLocationID", SqlDbType.BigInt, RequestCommodityLocationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestCommodityLocationID = Int64.Parse(dt.GetDataCellValue(0, "RequestCommodityLocationID"));
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();
                    WardID = dt.GetDataCellValue(0, "WardID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.SelectRequestCommodityLocationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestCommodityLocation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<CommodityLocationEntity> GetRequestCommodityLocationList()
        {
            List<CommodityLocationEntity> list = new List<CommodityLocationEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityLocationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityLocationEntity
                            {
                                RequestCommodityLocationID = d.Field<Int64>("RequestCommodityLocationID"),
                                RequestCommodityID = d.Field<int>("RequestCommodityID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID"),

                            }).ToList<CommodityLocationEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.SelectRequestCommodityLocationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<CommodityLocationEntity> GetCommodityLocationGroups()
        {
            List<CommodityLocationEntity> list = new List<CommodityLocationEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityLocationGroups", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityLocationEntity
                            {
                                ProvinceID = d.Field<int>("ProvinceID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                ProvinceName = d.Field<string>("ProvinceName"),
                                DistrictName = d.Field<string>("DistrictName"),
                                MunicipalityCount = d.Field<int>("MunicipalityCount"),
                                CityCount = d.Field<int>("CityCount"),
                                SuburbCount = d.Field<int>("SuburbCount"),
                                WardCount = d.Field<int>("WardCount"),
                                CanDelete = d.Field<bool>("CanDelete")
                            }).ToList<CommodityLocationEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.SelectRequestCommodityLocationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<CommodityLocationEntity> GetCommodityLocations()
        {
            List<CommodityLocationEntity> list = new List<CommodityLocationEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityLocations", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityLocationEntity
                            {
                                RequestCommodityLocationID = d.Field<Int64>("RequestCommodityLocationID"),
                                MasterCommodityLocationID = d.Field<Int64>("MasterCommodityLocationID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID")
                            }).ToList<CommodityLocationEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.SelectRequestCommodityLocationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<CommodityLocationEntity> GetCommodityLocationsByDistrict()
        {
            List<CommodityLocationEntity> list = new List<CommodityLocationEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityLocationsByDistrict", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityLocationEntity
                            {
                                RequestCommodityLocationID = d.Field<Int64>("RequestCommodityLocationID"),
                                MasterCommodityLocationID = d.Field<Int64>("MasterCommodityLocationID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID"),
                                WardCode = d.Field<string>("WardCode"),
                                WardNumber = d.Field<string>("WardNumber"),
                                SuburbName = d.Field<string>("SuburbName"),
                                SuburbCode = d.Field<string>("SuburbCode"),
                                CityName = d.Field<string>("CityName"),
                                CityCode = d.Field<string>("CityCode"),
                                MunicipalityCode = d.Field<string>("MunicipalityCode"),
                                MunicipalityName = d.Field<string>("MunicipalityName"),
                                DistrictCode = d.Field<string>("DistrictCode"),
                                DistrictName = d.Field<string>("DistrictName"),
                                ProvinceCode = d.Field<string>("ProvinceCode"),
                                ProvinceName = d.Field<string>("ProvinceName")
                            }).ToList<CommodityLocationEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.SelectRequestCommodityLocationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        /// <summary>
        /// Gets the supplier's address to be used as the default commodity location.
        /// </summary>
        /// <returns></returns>
        public CommodityLocationEntity GetCommodityDefaultLocation (int requestSupplierId, int masterSupplierId)
        {
            CommodityLocationEntity commodityLocation = new CommodityLocationEntity();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityDefaultLocation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierId),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, masterSupplierId),
                });

                if (dt.Rows.Count > 0)
                {
                    commodityLocation = (from d in dt.AsEnumerable()
                            select new CommodityLocationEntity
                            {
                                ProvinceID = d.Field<int>("ProvinceID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID"),
                                WardCode = d.Field<string>("WardCode"),
                            }).FirstOrDefault();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.GetCommodityDefaultLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return commodityLocation;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestCommodityLocation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCommodityLocation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityLocationID", SqlDbType.BigInt, RequestCommodityLocationID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("RequestCommodityLocationIDOUT", SqlDbType.BigInt, 8, ParameterDirection.Output),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void MoveMasterLocationsToRequest()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("MoveMasterLocationsToRequest", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityLocation.MoveMasterLocationsToRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestCommodityLocation
        /// </summary>
        public void DeleteRequestCommodityLocation()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodityLocation", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.DeleteRequestCommodityLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void RemoveLocationsByDistrict()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("RemoveRequestCommodityLocationByDistrict", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityLocation.DeleteRequestCommodityLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

    }
}