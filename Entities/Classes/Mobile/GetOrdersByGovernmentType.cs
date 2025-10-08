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
    public class GetOrdersByGovernmentType : EntityBase
    {
        #region Properties
        public int MasterSupplierIdentificationID { get; set; }
        public int SupplierUserID { get; set; }
        public string OrderNumber { get; set; }
        public string Name { get; set; }
        public decimal TotalOrderAmount { get; set; }
        #endregion

        #region Get Method
        public List<GetOrdersByGovernmentType> GetOrdersByGovernment()
        {
            List<GetOrdersByGovernmentType> orderList = new List<GetOrdersByGovernmentType>();

           try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierOrdersList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierUserID", SqlDbType.Int, SupplierUserID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    orderList = (from d in dt.AsEnumerable()
                            select new GetOrdersByGovernmentType
                            {
                                OrderNumber = d.Field<string>("OrderNumber"),
                                Name = d.Field<string>("Name"),
                                TotalOrderAmount = d.Field<decimal>("TotalOrderAmount"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GetOrdersByGovernmentType.GetOrdersByGovernment");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return orderList;
        }  
        #endregion
       
    }
}
