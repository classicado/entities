using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierContact : EntityBase
    {
        #region Properties

        public int MasterContactID { get; set; }
        public int MasterSupplierID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierContact
        /// </summary>
        /// <returns></returns>
        public void SelectLinkMasterSupplierContactDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterContactID = dt.GetDataCellValue(0, "MasterContactID").ToInt32();
                    MasterSupplierID = dt.GetDataCellValue(0, "MasterSupplierID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierContact.SelectLinkMasterSupplierContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierContact for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierContact> GetLinkMasterSupplierContactListSearch(string searchValue)
        {
            List<LinkMasterSupplierContact> list = new List<LinkMasterSupplierContact>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierContactListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierContact
                            {
                                MasterContactID = d.Field<int>("MasterContactID"),
                                MasterSupplierID = d.Field<int>("MasterSupplierID"),

                            }).ToList<LinkMasterSupplierContact>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierContact.SelectLinkMasterSupplierContactListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkMasterSupplierContact
        /// </summary>
        public void AddUpdateLinkMasterSupplierContact()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierContact", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID),
                    SQL.SQLParameter("MasterContactIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("MasterSupplierIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value != DBNull.Value)
                    {
                        MasterContactID = (int)sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["MasterSupplierIDOut"].Value != DBNull.Value)
                    {
                        MasterSupplierID = (int)sqlManager.CurrentCommand.Parameters["MasterSupplierIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierContact.InsertUpdateLinkMasterSupplierContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierContact
        /// </summary>
        public void DeleteLinkMasterSupplierContact()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierContact", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierContact.DeleteLinkMasterSupplierContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}