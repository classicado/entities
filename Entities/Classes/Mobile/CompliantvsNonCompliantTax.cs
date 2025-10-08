using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Classes.Mobile
{
    public class CompliantvsNonCompliantTax: EntityBase
    {
        #region Properties
        public int ProvinceID { get; set; }
        public string Province { get; set; }        
        public int Compliant { get; set; }
        public int NonCompliant { get; set; }

        #endregion

        #region Select Method
        public List<CompliantvsNonCompliantTax> GetTaxComplianceList()
        {
            List<CompliantvsNonCompliantTax> TaxList = new List<CompliantvsNonCompliantTax>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBCompliantvsNonCompliantTax", CommandType.StoredProcedure, new List<SqlParameter>());
            
                if(dt.Rows.Count > 0)
                {
                    TaxList = (from d in dt.AsEnumerable()
                            select new CompliantvsNonCompliantTax
                            {
                                ProvinceID = d.Field<int>("ProvinceID"),
                                Province = d.Field<string>("Province"),
                                Compliant = d.Field<int>("Compliant"),
                                NonCompliant = d.Field<int>("NonCompliant"),
                            }).ToList<CompliantvsNonCompliantTax>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CompliantvsNonCompliantTax.GetTaxComplianceList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return TaxList;
        }
        #endregion
    }
}
