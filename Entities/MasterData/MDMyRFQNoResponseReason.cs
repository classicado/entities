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
    public class MDMyRFQNoResponseReason : EntityBase
    {
        #region Properties

        public int ReasonID { get; set; }
        public string Reason { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDMyRFQNoResponseReason> GetList()
        {
            List<MDMyRFQNoResponseReason> list = new List<MDMyRFQNoResponseReason>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMyRFQNoResponseReasonsList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDMyRFQNoResponseReason
                            {
                                ReasonID = d.Field<int>("ReasonID"),
                                Reason = d.Field<string>("Reason")
                            }).ToList<MDMyRFQNoResponseReason>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQCancellationReasons.GetMDMyRFQNoResponseReasonsList");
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

