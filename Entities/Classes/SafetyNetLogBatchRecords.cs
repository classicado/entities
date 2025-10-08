using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SafetyNetLogBatchRecords : EntityBase
    {
        #region Properties

        public int RecordID { get; set; }
        public int LogID { get; set; }
        public int MasterBankID { get; set; }
        public string RecordData { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSafetyNetLogBatchRecords
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSafetyNetLogBatchRecordsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RecordID", SqlDbType.Int, RecordID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordID = dt.GetDataCellValue(0, "RecordID").ToInt32();
                    LogID = dt.GetDataCellValue(0, "LogID").ToInt32();
                    MasterBankID = dt.GetDataCellValue(0, "MasterBankID").ToInt32();
                    RecordData = dt.GetDataCellValue(0, "RecordData");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchRecords.SelectSafetyNetLogBatchRecordsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SafetyNetLogBatchRecords for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SafetyNetLogBatchRecords> GetListSearch(string searchValue)
        {
            List<SafetyNetLogBatchRecords> list = new List<SafetyNetLogBatchRecords>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSafetyNetLogBatchRecordsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SafetyNetLogBatchRecords
                            {
                                RecordID = d.Field<int>("RecordID"),
                                LogID = d.Field<int>("LogID"),
                                MasterBankID = d.Field<int>("MasterBankID"),
                                RecordData = d.Field<string>("RecordData"),
                                
                            }).ToList<SafetyNetLogBatchRecords>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchRecords.SelectSafetyNetLogBatchRecordsListSearch");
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
        /// Inserts or updates the specified SafetyNetLogBatchRecords
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSafetyNetLogBatchRecords", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RecordID", SqlDbType.Int, RecordID),
                    SQL.SQLParameter("LogID", SqlDbType.Int, LogID),
                    SQL.SQLParameter("MasterBankID", SqlDbType.Int, MasterBankID),
                    SQL.SQLParameter("RecordData", SqlDbType.Xml, RecordData),
                    SQL.SQLParameter("RecordIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RecordIDOut"].Value != DBNull.Value)
                        {
                            RecordID = (int)sqlManager.CurrentCommand.Parameters["RecordIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchRecords.InsertUpdateSafetyNetLogBatchRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SafetyNetLogBatchRecords
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSafetyNetLogBatchRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RecordID", SqlDbType.Int, RecordID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatchRecords.DeleteSafetyNetLogBatchRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}