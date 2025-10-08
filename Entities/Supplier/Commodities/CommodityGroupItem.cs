using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.AccessControl;
using System.Text;
using System.Threading.Tasks;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Commodities
{
    public class CommodityGroupItemEntity : EntityBase
    {
        public Int64 RequestCommodityGroupItemID { get; set; }
        public Int64 MasterCommodityGroupItemID { get; set; }
        public int RequestCommodityGroupID { get; set; }
        public int CommodityID { get; set; }
        public string CommodityCode { get; set; }
        public string Name { get; set; }
        public string ClassName { get; set; }
        public string ClassCode { get; set; }
        public string FamilyName { get; set; }
        public string FamilyCode { get; set; }
        public string SegmentName { get; set; }
        public string SegmentCode { get; set; }
        public int MasterCommodityGroupID { get; set; }

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCommodityGroupItem", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityGroupItemID", SqlDbType.BigInt, RequestCommodityGroupItemID),
                    SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, RequestCommodityGroupID),
                    SQL.SQLParameter("CommodityID", SqlDbType.Int, CommodityID),
                    SQL.SQLParameter("RequestCommodityGroupItemIDOUT", SqlDbType.BigInt, 8, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityGroupItemIDOUT"].Value != DBNull.Value)
                    {
                        RequestCommodityGroupItemID = (Int64)sqlManager.CurrentCommand.Parameters["RequestCommodityGroupItemIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityGroup.InsertUpdateRequestCommodityGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<CommodityGroupItemEntity> GetCommodityGroupItems()
        {
            var list = new List<CommodityGroupItemEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityGroupItems", CommandType.StoredProcedure,
                    new List<SqlParameter>()
                    {
                        SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, RequestCommodityGroupID),
                        SQL.SQLParameter("MasterCommodityGroupID", SqlDbType.Int, MasterCommodityGroupID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityGroupItemEntity
                            {
                                RequestCommodityGroupItemID = d.Field<Int64>("RequestCommodityGroupItemID"),
                                MasterCommodityGroupItemID = d.Field<Int64>("MasterCommodityGroupItemID"),
                                CommodityID = d.Field<int>("CommodityID"),
                                CommodityCode = d.Field<string>("CommodityCode"),
                                Name = d.Field<string>("CommodityName"),
                                ClassName = d.Field<string>("CommodityClassName"),
                                ClassCode = d.Field<string>("CommodityClassCode"),
                                FamilyName = d.Field<string>("CommodityFamilyName"),
                                FamilyCode = d.Field<string>("CommodityFamilyCode"),
                                SegmentName = d.Field<string>("CommoditySegmentName"),
                                SegmentCode = d.Field<string>("CommoditySegmentCode"),
                            }).ToList<CommodityGroupItemEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.SelectRequestCommodityListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<string> GetCommodityGroupFamilies()
        {
            var list = new List<string>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityGroupFamilies", CommandType.StoredProcedure,
                    new List<SqlParameter>()
                    {
                        SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, RequestCommodityGroupID),
                        SQL.SQLParameter("MasterCommodityGroupID", SqlDbType.Int, MasterCommodityGroupID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable() select d.Field<int>("CommodityFamilyID").ToString()).ToList<string>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.SelectRequestCommodityListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
