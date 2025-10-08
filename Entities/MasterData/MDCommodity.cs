using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using System.Runtime.InteropServices;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Request;

namespace CentralSupplierDatabase.Entities
{
    public class MDCommodity : EntityBase
    {
        #region Properties

        public int ID { get; set; }
        public int CommodityID { get; set; }
        public int LocationID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string Parent { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string Type { get; set; }

        #endregion

        #region Select

        public List<MDCommodity> GetCommodities(int familyId, int requestCommodityID, bool returnAll)
        {
            var list = new List<MDCommodity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityMasterData", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("FamilyID", SqlDbType.Int, familyId),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, requestCommodityID),
                    SQL.SQLParameter("ReturnAll", SqlDbType.Bit, returnAll)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCommodity
                            {
                                CommodityID = d.Field<int>("ID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                Parent = d.Field<string>("Parent"),
                                Type = d.Field<string>("Type"),
                            }).ToList<MDCommodity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommodity.GetCommodities");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDCommodity> GetLocations(int districtId)
        {
            var list = new List<MDCommodity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityLocationMasterData", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, districtId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCommodity
                            {
                                LocationID = d.Field<int>("ID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                Parent = d.Field<string>("Parent"),
                                Type = d.Field<string>("Type"),
                            }).ToList<MDCommodity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommodity.GetLocations");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<ParentCommodityData> GetParentList(string CommoditySearchPhrase)
        {
            var list = new List<ParentCommodityData>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetParentCommodity", CommandType.StoredProcedure, new List<SqlParameter> {
                     SQL.SQLParameter("CommoditySearchPhrase", SqlDbType.VarChar, CommoditySearchPhrase)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ParentCommodityData
                            {
                                CommodityId = d.Field<int>("ID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommodity.GetParentCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<UnitMeasureResponceData> GetUnitMeasureList()
        {
            var list = new List<UnitMeasureResponceData>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMDUnitMeasure", CommandType.StoredProcedure, new List<SqlParameter> { });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UnitMeasureResponceData
                            {
                                MDUnitMeasureId = d.Field<int>("MDUnitMeasureId"),
                                Description = d.Field<string>("Description"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDUnitMeasure.GetMDUnitMeasure");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<ParentCommodityData> GetChildList(string parentCode, string CommoditySearchPhrase)
        {
            var list = new List<ParentCommodityData>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetChildsCommodity", CommandType.StoredProcedure, new List<SqlParameter> {
                     SQL.SQLParameter("ParentCode", SqlDbType.VarChar, parentCode),
                     SQL.SQLParameter("CommoditySearchPhrase", SqlDbType.VarChar, CommoditySearchPhrase)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ParentCommodityData
                            {
                                CommodityId = d.Field<int>("ID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommodity.GetChildsCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion  
    }
}
