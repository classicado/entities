using KooBoo.Framework.Data;
using KooBoo.Framework;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class MasterBankAccountPriorityVerification: EntityBase
    {
        #region Properties

        public int MasterBankAccountPriorityVerificationID { get; set; }
        public int MasterBankAccountID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemNews
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBankAccountPriorityVerificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountPriorityVerificationID", SqlDbType.Int, MasterBankAccountPriorityVerificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterBankAccountPriorityVerificationID = dt.GetDataCellValue(0, "MasterBankAccountPriorityVerificationID").ToInt32();
                    MasterBankAccountID = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccountPriorityVerification.GetMasterBankAccountPriorityVerificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified table
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBankAccountPriorityVerification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBankAccountPriorityVerificationID", SqlDbType.Int, MasterBankAccountPriorityVerificationID),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID),
                    SQL.SQLParameter("MasterBankAccountPriorityVerificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterBankAccountPriorityVerificationIDOut"].Value != DBNull.Value)
                    {
                        MasterBankAccountPriorityVerificationID = (int)sqlManager.CurrentCommand.Parameters["MasterBankAccountPriorityVerificationIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBankAccountPriorityVerification.AddUpdateMasterBankAccountPriorityVerification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified value from the table
        /// </summary>
        public void DeleteByBank()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterBankAccountPriorityVerificationByBank", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemNews.DeleteSystemNews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
