using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class MDRFQStatus : EntityBase
    {
        #region Properties

        public int MDRFQStatusID { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRFQStatus> GetList()
        {
            List<MDRFQStatus> list = new List<MDRFQStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQStatusList", CommandType.StoredProcedure, new List<SqlParameter>() {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRFQStatus
                            {
                                MDRFQStatusID = d.Field<int>("MDRFQStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDRFQStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQStatus.GetMDRFQStatusList");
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
