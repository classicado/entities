using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDPoAVerificationStatus : EntityBase
    {
        public int MDPoAVerificationStatusID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        /// <summary>
        /// Selects lists for MDPoAVerificationStatus
        /// </summary>
        /// <returns></returns>
        public List<MDPoAVerificationStatus> GetDetails()
        {
            List<MDPoAVerificationStatus> list = new List<MDPoAVerificationStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDPoAVerificationStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDPoAVerificationStatus
                            {
                                MDPoAVerificationStatusID = d.Field<int>("MDPoAVerificationStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDPoAVerificationStatus>();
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
