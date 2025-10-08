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
    public class UsageReportEmail : EntityBase
    {
        public string EmailAddress { get; set; }

        public UsageReportEmail()
        {
            sqlManager = new SqlDataManager("DBConnectionRS", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        public List<UsageReportEmail> GetEmailAddressList(List<string> supplierNumbers, int governmentTypeID)
        {
            List<UsageReportEmail> list = new List<UsageReportEmail>();

            try
            {
                string supplierNumberConcat = (supplierNumbers != null && supplierNumbers.Count > 0) ? supplierNumbers.Aggregate((a, b) => a + "," + b) : "";

                DataTable dt = sqlManager.ExcecuteDataTable("RPTGetUsageReportEmailAddressList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumbers", SqlDbType.VarChar, supplierNumberConcat),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UsageReportEmail
                            {
                                EmailAddress = d.Field<string>("EmailAddress"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UsageReportEmail.GetEmailAddressList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
