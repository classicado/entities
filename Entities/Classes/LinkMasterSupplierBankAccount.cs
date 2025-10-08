using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierBankAccount : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public int MasterBankAccountID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetLinkMasterBankAccountDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterBankAccountDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MasterBankAccountID = dt.GetDataCellValue(0, "MasterBankAccountID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterBankAccount.GetLinkMasterBankAccountDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkMasterBankAccount
        /// </summary>
        public void AddUpdateLinkMasterBankAccount()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterBankAccount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterBankAccountID", SqlDbType.Int, MasterBankAccountID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterBankAccount.AddUpdateLinkMasterBankAccount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterBankAccount
        /// </summary>
        public void DeleteLinkMasterBankAccount()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}