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
    public class GetLeastTopTencommodities: EntityBase
    {
        #region Properties
        public string FamilyName { get; set; }
        public int Number { get; set; }
        #endregion

        #region Select Methods

        public List<GetLeastTopTencommodities> GetLeastTopTenCommoditiesList()
        {
            List<GetLeastTopTencommodities> GeLeasttTopTenCommodities = new List<GetLeastTopTencommodities>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetLeastTopTencommodities", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    GeLeasttTopTenCommodities = (from d in dt.AsEnumerable()
                                            select new GetLeastTopTencommodities
                                            {
                                                FamilyName = d.Field<string>("FamilyName"),
                                                Number = d.Field<int>("Number"),
                                            }).ToList<GetLeastTopTencommodities>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GetLeastTopTencommodities.GetLeastTopTenCommoditiesList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return GeLeasttTopTenCommodities;
        }

        #endregion
    }
}
