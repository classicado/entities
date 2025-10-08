using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDWard : EntityBase
    {
        #region Properties

        public int WardID { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public int SuburbID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDWard
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDWardDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    WardID = dt.GetDataCellValue(0, "WardID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDWard.MDWard.SelectMDWardDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDWard for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDWard> GetListSearch(string searchValue)
        {
            List<MDWard> list = new List<MDWard>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDWardListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDWard
                            {
                                WardID = d.Field<int>("WardID"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                SuburbID = d.Field<int>("SuburbID"),
                                
                            }).ToList<MDWard>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDWard.MDWard.SelectMDWardListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all MDWard for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDWard> GetMDWardBySuburb(int SuburbID)
        {
            List<MDWard> list = new List<MDWard>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDWardListBySuburb", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDWard
                            {
                                WardID = d.Field<int>("WardID"),
                                Code = d.Field<string>("Code")
                            }).ToList<MDWard>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDWard.MDWard.GetMDWardBySuburb");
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
        /// Inserts or updates the specified MDWard
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDWard", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("WardIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["WardIDOut"].Value != DBNull.Value)
                        {
                            WardID = (int)sqlManager.CurrentCommand.Parameters["WardIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDWard.MDWard.InsertUpdateMDWard");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDWard
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDWard", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDWard.MDWard.DeleteMDWard");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}