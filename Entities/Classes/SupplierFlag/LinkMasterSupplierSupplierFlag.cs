using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkMasterSupplierSupplierFlag : EntityBase
    {
        #region Properties

        public int MasterSupplierFlagID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierSupplierFlag
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierSupplierFlagDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterSupplierSupplierFlag.SelectLinkMasterSupplierSupplierFlagDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierSupplierFlag for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierSupplierFlag> GetListSearch(string searchValue)
        {
            List<LinkMasterSupplierSupplierFlag> list = new List<LinkMasterSupplierSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierSupplierFlagListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierSupplierFlag
                            {
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlagID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                
                            }).ToList<LinkMasterSupplierSupplierFlag>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterSupplierSupplierFlag.SelectLinkMasterSupplierSupplierFlagListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterSupplierSupplierFlag.InsertUpdateLinkMasterSupplierSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierSupplierFlag
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>() {
                     SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkMasterSupplierSupplierFlag.DeleteLinkMasterSupplierSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}