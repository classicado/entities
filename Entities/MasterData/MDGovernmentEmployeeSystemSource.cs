using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDGovernmentEmployeeSystemSource : EntityBase
    {
        #region Properties

        public int MDGovernmentEmployeeSystemSourceID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeSystemSource
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeSystemSourceDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDGovernmentEmployeeSystemSourceID", SqlDbType.Int, MDGovernmentEmployeeSystemSourceID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeSystemSourceID = dt.GetDataCellValue(0, "MDGovernmentEmployeeSystemSourceID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentEmployeeSystemSource.SelectMDGovernmentEmployeeSystemSourceDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeSystemSource
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeSystemSourceDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeSystemSourceID = dt.GetDataCellValue(0, "MDGovernmentEmployeeSystemSourceID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentEmployeeSystemSource.GetMDGovernmentEmployeeSystemSourceDetailsByEventCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDGovernmentEmployeeSystemSource for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDGovernmentEmployeeSystemSource> GetListSearch(string searchValue)
        {
            List<MDGovernmentEmployeeSystemSource> list = new List<MDGovernmentEmployeeSystemSource>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeSystemSourceListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentEmployeeSystemSource
                            {
                                MDGovernmentEmployeeSystemSourceID = d.Field<int>("MDGovernmentEmployeeSystemSourceID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDGovernmentEmployeeSystemSource>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentEmployeeSystemSource.SelectMDGovernmentEmployeeSystemSourceListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}