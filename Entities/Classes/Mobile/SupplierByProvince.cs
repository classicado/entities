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
    public class SupplierByProvince : EntityBase
    {
        #region Properties
        public int ProvinceID { get; set; }
        public string Province { get; set; }
        public int Suppliers { get; set; }
        #endregion

        #region Select Methods
        public List<SupplierByProvince> GetSupplierByProvinceList()
        {
            List<SupplierByProvince> SupplierByProvinceList = new List<SupplierByProvince>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetSuppliersByProvince", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    SupplierByProvinceList = (from d in dt.AsEnumerable()
                                           select new SupplierByProvince
                                           {
                                               ProvinceID = d.Field<int>("ProvinceID"),
                                               Province = d.Field<string>("Province"),
                                               Suppliers = d.Field<int>("Suppliers"),
                                           }).ToList<SupplierByProvince>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierByProvince.GetSupplierByProvinceList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return SupplierByProvinceList;
        }
        #endregion
    }
}
