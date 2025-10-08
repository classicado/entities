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
    public class MDOrderStatus : EntityBase
    {
        #region Properties

        public int MDOrderStatusID { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public string Name { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        public MDOrderStatus()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDOrderStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOrderStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDOrderStatusID", SqlDbType.Int, MDOrderStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDOrderStatusID = dt.GetDataCellValue(0, "MDOrderStatusID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDOrderStatus.SelectMDOrderStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDOrderStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEventCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOrderStatusDetailsByEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDOrderStatusID = dt.GetDataCellValue(0, "MDOrderStatusID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    Name = dt.GetDataCellValue(0, "Name");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDOrderStatus.GetMDOrderStatusDetailsByEventCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDOrderStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDOrderStatus> GetListSearch(string searchValue)
        {
            List<MDOrderStatus> list = new List<MDOrderStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOrderStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDOrderStatus
                            {
                                MDOrderStatusID = d.Field<int>("MDOrderStatusID"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                Name = d.Field<string>("Name"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                
                            }).ToList<MDOrderStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.MDOrderStatus.SelectMDOrderStatusListSearch");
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