using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
  
    public class MDMyRFQStatus : EntityBase
    {
        #region Properties

        public int MDMyRFQStatusID { get; set; }
        public int MDRFQItemDetailQuotationStatusID { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDMyRFQStatus> GetList()
        {
            List<MDMyRFQStatus> list = new List<MDMyRFQStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMyRFQStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDMyRFQStatus
                            {
                                MDMyRFQStatusID = d.Field<int>("MDMyRFQStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDMyRFQStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMyRFQStatus.GetMDMyRFQStatusList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDMyRFQStatus> GetQuotationStatusList()
        {
            List<MDMyRFQStatus> list = new List<MDMyRFQStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMyRFQQuotationStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDMyRFQStatus
                            {
                                MDRFQItemDetailQuotationStatusID = d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDMyRFQStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMyRFQStatus.GetQuotationStatusList");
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
