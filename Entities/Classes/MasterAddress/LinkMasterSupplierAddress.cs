using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierAddress : EntityBase
    {
        #region Properties
        public int MasterSupplierID { get; set; }
        public int? MasterAddressID { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)

                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierID = dt.GetDataCellValue(0, "MasterSupplierID").ToInt32();
                    MasterAddressID = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierAddress.SelectLinkMasterSupplierAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods
        /// <summary>
        /// Inserts or updates the specified LinkMasterSupplierAddress
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddLinkMasterSupplierAddress", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID)
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierAddress.InsertUpdateLinkMasterSupplierAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods
        /// <summary>
        /// Deletes the specified LinkMasterSupplierAddress
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierAddress.DeleteLinkMasterSupplierAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}