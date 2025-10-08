using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupplierState : EntityBase
    {
        #region Properties

        public int SupplierStateID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierState
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierStateDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierStateID", SqlDbType.Int, SupplierStateID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierState.GetMDSupplierStateDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDSupplierState
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierStateDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierState.GetMDSupplierStateDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierState for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierState> GetListSearch(string searchValue)
        {
            List<MDSupplierState> list = new List<MDSupplierState>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierStateListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierState
                            {
                                SupplierStateID = d.Field<int>("SupplierStateID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDSupplierState>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierState.GetMDSupplierStateListSearch");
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
        /// Inserts or updates the specified MDSupplierState
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierState", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierStateID", SqlDbType.Int, SupplierStateID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("SupplierStateIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SupplierStateIDOut"].Value != DBNull.Value)
                        {
                            SupplierStateID = (int)sqlManager.CurrentCommand.Parameters["SupplierStateIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierState.AddUpdateMDSupplierState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierState
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDSupplierState", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierStateID", SqlDbType.Int, SupplierStateID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierState.DeleteMDSupplierState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}