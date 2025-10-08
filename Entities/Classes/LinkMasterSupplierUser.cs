using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierUser : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public int UserID { get; set; }
        public int RoleID { get; set; }
        public bool IsActive { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the LinkMasterSupplierUser
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierUser.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierUser
        /// </summary>
        /// <returns></returns>
        public void GetDetailsBySIAndMainUser()
        {
            RecordExists = false;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierUserDetailsBySIAndMainUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierUser.GetLinkMasterSupplierUserDetailsBySIAndMainUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterSupplierIdentification
        /// </summary>
        public void AddUpdateLinkMasterSupplierUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddLinkMasterSupplierUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierUser.AddUpdateLinkMasterSupplierUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterSupplierIdentification
        /// </summary>
        public void DeleteLinkMasterSupplierUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierUser.DeleteLinkMasterSupplierUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
