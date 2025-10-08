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
    public class BulkFileFullSupplierRecordXML : EntityBase
    {
        #region Properties
        public string SupplierRecord { get; set; } 
        #endregion


        public BulkFileFullSupplierRecordXML GetBulkFileFullSupplierRecordXML(String SupplierNumber)
        {
            BulkFileFullSupplierRecordXML response = new BulkFileFullSupplierRecordXML();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSuppliersXMLrecord", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    response.SupplierRecord = dt.GetDataCellValue(0, "COL_XML"); 
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileFullSupplierRecordXML.GetBulkFileFullSupplierRecordXML");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }
 
    }
}
