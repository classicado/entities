using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDGender : EntityBase
    {
        #region Properties

        public int GenderID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified MDGenderID
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGenderDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID)
                });

                if (dt.Rows.Count > 0)
                {
                    GenderID = dt.GetDataCellValue(0, "GenderID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGender.GetMDGenderDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDGender for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDGender> GetListSearch(string searchValue)
        {
            List<MDGender> list = new List<MDGender>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGenderListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDGender
                            {
                                GenderID = d.Field<int>("GenderID"),
                                Name = d.Field<string>("Name"),
                                EventCode = d.Field<string>("EventCode"),
                                Code = d.Field<string>("Code")
                            }).ToList<MDGender>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGender.GetMDGenderListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects the details for the specified MDGender
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGenderDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    GenderID = dt.GetDataCellValue(0, "GenderID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGender.GetMDGenderDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDGenderID
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDGender", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("GenderIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["GenderIDOut"].Value != DBNull.Value)
                    {
                        GenderID = (int)sqlManager.CurrentCommand.Parameters["GenderIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGender.AddUpdateMDGender");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDGenderID
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
