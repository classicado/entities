using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Contact
{
    public class LinkMasterContactType : EntityBase
    {
        #region Properties

        public int LinkMasterContactTypeID { get; set; }
        public int ContactTypeID { get; set; }
        public int MasterContactID { get; set; }
        public string ContactTypeName { get; set; }
        public string ContactTypeCode { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterContactType
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterContactType> GetLinkMasterContactTypes()
        {
            List<LinkMasterContactType> list = new List<LinkMasterContactType>();
            
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterContactType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterContactType
                            {
                                LinkMasterContactTypeID = d.Field<int>("LinkMasterContactTypeID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                ContactTypeCode = d.Field<string>("ContactTypeCode"),
                                ContactTypeName = d.Field<string>("ContactType")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkMasterContactType.SelectLinkMasterContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        /// <summary>
        /// Selects a list of all MasterContactType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterContactType> GetMasterContactListSearch(string searchValue)
        {
            List<LinkMasterContactType> list = new List<LinkMasterContactType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterContactTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterContactType
                            {
                                LinkMasterContactTypeID = d.Field<int>("LinkMasterContactTypeID"),
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                MasterContactID = d.Field<int>("MasterContactID"),

                            }).ToList<LinkMasterContactType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkMasterContactType.SelectMasterContactTypeListSearch");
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
        /// Inserts or updates the specified MasterContactType
        /// </summary>
        public void AddUpdateLinkMasterContactType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterContactType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkMasterContactTypeID", SqlDbType.Int, LinkMasterContactTypeID),
                    SQL.SQLParameter("ContactTypeID", SqlDbType.Int, ContactTypeID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("LinkMasterContactTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["LinkMasterContactTypeIDOut"].Value != DBNull.Value)
                    {
                        LinkMasterContactTypeID = (int)sqlManager.CurrentCommand.Parameters["LinkMasterContactTypeIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkMasterContactType.InsertUpdateLinkMasterContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterContactType
        /// </summary>
        public void DeleteLinkMasterContactType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterContactType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Contact.LinkMasterContactType.DeleteLinkMasterContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}