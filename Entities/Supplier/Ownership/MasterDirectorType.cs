using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Ownership
{
    public class MasterDirectorType : EntityBase
    {
        #region Properties

        public int MasterDirectorTypeID { get; set; }
        public int DirectorTypeID { get; set; }
        public int MasterDirectorID { get; set; }
        public string DirectorTypeName { get; set; }
        public string DirectorTypeCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterOwnershipDirectorType
        /// </summary>
        /// <returns></returns>
        public List<MasterDirectorType> GetMasterDirectorTypes()
        {
            List<MasterDirectorType> list = new List<MasterDirectorType>();
            
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterDirectorType
                            {
                                MasterDirectorTypeID = d.Field<int>("MasterOwnershipDirectorTypeID"),
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                DirectorTypeCode = d.Field<string>("DirectorTypeCode"),
                                DirectorTypeName = d.Field<string>("DirectorType")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnershipDirectorType.SelectMasterOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        /// <summary>
        /// Selects a list of all MasterOwnershipDirectorType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterDirectorType> GetMasterOwnershipDirectorTypeListSearch(string searchValue)
        {
            List<MasterDirectorType> list = new List<MasterDirectorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipDirectorTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterDirectorType
                            {
                                MasterDirectorTypeID = d.Field<int>("MasterOwnershipDirectorTypeID"),
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),

                            }).ToList<MasterDirectorType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnershipDirectorType.SelectMasterOwnershipDirectorTypeListSearch");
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
        /// Inserts or updates the specified MasterOwnershipDirectorType
        /// </summary>
        public void AddUpdateMasterDirectorType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipDirectorTypeID", SqlDbType.Int, MasterDirectorTypeID),
                    SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID),
                    SQL.SQLParameter("MasterOwnershipDirectorTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterOwnershipDirectorTypeIDOut"].Value != DBNull.Value)
                    {
                        MasterDirectorTypeID = (int)sqlManager.CurrentCommand.Parameters["MasterOwnershipDirectorTypeIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnershipDirectorType.InsertUpdateMasterOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterOwnershipDirectorType
        /// </summary>
        public void DeleteMasterDirectorType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnershipDirectorType.DeleteMasterOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}