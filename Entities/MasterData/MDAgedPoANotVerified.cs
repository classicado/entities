using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using static CentralSupplierDatabase.Models.Base.PublicEnums;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAgedPoANotVerified : EntityBase
    {
        #region Properties

        public int MDAgedPoANotVerifiedID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        /// <summary>
        /// Selects a list of all MDAgedPoANotVerified
        /// </summary>
        /// <returns></returns>
        public List<MDAgedPoANotVerified> GetList()
        {
            List<MDAgedPoANotVerified> list = new List<MDAgedPoANotVerified>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDPoAAgedNotValidatedList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAgedPoANotVerified
                            {
                                MDAgedPoANotVerifiedID = d.Field<int>("MDAgedPoANotVerifiedID"),
                                Name = d.Field<string>("Name")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPoAAgedNotValidatedList.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
