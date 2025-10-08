using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class RequestOrder : EntityBase
    {
        #region Properties
         
         
        public string OoSLegalName { get; set; }
        public string OrderStatus { get; set; }
        public string SoruceSystem { get; set; }
        public string OrderAmount { get; set; }
        public DateTime OrderDate { get; set; }
         
        #endregion

        #region Select Methods


        public SupplierDetailsOrderV2 GetOrderDetailsBySupplierNumberV2(string MasterSupplierNumber, string OrderNumber)
        {
            SupplierDetailsOrderV2 response = new SupplierDetailsOrderV2();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailsOrderV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber),
                    SQL.SQLParameter("OrderNumber", SqlDbType.VarChar, OrderNumber),
                });

                if (dt.Rows.Count > 0)
                { 
                    response.OoSLegalName = dt.GetDataCellValue(0, "LegalName");
                    response.OrderStatus = dt.GetDataCellValue(0, "OrderStatus");
                   // response.SoruceSystem = dt.GetDataCellValue(0, "SoruceSystem");
                    response.OrderAmount = dt.GetDataCellValue(0, "TotalOrderAmount");
                    response.OrderDate = dt.GetDataCellValue(0, "OrderDate").ToDateTime();
                }
                else
                {
                    error.IsError = true;
                    error.Message = "There are no matching orders found with the Supplier Number "+ MasterSupplierNumber + " and Order Number "+ OrderNumber + " combination given.";
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOrder.GetOrderDetailsBySupplierNumberV2");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }

        #endregion
    }
}