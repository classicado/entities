using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDCommodityFamily : EntityBase
    {
        #region Properties
        
        public int CommodityFamilyID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string SegmentCode { get; set; }
        public string SegmentName { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select

        public List<MDCommodityFamily> GetCommodityFamilies(int segmentId)
        {
            var list = new List<MDCommodityFamily>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityFamilies", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SegmentID", SqlDbType.Int, segmentId)

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCommodityFamily
                            {
                                CommodityFamilyID = d.Field<int>("CommodityFamilyID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                SegmentCode = d.Field<string>("SegmentCode"),
                                SegmentName = d.Field<string>("SegmentName"),
                            }).ToList<MDCommodityFamily>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommodityFamily.GetCommodityFamilies");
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