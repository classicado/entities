using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestSupplierFlag : EntityBase
    {
        #region Properties

        public int RequestSupplierFlagID { get; set; }
        public int RequestDetailID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierFlag
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierFlagDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierFlag.SelectLinkRequestSupplierFlagDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierFlag for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierFlag> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierFlag> list = new List<LinkRequestSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierFlagListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierFlag
                            {
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                
                            }).ToList<LinkRequestSupplierFlag>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierFlag.SelectLinkRequestSupplierFlagListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierFlag.InsertUpdateLinkRequestSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierFlag
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierFlag.DeleteLinkRequestSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}