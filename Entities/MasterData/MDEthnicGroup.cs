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
    public class MDEthnicGroup : EntityBase
    {
        #region Properties

        public int EthnicGroupID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public bool IsDesignatedBBBEEGroup { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified MDEthnicGroupID
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDEthnicGroupDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID)
                });

                if (dt.Rows.Count > 0)
                {
                    EthnicGroupID = dt.GetDataCellValue(0, "EthnicGroupID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsDesignatedBBBEEGroup = dt.GetDataCellValue(0, "IsDesignatedBBBEEGroup").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDEthnicGroup.GetMDEthnicGroupDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDEthnicGroup for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDEthnicGroup> GetListSearch(string searchValue)
        {
            List<MDEthnicGroup> list = new List<MDEthnicGroup>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDEthnicGroupListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDEthnicGroup
                            {
                                EthnicGroupID = d.Field<int>("EthnicGroupID"),
                                Name = d.Field<string>("Name"),
                                EventCode = d.Field<string>("EventCode"),
                                Code = d.Field<string>("Code"),
                                IsDesignatedBBBEEGroup = d.Field<bool>("IsDesignatedBBBEEGroup")
                            }).ToList<MDEthnicGroup>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDEthnicGroup.GetMDEthnicGroupListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects the details for the specified MDEthnicGroup
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDEthnicGroupDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count > 0)
                {
                    EthnicGroupID = dt.GetDataCellValue(0, "EthnicGroupID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsDesignatedBBBEEGroup = dt.GetDataCellValue(0, "IsDesignatedBBBEEGroup").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDEthnicGroup.GetMDEthnicGroupDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDEthnicGroupID
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDEthnicGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IDTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["EthnicGroupIDOut"].Value != DBNull.Value)
                    {
                        EthnicGroupID = (int)sqlManager.CurrentCommand.Parameters["EthnicGroupIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDEthnicGroup.AddUpdateMDEthnicGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDEthnicGroupID
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
