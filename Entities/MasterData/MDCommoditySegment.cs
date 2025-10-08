using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDCommoditySegment : EntityBase
    {
        #region Properties

        public int CommoditySegmentID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select

        public List<MDCommoditySegment> GetCommoditySegments()
        {
            var list = new List<MDCommoditySegment>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommoditySegments", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCommoditySegment
                            {
                                CommoditySegmentID = d.Field<int>("CommoditySegmentID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDCommoditySegment>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCommoditySegment.GetCommoditySegments");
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