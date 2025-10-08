using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class MDContactType : EntityBase
    {
        #region Properties

        public int ContactTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDContactType
        /// </summary>
        /// <returns></returns>
        public void SelectMDContactTypeDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDContactTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("ContactTypeID", SqlDbType.Int, ContactTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    ContactTypeID = dt.GetDataCellValue(0, "ContactTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDContactType.SelectMDContactTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDContactType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDContactType> SelectMDContactTypeListSearch(string searchValue)
        {
            List<MDContactType> list = new List<MDContactType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDContactTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDContactType
                            {
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDContactType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDContactType.SelectMDContactTypeListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all MDContactType
        /// </summary>
        /// <returns></returns>
        public List<MDContactType> GetContactTypeList()
        {
            List<MDContactType> list = new List<MDContactType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDContactTypeList", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDContactType
                            {
                                ContactTypeID = d.Field<int>("ContactTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDContactType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDContactType.SelectMDContactTypeList");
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
        /// Inserts or updates the specified MDContactType
        /// </summary>
        public void InsertUpdateMDContactType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDContactType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("ContactTypeID", SqlDbType.Int, ContactTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("ContactTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["ContactTypeIDOut"].Value != DBNull.Value)
                    {
                        ContactTypeID = (int)sqlManager.CurrentCommand.Parameters["ContactTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDContactType.InsertUpdateMDContactType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDContactType
        /// </summary>
        public void DeleteMDContactType()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}