using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierDirectors : EntityBase
    {
        #region Properties

        public int MasterDirectorID { get; set; }
        public int MasterSupplierID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierOwnership
        /// </summary>
        /// <returns></returns>
        public void SelectLinkMasterSupplierOwnershipDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierOwnershipDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    MasterSupplierID = dt.GetDataCellValue(0, "MasterSupplierID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnership.SelectLinkMasterSupplierOwnershipDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierOwnership for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierDirectors> GetListSearch(string searchValue)
        {
            List<LinkMasterSupplierDirectors> list = new List<LinkMasterSupplierDirectors>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierOwnershipListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierDirectors
                            {
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                MasterSupplierID = d.Field<int>("MasterSupplierID"),

                            }).ToList<LinkMasterSupplierDirectors>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnership.SelectLinkMasterSupplierOwnershipListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<LinkMasterSupplierDirectors> GetListByMasterSupplierId()
        {
            List<LinkMasterSupplierDirectors> list = new List<LinkMasterSupplierDirectors>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierOwnershipByMasterSupplierID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierDirectors
                            {
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                MasterSupplierID = d.Field<int>("MasterSupplierID"),

                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnership.SelectLinkMasterSupplierOwnershipListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierOwnership
        /// </summary>
        public void AddUpdatelinkMasterSupplierDirectors()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID),
                    
                });

              
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnership.InsertUpdateLinkMasterSupplierOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierOwnership
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID),
                    SQL.SQLParameter("MasterDirectorID", SqlDbType.Int, MasterDirectorID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.LinkMasterSupplierOwnership.DeleteLinkMasterSupplierOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}