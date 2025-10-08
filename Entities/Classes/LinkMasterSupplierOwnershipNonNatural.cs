using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkMasterSupplierOwnershipNonNatural : EntityBase
    {
        #region Properties

        public int MasterOwnershipNonNaturalID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }

        #endregion

        #region Select Methods

        public List<LinkMasterSupplierOwnershipNonNatural> GetListByMasterSupplierIdentificationID()
        {
            List<LinkMasterSupplierOwnershipNonNatural> list = new List<LinkMasterSupplierOwnershipNonNatural>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierOwnershipNonNaturalByMasterSupplierIdentificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierOwnershipNonNatural
                            {
                                MasterOwnershipNonNaturalID = d.Field<int>("MasterOwnershipNonNaturalID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),

                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnershipNonNatural.SelectLinkMasterSupplierOwnershipNonNaturalListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierOwnershipNonNatural
        /// </summary>
        public void AddUpdateLinkMasterSupplierOwnershipNonNatural()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipNonNaturalID", SqlDbType.Int, MasterOwnershipNonNaturalID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnershipNonNatural.InsertUpdateLinkMasterSupplierOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierOwnershipNonNatural
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnershipNonNatural.DeleteLinkMasterSupplierOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
