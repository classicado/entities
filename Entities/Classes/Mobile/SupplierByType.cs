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
    public class SupplierByType: EntityBase
    {
        #region Properties
        public string SupplierClassification { get; set; }
        public int Number { get; set; }
        #endregion

        #region Select Methods

        public List<SupplierByType> GetSupplierTypeList()
        {
            List<SupplierByType> SupplierTypeList = new List<SupplierByType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetSupplierByType", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    SupplierTypeList = (from d in dt.AsEnumerable()
                                           select new SupplierByType
                                           {
                                               SupplierClassification = d.Field<string>("SupplierClassification"),
                                               Number = d.Field<int>("Number"),
                                           }).ToList<SupplierByType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierByType.GetSupplierTypeList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return SupplierTypeList;
        }

        #endregion
    }
}
