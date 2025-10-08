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
    public class MDSupplierOrdersErrorType : EntityBase
    {
        #region Properties

        public int MDSupplierOrdersErrorTypeID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        public MDSupplierOrdersErrorType()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierOrdersErrorType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDSupplierOrdersErrorTypeID", SqlDbType.Int, MDSupplierOrdersErrorTypeID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDSupplierOrdersErrorTypeID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorTypeID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersErrorType.SelectMDSupplierOrdersErrorTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDSupplierOrdersErrorType
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorTypeDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDSupplierOrdersErrorTypeID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorTypeID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersErrorType.SelectMDSupplierOrdersErrorTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierOrdersErrorType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierOrdersErrorType> GetListSearch(string searchValue)
        {
            List<MDSupplierOrdersErrorType> list = new List<MDSupplierOrdersErrorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierOrdersErrorTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierOrdersErrorType
                            {
                                MDSupplierOrdersErrorTypeID = d.Field<int>("MDSupplierOrdersErrorTypeID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDSupplierOrdersErrorType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDSupplierOrdersErrorType.SelectMDSupplierOrdersErrorTypeListSearch");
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