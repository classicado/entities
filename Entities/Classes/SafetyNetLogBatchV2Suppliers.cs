using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class SafetyNetLogBatchV2Suppliers : EntityBase
    {
        #region Properties

        public int SafetyNetLogBatchV2SupplierID { get; set; }
        public int LogID { get; set; }
        public string LineIdentifier { get; set; }
        public string SupplierNumber { get; set; }
        public string Group { get; set; }
        public string DepartmentCode { get; set; }
        public string Title { get; set; }
        public string Initials { get; set; }
        public string FirstName { get; set; }
        public string LastNameLegalName { get; set; }
        public string IDNumber { get; set; }
        public string VatNumber { get; set; }
        public string TaxNumber { get; set; }
        public string PhoneNumber { get; set; }
        public string CellNumber { get; set; }
        public string EmailAddress { get; set; }
        public string SupplierStatus { get; set; }
        public string ExportBatchNumber { get; set; }
        public string OoSNumber { get; set; }
        public string OoSType { get; set; }
        public string SupplierType { get; set; }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SafetyNetLogBatchV2Suppliers
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSafetyNetLogBatchV2Supplier", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SafetyNetLogBatchV2SupplierID", SqlDbType.Int, SafetyNetLogBatchV2SupplierID),
                    SQL.SQLParameter("LogID", SqlDbType.Int, LogID),
                    SQL.SQLParameter("LineIdentifier", SqlDbType.VarChar, LineIdentifier),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("Group", SqlDbType.VarChar, Group),
                    SQL.SQLParameter("DepartmentCode", SqlDbType.VarChar, DepartmentCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("Initials", SqlDbType.VarChar, Initials),
                    SQL.SQLParameter("FirstName", SqlDbType.VarChar, FirstName),
                    SQL.SQLParameter("LastNameLegalName", SqlDbType.VarChar, LastNameLegalName),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("VatNumber", SqlDbType.VarChar, VatNumber),
                    SQL.SQLParameter("TaxNumber", SqlDbType.VarChar, TaxNumber),
                    SQL.SQLParameter("PhoneNumber", SqlDbType.VarChar, PhoneNumber),
                    SQL.SQLParameter("CellNumber", SqlDbType.VarChar, CellNumber),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("SupplierStatus", SqlDbType.VarChar, SupplierStatus),
                    SQL.SQLParameter("ExportBatchNumber", SqlDbType.VarChar, ExportBatchNumber),
                    SQL.SQLParameter("OoSNumber", SqlDbType.VarChar, OoSNumber),
                    SQL.SQLParameter("OoSType", SqlDbType.VarChar, OoSType),
                    SQL.SQLParameter("SupplierType", SqlDbType.VarChar, SupplierType),
                    SQL.SQLParameter("SafetyNetLogBatchV2SupplierIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SafetyNetLogBatchV2SupplierIDOut"].Value != DBNull.Value)
                    {
                        SafetyNetLogBatchV2SupplierID = (int)sqlManager.CurrentCommand.Parameters["SafetyNetLogBatchV2SupplierIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchV2Suppliers.AddUpdateSafetyNetLogBatchV2Supplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
