using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierOrders : EntityBase
    {
        #region Properties
        public int SupplierUserID { get; set; }
        public int MasterSupplierOrderID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string OrderNumber { get; set; }
        public int OrderStatusID { get; set; }
        public int GovernmentTypeID { get; set; }
        public string Name { get; set; }
        public string EnquiryName { get; set; }
        public string EnquiryTelephone { get; set; }
        public string DeliveryDecription { get; set; }
        public string DeliveryAddressStreet { get; set; }
        public string DeliveryAddressSuburb { get; set; }
        public string DeliveryAddressCity { get; set; }
        public string DeliveryAddressProvince { get; set; }
        public string DeliveryAddressCountry { get; set; }
        public string DeliveryAddressPostalCode { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime ExpectedDeliveryDate { get; set; }
        public decimal TotalOrderAmount { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditedDated { get; set; }
        public int SourceSystemID { get; set; }
        #endregion


        #region Select Methods

        /// <summary>
        /// Selects a list of all user supplier orders
        /// </summary>
        /// <returns></returns>
        /// 
        public List<SupplierOrders> GetOrdersList()
        {
            List<SupplierOrders> list = new List<SupplierOrders>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierOrdersList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierUserID", SqlDbType.Int, SupplierUserID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierOrders
                            {
                                SupplierUserID = d.Field<int>("UserID"),
                                MasterSupplierOrderID = d.Field<int>("MasterSupplierOrderID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                OrderNumber = d.Field<string>("OrderNumber"),
                                OrderStatusID = d.Field<int>("OrderStatusID"),
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                Name = d.Field<string>("Name"),
                                EnquiryName = d.Field<string>("EnquiryName"),
                                EnquiryTelephone = d.Field<string>("EnquiryTelephone"),
                                DeliveryDecription = d.Field<string>("DeliveryDecription"),
                                DeliveryAddressStreet = d.Field<string>("DeliveryAddressStreet"),
                                DeliveryAddressSuburb = d.Field<string>("DeliveryAddressSuburb"),
                                DeliveryAddressCity = d.Field<string>("DeliveryAddressCity"),
                                DeliveryAddressProvince = d.Field<string>("DeliveryAddressProvince"),
                                DeliveryAddressCountry = d.Field<string>("DeliveryAddressCountry"),
                                DeliveryAddressPostalCode = d.Field<string>("DeliveryAddressPostalCode"),
                                OrderDate = d.Field<DateTime>("OrderDate"),
                                ExpectedDeliveryDate = d.Field<DateTime>("ExpectedDeliveryDate"),
                                TotalOrderAmount = d.Field<decimal>("TotalOrderAmount"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierOrders.GetOrdersList");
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
