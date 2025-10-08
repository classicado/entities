using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestOwnershipDemographics : EntityBase
    {
        #region Properties
        public int RequestOwnershipID { get; set; }
        public int DemographicsID { get; set; }
        public string DemographicsName { get; set; }
        public string DemographicsCode { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the LinkRequestOwnershipDemographics
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestOwnershipDemographics> GetLinkRequestOwnerDemographics()
        {
            List<LinkRequestOwnershipDemographics> list = new List<LinkRequestOwnershipDemographics>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestOwnershipDemographics
                            {
                                RequestOwnershipID = d.Field<int>("RequestOwnershipID"),
                                DemographicsID = d.Field<int>("DemographicsID"),
                                DemographicsName = d.Field<string>("DemographicsName"),
                                DemographicsCode = d.Field<string>("DemographicsCode")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkRequestOwnershipDemographics.GetLinkRequestOwnerDemographics");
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
        /// Inserts or updates the specified LinkRequestOwnershipDemographics
        /// </summary>
        public void AddUpdateLinkRequestOwnerDemographics()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("DemographicsID", SqlDbType.Int, DemographicsID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkRequestOwnershipDemographics.AddUpdateLinkRequestOwnerDemographics");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestOwnershipDemographics
        /// </summary>
        public void DeleteLinkRequestOwnerDemographics()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkRequestOwnershipDemographics.DeleteLinkRequestOwnerDemographics");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
