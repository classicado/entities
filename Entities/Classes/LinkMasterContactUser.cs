using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterContactUser : EntityBase
    {
        #region Properties

        public int MasterContactID { get; set; }
        public int UserID { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterContactUser
        /// </summary>
        /// <returns></returns>
        public void SelectLinkMasterContactUserDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterContactUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterContactID = dt.GetDataCellValue(0, "MasterContactID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterContactUser.SelectLinkMasterContactUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkMasterContactUser
        /// </summary>
        public void AddUpdateLinkMasterContactUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterContactUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MasterContactIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("UserIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value != DBNull.Value)
                    {
                        MasterContactID = (int)sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["UserIDOut"].Value != DBNull.Value)
                    {
                        UserID = (int)sqlManager.CurrentCommand.Parameters["UserIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterContactUser.InsertUpdateLinkMasterContactUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterContactUser
        /// </summary>
        public void DeleteLinkMasterContactUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterContactUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterContactUser.DeleteLinkMasterContactUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}