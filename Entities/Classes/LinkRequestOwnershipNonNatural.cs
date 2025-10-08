using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestOwnershipNonNatural : EntityBase
    {
        #region Properties
        public int? RequestOwnershipNonNaturalID { get; set; }
        public int RequestDetailID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified LinkRequestOwnershipNonNatural
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestOwnershipNonNaturalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestOwnershipNonNaturalID = dt.GetDataCellValue(0, "RequestOwnershipNonNaturalID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnershipNonNatural.GetLinkRequestOwnershipNonNaturalDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestOwnershipNonNatural for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestOwnershipNonNatural> GetListSearch(string searchValue)
        {
            List<LinkRequestOwnershipNonNatural> list = new List<LinkRequestOwnershipNonNatural>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestOwnershipNonNaturalListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestOwnershipNonNatural
                            {
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestOwnershipNonNaturalID = d.Field<int>("RequestOwnershipNonNaturalID"),

                            }).ToList<LinkRequestOwnershipNonNatural>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnershipNonNatural.GetLinkRequestOwnershipNonNaturalListSearch");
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
        /// Inserts or updates the specified LinkRequestOwnershipNonNatural
        /// </summary>
        public void AddUpdateLinkRequestDirector()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnershipNonNatural.AddUpdateLinkRequestOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestOwnershipNonNatural
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnershipNonNatural.DeleteLinkRequestOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
