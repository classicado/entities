using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestSupplierOwnershipNonNatural : EntityBase
    {
        #region Properties
        public int? RequestOwnershipNonNaturalID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified LinkRequestSupplierOwnershipNonNatural
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierOwnershipNonNaturalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestOwnershipNonNaturalID = dt.GetDataCellValue(0, "RequestOwnershipNonNaturalID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnershipNonNatural.GetLinkRequestSupplierOwnershipNonNaturalDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierOwnershipNonNatural for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierOwnershipNonNatural> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierOwnershipNonNatural> list = new List<LinkRequestSupplierOwnershipNonNatural>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierOwnershipNonNaturalListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierOwnershipNonNatural
                            {
                                RequestOwnershipNonNaturalID = d.Field<int>("RequestOwnershipNonNaturalID"),
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),

                            }).ToList<LinkRequestSupplierOwnershipNonNatural>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnershipNonNatural.GetLinkRequestSupplierOwnershipNonNaturalListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierOwnershipNonNatural
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnershipNonNatural.AddUpdateLinkRequestSupplierOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierOwnershipNonNatural
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnershipNonNatural.DeleteLinkRequestSupplierOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
