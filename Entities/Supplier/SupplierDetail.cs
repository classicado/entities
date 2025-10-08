using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierDetail : EntityBase
    {
        #region Properties

        public string SupplierNumber { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierRegistrationSecurityNumber { get; set; }
        public DateTime? EditDate { get; set; }

        #endregion

        #region Select Methods

        public void GetMasterIdBySupplierNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterIdBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierRegistrationSecurityNumber = dt.GetDataCellValue(0, "SupplierRegistrationSecurityNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierDetail.GetMasterIdBySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void GetSupplierModifiedDateBySupplierNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierEditDateBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                } else
                {
                    EditDate = null;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierDetail.GetSupplierEditDateBySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}
