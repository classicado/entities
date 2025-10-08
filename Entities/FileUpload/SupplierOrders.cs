using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class SupplierOrders : EntityBase
    {
        #region Properties

        public int SupplierOrderID { get; set; }
        public int MDGovernmentTypeID { get; set; }
        public string BusinessKey { get; set; }
        public string CSDSupplierNumber { get; set; }
        public string OrderNumber { get; set; }
        public string DeliveryAddress { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime ExpectedDeliveryDate { get; set; }
        public decimal TotalOrderAmount { get; set; }
        public int MDOrderStatusID { get; set; }
        public string PublicOrderUrl { get; set; }
        public bool RecordExsists { get; set; }

        #endregion

        public SupplierOrders()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified SupplierOrders
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrderDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrderID", SqlDbType.Int, SupplierOrderID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    SupplierOrderID = dt.GetDataCellValue(0, "SupplierOrderID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    BusinessKey = dt.GetDataCellValue(0, "BusinessKey");
                    CSDSupplierNumber = dt.GetDataCellValue(0, "CSDSupplierNumber");
                    OrderNumber = dt.GetDataCellValue(0, "OrderNumber");
                    DeliveryAddress = dt.GetDataCellValue(0, "DeliveryAddress");
                    OrderDate = dt.GetDataCellValue(0, "OrderDate").ToDateTime();
                    ExpectedDeliveryDate = dt.GetDataCellValue(0, "ExpectedDeliveryDate").ToDateTime();
                    TotalOrderAmount = decimal.Parse(dt.GetDataCellValue(0, "TotalOrderAmount"));
                    MDOrderStatusID = dt.GetDataCellValue(0, "MDOrderStatusID").ToInt32();
                    PublicOrderUrl = dt.GetDataCellValue(0, "PublicOrderUrl");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrders.SelectSupplierOrdersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specified SupplierOrders
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByBusinessKey()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrderDetailsByBusinessKey", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BusinessKey", SqlDbType.VarChar, BusinessKey),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    SupplierOrderID = dt.GetDataCellValue(0, "SupplierOrderID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    BusinessKey = dt.GetDataCellValue(0, "BusinessKey");
                    CSDSupplierNumber = dt.GetDataCellValue(0, "CSDSupplierNumber");
                    OrderNumber = dt.GetDataCellValue(0, "OrderNumber");
                    DeliveryAddress = dt.GetDataCellValue(0, "DeliveryAddress");
                    OrderDate = dt.GetDataCellValue(0, "OrderDate").ToDateTime();
                    ExpectedDeliveryDate = dt.GetDataCellValue(0, "ExpectedDeliveryDate").ToDateTime();
                    TotalOrderAmount = decimal.Parse(dt.GetDataCellValue(0, "TotalOrderAmount"));
                    MDOrderStatusID = dt.GetDataCellValue(0, "MDOrderStatusID").ToInt32();
                    PublicOrderUrl = dt.GetDataCellValue(0, "PublicOrderUrl");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrders.SelectSupplierOrdersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierOrders for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierOrders> GetListSearch(string searchValue)
        {
            List<SupplierOrders> list = new List<SupplierOrders>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierOrders
                            {
                                BusinessKey = d.Field<string>("BusinessKey"),
                                CSDSupplierNumber = d.Field<string>("CSDSupplierNumber"),
                                DeliveryAddress = d.Field<string>("DeliveryAddress"),
                                ExpectedDeliveryDate = d.Field<DateTime>("ExpectedDeliveryDate"),
                                MDGovernmentTypeID = d.Field<int>("MDGovernmentTypeID"),
                                MDOrderStatusID = d.Field<int>("MDOrderStatusID"),
                                OrderDate = d.Field<DateTime>("OrderDate"),
                                OrderNumber = d.Field<string>("OrderNumber"),
                                SupplierOrderID = d.Field<int>("SupplierOrderID"),
                                TotalOrderAmount = d.Field<decimal>("TotalOrderAmount"),
                                PublicOrderUrl = d.Field<string>("PublicOrderUrl"),
                            }).ToList<SupplierOrders>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrders.SelectSupplierOrdersListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SupplierOrders
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierOrder", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierOrderID", SqlDbType.Int, SupplierOrderID),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("BusinessKey", SqlDbType.VarChar, BusinessKey),
                    SQL.SQLParameter("CSDSupplierNumber", SqlDbType.VarChar, CSDSupplierNumber),
                    SQL.SQLParameter("OrderNumber", SqlDbType.VarChar, OrderNumber),
                    SQL.SQLParameter("DeliveryAddress", SqlDbType.VarChar, DeliveryAddress),
                    SQL.SQLParameter("OrderDate", SqlDbType.DateTime, OrderDate),
                    SQL.SQLParameter("ExpectedDeliveryDate", SqlDbType.DateTime, ExpectedDeliveryDate),
                    SQL.SQLParameter("TotalOrderAmount", SqlDbType.Money, TotalOrderAmount),
                    SQL.SQLParameter("MDOrderStatusID", SqlDbType.Int, MDOrderStatusID),
                    SQL.SQLParameter("SupplierOrderIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("PublicOrderUrl", SqlDbType.VarChar, PublicOrderUrl),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SupplierOrderIDOut"].Value != DBNull.Value)
                    {
                        SupplierOrderID = (int)sqlManager.CurrentCommand.Parameters["SupplierOrderIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrders.InsertUpdateSupplierOrders");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}