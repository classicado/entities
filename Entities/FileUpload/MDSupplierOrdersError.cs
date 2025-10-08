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
    public class MDSupplierOrdersError : EntityBase
    {
        #region Properties

        public int MDSupplierOrdersErrorID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        public MDSupplierOrdersError()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierOrdersError
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDSupplierOrdersErrorID", SqlDbType.Int, MDSupplierOrdersErrorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDSupplierOrdersErrorID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersError.SelectMDSupplierOrdersErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDSupplierOrdersError
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDSupplierOrdersErrorID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersError.SelectMDSupplierOrdersErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierOrdersError for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierOrdersError> GetListSearch(string searchValue)
        {
            List<MDSupplierOrdersError> list = new List<MDSupplierOrdersError>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierOrdersError
                            {
                                MDSupplierOrdersErrorID = d.Field<int>("MDSupplierOrdersErrorID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDSupplierOrdersError>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersError.SelectMDSupplierOrdersErrorListSearch");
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