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
    public class MasterSupplierOldestVerification : EntityBase
    {
        #region Properties

        public string SupplierNumber { get; set; }
        public bool VerifyCIPCEnt { get; set; }
        public bool VerifyCIPCDir { get; set; }
        public bool VerifyGovEmployee { get; set; }
        public bool VerifyDHA { get; set; }
        public bool VerifyRestrictedSupp { get; set; }
        public bool VerifyTax { get; set; }
        public bool VerifyBank { get; set; }
        public bool VerifyOoS { get; set; }
        public bool VerifyAccreditations { get; set; }
        public bool VerifyCIPCBBBEEDetails { get; set; }
        public int ReportReverifyHours { get; set; }
        public bool ShouldReVerify { get; set; }
        public bool VerifyPSA { get; set; }

        #endregion

        #region Select Methods
        /// <summary>
        /// Generate the Supplier Number for business use
        /// <returns>SupplierNumber</returns>
        public void GetMasterSupplierOldestVerificationDate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("GetMasterSupplierOldestVerificationDate", CommandType.StoredProcedure, new List<SqlParameter>()
                     {
                        SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                        SQL.SQLParameter("VerifyCIPCEnt", SqlDbType.Bit, VerifyCIPCEnt),
                        SQL.SQLParameter("VerifyCIPCDir", SqlDbType.Bit, VerifyCIPCDir),
                        SQL.SQLParameter("VerifyGovEmployee", SqlDbType.Bit, VerifyGovEmployee),
                        SQL.SQLParameter("VerifyDHA", SqlDbType.Bit, VerifyDHA),
                        SQL.SQLParameter("VerifyRestrictedSupp", SqlDbType.Bit, VerifyRestrictedSupp),
                        SQL.SQLParameter("VerifyTax", SqlDbType.Bit, VerifyTax),
                        SQL.SQLParameter("VerifyBank", SqlDbType.Bit, VerifyBank),
                        SQL.SQLParameter("VerifyOoS", SqlDbType.Bit, VerifyOoS),
                        SQL.SQLParameter("VerifyAccreditations", SqlDbType.Bit, VerifyAccreditations),
                        SQL.SQLParameter("VerifyCIPCBBBEEDetails", SqlDbType.Bit, VerifyCIPCBBBEEDetails),
                        SQL.SQLParameter("ReportReverifyHours", SqlDbType.Int, ReportReverifyHours),
                        SQL.SQLParameter("ShouldReVerify", SqlDbType.Bit, 1, ParameterDirection.Output)
                     });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["ShouldReVerify"].Value != DBNull.Value)
                    {
                        ShouldReVerify = (bool)sqlManager.CurrentCommand.Parameters["ShouldReVerify"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.MasterSupplierOldestVerification.GetMasterSupplierOldestVerificationDate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
