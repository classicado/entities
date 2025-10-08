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
    public class MDDemographics : EntityBase
    {
        #region Properties

        public int DemographicsID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }
        public int? AgeFrom { get; set; }
        public int? AgeTo { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified MDDemographicsID
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDemographicsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, DemographicsID)
                });

                if (dt.Rows.Count > 0)
                {
                    DemographicsID = dt.GetDataCellValue(0, "DemographicsID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    AgeFrom = dt.GetDataCellValue(0, "AgeFrom").ToInt32();
                    AgeTo = dt.GetDataCellValue(0, "AgeTo").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDemographics.GetMDDemographicsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDDemographics for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDDemographics> GetListSearch(string searchValue)
        {
            List<MDDemographics> list = new List<MDDemographics>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDemographicsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDemographics
                            {
                                DemographicsID = d.Field<int>("DemographicsID"),
                                Name = d.Field<string>("Name"),
                                EventCode = d.Field<string>("EventCode"),
                                Code = d.Field<string>("Code"),
                                AgeFrom = d.Field<int?>("AgeFrom"),
                                AgeTo = d.Field<int?>("AgeTo")
                            }).ToList<MDDemographics>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDemographics.GetMDDemographicsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects the details for the specified MDDemographics
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDemographicsDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)
                });

                if (dt.Rows.Count > 0)
                {
                    DemographicsID = dt.GetDataCellValue(0, "DemographicsID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    AgeFrom = dt.GetDataCellValue(0, "AgeFrom").ToInt32();
                    AgeTo = dt.GetDataCellValue(0, "AgeTo").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDemographics.GetMDDemographicsDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDDemographicsID
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDDemographics", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("DemographicsID", SqlDbType.Int, DemographicsID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IDTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["DemographicsIDDOut"].Value != DBNull.Value)
                    {
                        DemographicsID = (int)sqlManager.CurrentCommand.Parameters["DemographicsIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDemographics.AddUpdateMDDemographics");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDDemographicsID
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
