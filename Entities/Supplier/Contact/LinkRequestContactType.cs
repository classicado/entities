using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Contact
{
    public class LinkRequestContactType : EntityBase
    {
        #region Properties
        public int LinkRequestContactTypeID { get; set; }
        public int RequestContactID { get; set; }
        public int ContactTypeID { get; set; }
        public string ContactTypeName { get; set; }
        public string EventCode { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestContactType
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestContactType> GetLinkRequestContactTypes()
        {
            List<LinkRequestContactType> list = new List<LinkRequestContactType>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestContactType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestContactType
                            {
                                LinkRequestContactTypeID = d.Field<int>("LinkRequestContactTypeID"),
                                RequestContactID = d.Field<int>("RequestContactID"),
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                ContactTypeName = d.Field<string>("ContactType"),
                                EventCode = d.Field<string>("EventCode")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkRequestContactType.SelectLinkRequestContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all RequestContactType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestContactType> GetRequestContactTypeListSearch(string searchValue)
        {
            List<LinkRequestContactType> list = new List<LinkRequestContactType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestContactTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestContactType
                            {
                                LinkRequestContactTypeID = d.Field<int>("LinkRequestContactTypeID"),
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                RequestContactID = d.Field<int>("RequestContactID"),

                            }).ToList<LinkRequestContactType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkRequestContactType.SelectRequestContactTypeListSearch");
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
        /// Inserts or updates the specified RequestContactType
        /// </summary>
        public void AddUpdateLinkRequestContactType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestContactType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRequestContactTypeID", SqlDbType.Int, LinkRequestContactTypeID),
                    SQL.SQLParameter("ContactTypeID", SqlDbType.Int, ContactTypeID),
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("LinkRequestContactTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["LinkRequestContactTypeIDOut"].Value != DBNull.Value)
                    {
                        LinkRequestContactTypeID = (int)sqlManager.CurrentCommand.Parameters["LinkRequestContactTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkRequestContactType.InsertUpdateLinkRequestContactType");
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
        public void DeleteLinkRequestContactType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestContactType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.RequestContactType.DeleteLinkRequestContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}