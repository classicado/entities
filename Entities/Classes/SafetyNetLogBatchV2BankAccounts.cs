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
    public class SafetyNetLogBatchV2BankAccounts : EntityBase
    {
        #region Properties

        public int SafetyNetLogBatchV2BankAccountID { get; set; }
        public int SafetyNetLogBatchV2SupplierID { get; set; }
        public string Lineidentifier { get; set; }
        public int MasterBankID { get; set; }
        public string BankCode { get; set; }
        public string BranchName { get; set; }
        public string BankBranchNumber { get; set; }
        public string BankAccountType { get; set; }
        public string BankAccountNumber { get; set; }
        public string BankAccountStatus { get; set; }
        public string ReasonCode { get; set; }
        public bool Verified { get; set; }
        public bool Processed { get; set; }
        public string UtilityMessage { get; set; }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SafetyNetLogBatchV2Suppliers
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSafetyNetLogBatchV2BankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SafetyNetLogBatchV2BankAccountID", SqlDbType.Int, SafetyNetLogBatchV2BankAccountID),
                    SQL.SQLParameter("SafetyNetLogBatchV2SupplierID", SqlDbType.Int, SafetyNetLogBatchV2SupplierID),
                    SQL.SQLParameter("Lineidentifier", SqlDbType.VarChar, Lineidentifier),
                    SQL.SQLParameter("MasterBankID", SqlDbType.Int, MasterBankID),
                    SQL.SQLParameter("BankCode", SqlDbType.VarChar, BankCode),
                    SQL.SQLParameter("BranchName", SqlDbType.VarChar, BranchName),
                    SQL.SQLParameter("BankBranchNumber", SqlDbType.VarChar, BankBranchNumber),
                    SQL.SQLParameter("BankAccountType", SqlDbType.VarChar, BankAccountType),
                    SQL.SQLParameter("BankAccountNumber", SqlDbType.VarChar, BankAccountNumber),
                    SQL.SQLParameter("BankAccountStatus", SqlDbType.VarChar, BankAccountStatus),
                    SQL.SQLParameter("ReasonCode", SqlDbType.VarChar, ReasonCode),
                    SQL.SQLParameter("Verified", SqlDbType.Bit, Verified),
                    SQL.SQLParameter("Processed", SqlDbType.Bit, Processed),
                    SQL.SQLParameter("UtilityMessage", SqlDbType.VarChar, UtilityMessage),
                    SQL.SQLParameter("SafetyNetLogBatchV2BankAccountIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SafetyNetLogBatchV2BankAccountIDOut"].Value != DBNull.Value)
                    {
                        SafetyNetLogBatchV2BankAccountID = (int)sqlManager.CurrentCommand.Parameters["SafetyNetLogBatchV2BankAccountIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchV2BankAccounts.AddUpdateSafetyNetLogBatchV2BankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
