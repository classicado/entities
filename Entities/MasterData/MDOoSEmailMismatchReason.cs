using KooBoo.Framework;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDOoSEmailMismatchReason : EntityBase
    {
        #region Properties
        public int OoSEmailMismatchReasonID { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }
        #endregion

        #region Select
        public List<MDOoSEmailMismatchReason> GetList()
        {
            List<MDOoSEmailMismatchReason> list = new List<MDOoSEmailMismatchReason>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOoSEmailMismatchReasonList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDOoSEmailMismatchReason
                            {
                                OoSEmailMismatchReasonID = d.Field<int>("OoSEmailMismatchReasonID"),
                                Code = d.Field<string>("Code"),
                                Description = d.Field<string>("Description"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive")
                            }).ToList<MDOoSEmailMismatchReason>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvince.GetListCountryID");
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
