using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierNumberGenerate : EntityBase
    {
        #region Properties

        public string SupplierNumber { get; set; }
        public string SupplierRequestNumber { get; set; }

        #endregion

        #region Select Methods
        /// <summary>
        /// Generate the Supplier Number for business use
        /// <returns>SupplierNumber</returns>
        public void GetSupplierNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>()
                     { 
                        SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar,11, ParameterDirection.Output) 
                     });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["SupplierNumber"].Value != DBNull.Value)
                    {
                        SupplierNumber = (string)sqlManager.CurrentCommand.Parameters["SupplierNumber"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierNumber.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
