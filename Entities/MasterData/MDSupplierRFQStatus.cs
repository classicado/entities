using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupplierRFQStatus : EntityBase  
    {
        #region Properties

        public int MDSupplierRFQStatusID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public string Code { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierRFQStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierRFQStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDSupplierRFQStatusID", SqlDbType.Int, MDSupplierRFQStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDSupplierRFQStatusID = dt.GetDataCellValue(0, "MDSupplierRFQStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    Code = dt.GetDataCellValue(0, "Code");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierRFQStatus.SelectMDSupplierRFQStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierRFQStatus> GetListSearch(string searchValue)
        {
            List<MDSupplierRFQStatus> list = new List<MDSupplierRFQStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierRFQStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierRFQStatus
                            {
                                MDSupplierRFQStatusID = d.Field<int>("MDSupplierRFQStatusID"),
                                Name = d.Field<string>("Name"),
                                IsActive = d.Field<bool>("IsActive"),
                                Code = d.Field<string>("Code"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                EventCode = d.Field<string>("EventCode"),
                                
                            }).ToList<MDSupplierRFQStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierRFQStatus.SelectMDSupplierRFQStatusListSearch");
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
        /// Inserts or updates the specified MDSupplierRFQStatus
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierRFQStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MDSupplierRFQStatusID", SqlDbType.Int, MDSupplierRFQStatusID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
                    SQL.SQLParameter("MDSupplierRFQStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["MDSupplierRFQStatusIDOut"].Value != DBNull.Value)
                        {
                            MDSupplierRFQStatusID = (int)sqlManager.CurrentCommand.Parameters["MDSupplierRFQStatusIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierRFQStatus.InsertUpdateMDSupplierRFQStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierRFQStatus
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDSupplierRFQStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDSupplierRFQStatusID", SqlDbType.Int, MDSupplierRFQStatusID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierRFQStatus.DeleteMDSupplierRFQStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}