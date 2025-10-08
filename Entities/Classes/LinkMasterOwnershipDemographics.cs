using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkMasterOwnershipDemographics : EntityBase
    {
        #region Properties
        public int MasterOwnershipID { get; set; }
        public int DemographicsID { get; set; }
        public string DemographicsName { get; set; }
        public string DemographicsCode { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the LinkMasterOwnershipDemographics
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterOwnershipDemographics> GetLinkMasterOwnerDemographics()
        {
            List<LinkMasterOwnershipDemographics> list = new List<LinkMasterOwnershipDemographics>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterOwnershipDemographics
                            {
                                MasterOwnershipID = d.Field<int>("MasterOwnershipID"),
                                DemographicsID = d.Field<int>("DemographicsID"),
                                DemographicsName = d.Field<string>("DemographicsName"),
                                DemographicsCode = d.Field<string>("DemographicsCode")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterOwnershipDemographics.GetLinkMasterOwnerDemographics");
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
        /// Inserts or updates the specified LinkMasterOwnershipDemographics
        /// </summary>
        public void AddUpdateLinkMasterOwnerDemographics()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
                    SQL.SQLParameter("DemographicsID", SqlDbType.Int, DemographicsID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterOwnershipDemographics.AddUpdateLinkMasterOwnerDemographics");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterOwnershipDemographics
        /// </summary>
        public void DeleteLinkMasterOwnerDemographics()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterOwnerDemographics", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterOwnershipDemographics.DeleteLinkMasterOwnerDemographics");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
