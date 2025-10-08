using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestSupplierSupplierFlag : EntityBase
    {
        #region Properties

        public int RequestSupplierFlagID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierSupplierFlag
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierSupplierFlagDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                     SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierSupplierFlag.SelectLinkRequestSupplierSupplierFlagDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierSupplierFlag for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierSupplierFlag> GetListSearch()
        {
            List<LinkRequestSupplierSupplierFlag> list = new List<LinkRequestSupplierSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierSupplierFlagListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, @RequestSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierSupplierFlag
                            {
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierSupplierFlag.SelectLinkRequestSupplierSupplierFlagListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierSupplierFlag.InsertUpdateLinkRequestSupplierSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierSupplierFlag
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.LinkRequestSupplierSupplierFlag.DeleteLinkRequestSupplierSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}