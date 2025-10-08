using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Response.BulkFile;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetTax : EntityBase
    {
        #region Properties
        public string IncomeTaxNumber { get; set; }
        public string VATNumber { get; set; }
        public string PAYENumber { get; set; }
        public bool IsValidCertificate { get; set; }
        public DateTime TaxClearanceCertificateExpiryDate { get; set; }
        public bool IsRegistered { get; set; }
        public string LastVerificationDate { get; set; }
        public string ValidationResponse { get; set; }
        public bool IsActive { get; set; }
        public string CreatedDate { get; set; }
        public string EditDate { get; set; }
        public bool IsVATVendor { get; set; }
        public string Field1 { get; set; } // Placeholder property
        public string Field2 { get; set; } // Placeholder property
        public string Field3 { get; set; } // Placeholder property
        #endregion


        public SubsetTax GetBulkFileSubsetTax(String MasterSupplierNumber)
        {
            SubsetTax response = new SubsetTax();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetTax", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    response.IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    response.VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    response.PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    response.TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    response.IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    response.IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    response.LastVerificationDate = dt.GetDataCellValue(0, "LastVerificationDate");
                    response.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    response.CreatedDate = dt.GetDataCellValue(0, "CreatedDate");
                    response.EditDate = dt.GetDataCellValue(0, "EditDate");
                    response.ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse"); 

                    response.IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                    response.Field1 = dt.GetDataCellValue(0, "Field1");
                    response.Field2 = dt.GetDataCellValue(0, "Field2");
                    response.Field3 = dt.GetDataCellValue(0, "Field3"); 
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetDetailsSIbySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }
 
    }
}
