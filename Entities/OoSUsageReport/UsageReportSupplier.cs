using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.OoSUsageReport
{
    public class UsageReportSupplier : EntityBase
    {
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }

        public UsageReportSupplier()
        {
            sqlManager = new SqlDataManager("DBConnection1", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        public List<UsageReportSupplier> GetSupplierList(List<string> emailAddresses, int governmentTypeID, string searchValue)
        {
            List<UsageReportSupplier> list = new List<UsageReportSupplier>();

            try
            {
                string emailListConcat = (emailAddresses != null && emailAddresses.Count > 0) ? emailAddresses.Aggregate((a, b) => a + "," + b) : "";

                DataTable dt = sqlManager.ExcecuteDataTable("RPTGetUsageReportSupplierList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EmailAddresses", SqlDbType.VarChar, emailListConcat),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID),
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UsageReportSupplier
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UsageReportSupplier.GetSupplierList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
