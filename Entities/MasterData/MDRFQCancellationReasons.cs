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
    public class MDRFQCancellationReasons : EntityBase
    {
        #region Properties

        public int MDRFQCancellationReasonID { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRFQCancellationReasons> GetList()
        {
            List<MDRFQCancellationReasons> list = new List<MDRFQCancellationReasons>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQCancellationReasonsList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRFQCancellationReasons
                            {
                                MDRFQCancellationReasonID = d.Field<int>("MDRFQCancellationReasonID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDRFQCancellationReasons>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQCancellationReasons.GetMDRFQCancellationReasonsList");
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
