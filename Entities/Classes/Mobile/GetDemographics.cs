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
    public class GetDemographics: EntityBase
    {
        #region Properties
        public int Youth { get; set; }
        public int Military { get; set; }
        public int Disabled { get; set; }
        #endregion

        #region Select Method
        public List<GetDemographics> GetDemographicsList()
        {
            List<GetDemographics> DemographicsList = new List<GetDemographics>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetDemographics", CommandType.StoredProcedure, new List<SqlParameter>());

                if(dt.Rows.Count > 0)
                {
                    DemographicsList = (
                                        from d in dt.AsEnumerable()
                                        select new GetDemographics
                                        {
                                            Youth = d.Field<int>("Youth"),
                                            Military = d.Field<int>("Military"),
                                            Disabled = d.Field<int>("Disabled")
                                        }).ToList<GetDemographics>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GetDemographics.GetDemographicsList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return DemographicsList;
        }
        #endregion
    }
}
