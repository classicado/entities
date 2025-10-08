using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Ownership
{
    public class RequestDirectorType : EntityBase
    {
        #region Properties
        public int RequestDirectorTypeID { get; set; }
        public int RequestDirectorID { get; set; }
        public int DirectorTypeID { get; set; }
        public string DirectorTypeName { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestOwnershipDirectorType
        /// </summary>
        /// <returns></returns>
        public List<RequestDirectorType> GetRequestDirectorTypes()
        {
            List<RequestDirectorType> list = new List<RequestDirectorType>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestDirectorType
                            {
                                RequestDirectorTypeID = d.Field<int>("RequestOwnershipDirectorTypeID"),
                                RequestDirectorID = d.Field<int>("RequestOwnershipID"),
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                DirectorTypeName = d.Field<string>("DirectorType")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnershipDirectorType.SelectRequestOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all RequestOwnershipDirectorType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestDirectorType> GetRequestOwnershipDirectorTypeListSearch(string searchValue)
        {
            List<RequestDirectorType> list = new List<RequestDirectorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipDirectorTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestDirectorType
                            {
                                RequestDirectorTypeID = d.Field<int>("RequestOwnershipDirectorTypeID"),
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                RequestDirectorID = d.Field<int>("RequestOwnershipID"),

                            }).ToList<RequestDirectorType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnershipDirectorType.SelectRequestOwnershipDirectorTypeListSearch");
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
        /// Inserts or updates the specified RequestOwnershipDirectorType
        /// </summary>
        public void AddUpdateRequestDirectorType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipDirectorTypeID", SqlDbType.Int, RequestDirectorTypeID),
                    SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID),
                    SQL.SQLParameter("RequestOwnershipDirectorTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestOwnershipDirectorTypeIDOut"].Value != DBNull.Value)
                    {
                        RequestDirectorTypeID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipDirectorTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnershipDirectorType.InsertUpdateRequestOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestOwnershipDirectorType
        /// </summary>
        public void DeleteRequestDirectorType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnershipDirectorType.DeleteRequestOwnershipDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}