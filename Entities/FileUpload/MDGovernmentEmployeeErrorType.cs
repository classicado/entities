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
    public class MDGovernmentEmployeeErrorType : EntityBase
    {
        #region Properties

        public int MDGovernmentEmployeeErrorTypeID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        public MDGovernmentEmployeeErrorType()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeErrorType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDGovernmentEmployeeErrorTypeID", SqlDbType.Int, MDGovernmentEmployeeErrorTypeID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeErrorTypeID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorTypeID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeErrorType.SelectMDGovernmentEmployeeErrorTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentEmployeeErrorType
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorTypeDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDGovernmentEmployeeErrorTypeID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorTypeID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeErrorType.SelectMDGovernmentEmployeeErrorTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDGovernmentEmployeeErrorType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDGovernmentEmployeeErrorType> GetListSearch(string searchValue)
        {
            List<MDGovernmentEmployeeErrorType> list = new List<MDGovernmentEmployeeErrorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentEmployeeErrorTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentEmployeeErrorType
                            {
                                MDGovernmentEmployeeErrorTypeID = d.Field<int>("MDGovernmentEmployeeErrorTypeID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDGovernmentEmployeeErrorType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDGovernmentEmployeeErrorType.SelectMDGovernmentEmployeeErrorTypeListSearch");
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