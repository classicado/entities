using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDPoAVerificationStatuses : EntityBase
    {
        #region Properties

        public int MDPoAVerificationStatusID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        /// <summary>
        /// Selects a list of all MDPoAVerificationStatus
        /// </summary>
        /// <returns></returns>
        public List<MDPoAVerificationStatuses> GetList()
        {
            List<MDPoAVerificationStatuses> list = new List<MDPoAVerificationStatuses>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDPoAVerificationStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDPoAVerificationStatuses
                            {
                                MDPoAVerificationStatusID = d.Field<int>("MDPoAVerificationStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPoAVerificationStatusList.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

    }
}
