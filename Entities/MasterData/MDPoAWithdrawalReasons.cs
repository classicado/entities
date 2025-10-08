using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDPoAWithdrawalReasons : EntityBase
    {
        #region Properties

        public int MDPoAWithdrawalReasonID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        /// <summary>
        /// Selects a list of all MDPoAWithdrawalReasons
        /// </summary>
        /// <returns></returns>
        public List<MDPoAWithdrawalReasons> GetList()
        {
            List<MDPoAWithdrawalReasons> list = new List<MDPoAWithdrawalReasons>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDPoAWithdrawalReasonsList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDPoAWithdrawalReasons
                            {
                                MDPoAWithdrawalReasonID = d.Field<int>("MDPoAWithdrawalReasonID"),
                                Name = d.Field<string>("Name")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GetMDPoAWithdrawalReasons.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
