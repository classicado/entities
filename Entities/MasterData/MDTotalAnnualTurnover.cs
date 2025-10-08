using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDTotalAnnualTurnover : EntityBase
    {
        #region Properties

        public int TotalAnnualTurnoverID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDBBBEEIRBARegisteredAuditors for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDTotalAnnualTurnover> GetData()
        {
            List<MDTotalAnnualTurnover> list = new List<MDTotalAnnualTurnover>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDTotalAnnualTurnoverDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDTotalAnnualTurnover
                            {
                                TotalAnnualTurnoverID = d.Field<int>("TotalAnnualTurnoverID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate")
                            }).ToList<MDTotalAnnualTurnover>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDTotalAnnualTurnover.GetListSearch");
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