using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDOTPType : EntityBase
    {
        #region Properties

        public int MDOTPTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string EventCode { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCommunicationType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOTPTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDOTPTypeID", SqlDbType.Int, MDOTPTypeID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MDOTPTypeID = dt.GetDataCellValue(0, "MDOTPTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOTPType.GetMDOTPTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDCommunicationType
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOTPTypeDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    MDOTPTypeID = dt.GetDataCellValue(0, "MDOTPTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOTPType.GetMDOTPTypeDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDCommunicationType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDOTPType> GetListSearch(string searchValue)
        {
            List<MDOTPType> list = new List<MDOTPType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOTPTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDOTPType
                            {
                                MDOTPTypeID = d.Field<int>("MDOTPTypeID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                EventCode = d.Field<string>("EventCode"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),

                            }).ToList<MDOTPType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOTPType.GetMDOTPTypeListSearch");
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
