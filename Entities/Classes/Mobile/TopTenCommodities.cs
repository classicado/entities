using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Classes.Mobile
{
    public class TopTenCommodities: EntityBase
    {
        #region Properties
        public string  FamilyName { get; set; }
        public int Number { get; set; }
        #endregion

        #region Select Methods

        public List<TopTenCommodities> GetTopTenCommoditiesList()
        {
            List<TopTenCommodities> GetTopTenCommodities = new List<TopTenCommodities>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetTopTenCommodities", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    GetTopTenCommodities = (from d in dt.AsEnumerable()
                                           select new TopTenCommodities
                                           {
                                               FamilyName = d.Field<string>("FamilyName"),
                                               Number = d.Field<int>("Number"),
                                           }).ToList<TopTenCommodities>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TopTenCommodities.GetBBBEEBlackOwnedList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return GetTopTenCommodities;
        }

        #endregion
    }
}
