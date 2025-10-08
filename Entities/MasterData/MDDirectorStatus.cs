using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDDirectorStatus : EntityBase
    {
        #region Properties

        public int DirectorStatusID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDDirectorStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorStatusDetailForCodeOrID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code)
                });

                if (dt.Rows.Count > 0)
                {
                    DirectorStatusID = dt.GetDataCellValue(0, "DirectorStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorStatus.SelectMDDirectorStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        /// <summary>
        /// Selects the details for the specifiedMDDirectorStatus
        /// </summary>
        /// <returns></returns>
        public void SelectMDDirectorStatusDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    DirectorStatusID = dt.GetDataCellValue(0, "DirectorStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorStatus.SelectMDDirectorStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDDirectorStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDDirectorStatus> SelectMDDirectorStatusListSearch(string searchValue)
        {
            List<MDDirectorStatus> list = new List<MDDirectorStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDirectorStatus
                            {
                                DirectorStatusID = d.Field<int>("DirectorStatusID"),
                                Name = d.Field<string>("Name"),
                            }).ToList<MDDirectorStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorStatus.SelectMDDirectorStatusListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all MDDirectorStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDDirectorStatus> GetList()
        {
            List<MDDirectorStatus> list = new List<MDDirectorStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorStatusList", CommandType.StoredProcedure, new List<SqlParameter>() {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDirectorStatus
                            {
                                DirectorStatusID = d.Field<int>("DirectorStatusID"),
                                Name = d.Field<string>("Name"),
                            }).ToList<MDDirectorStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorStatus.SelectMDDirectorStatusList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDDirectorStatus
        /// </summary>
        public void InsertUpdateMDDirectorStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDDirectorStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("DirectorStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["DirectorStatusIDOut"].Value != DBNull.Value)
                    {
                        DirectorStatusID = (int)sqlManager.CurrentCommand.Parameters["DirectorStatusIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorStatus.InsertUpdateMDDirectorStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDDirectorStatus
        /// </summary>
        public void DeleteMDDirectorStatus()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
