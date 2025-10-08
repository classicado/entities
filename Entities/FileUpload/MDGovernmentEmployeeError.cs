using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class MDGovernmentEmployeeError : EntityBase
    {
        #region Properties

        public int MDGovernmentEmployeeErrorID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        public MDGovernmentEmployeeError()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeError
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDGovernmentEmployeeErrorID", SqlDbType.Int, MDGovernmentEmployeeErrorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeErrorID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeError.SelectMDGovernmentEmployeeErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeError
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeErrorID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeError.SelectMDGovernmentEmployeeErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDGovernmentEmployeeError for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDGovernmentEmployeeError> GetListSearch(string searchValue)
        {
            List<MDGovernmentEmployeeError> list = new List<MDGovernmentEmployeeError>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentEmployeeError
                            {
                                MDGovernmentEmployeeErrorID = d.Field<int>("MDGovernmentEmployeeErrorID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDGovernmentEmployeeError>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeError.SelectMDGovernmentEmployeeErrorListSearch");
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