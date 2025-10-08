using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SafetyNetLogBatch : EntityBase
    {
        #region Properties

        public int LogID { get; set; }
        public int BatchNumber { get; set; }
        public DateTime BatchDate { get; set; }
        public int RecordCount { get; set; }
        public string FileName { get; set; }
        public string UploadDownload { get; set; }
        public bool IsComplete { get; set; }
        public string Message { get; set; }
        public string InterfaceFileVersion { get; set; }
        public string SourceSystem { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSafetyNetLogBatch
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSafetyNetLogBatchDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LogID", SqlDbType.Int, LogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LogID = dt.GetDataCellValue(0, "LogID").ToInt32();
                    BatchNumber = dt.GetDataCellValue(0, "BatchNumber").ToInt32();
                    BatchDate = dt.GetDataCellValue(0, "BatchDate").ToDateTime();
                    RecordCount = dt.GetDataCellValue(0, "RecordCount").ToInt32();
                    FileName = dt.GetDataCellValue(0, "FileName");
                    UploadDownload = dt.GetDataCellValue(0, "UploadDownload");
                    IsComplete = dt.GetDataCellValue(0, "IsComplete").ToBoolean();
                    Message = dt.GetDataCellValue(0, "Message");
                    InterfaceFileVersion = dt.GetDataCellValue(0, "InterfaceFileVersion");
                    SourceSystem = dt.GetDataCellValue(0, "SourceSystem");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatch.SelectSafetyNetLogBatchDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SafetyNetLogBatch for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SafetyNetLogBatch> GetListSearch(string searchValue)
        {
            List<SafetyNetLogBatch> list = new List<SafetyNetLogBatch>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSafetyNetLogBatchListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SafetyNetLogBatch
                            {
                                LogID = d.Field<int>("LogID"),
                                BatchNumber = d.Field<int>("BatchNumber"),
                                BatchDate = d.Field<DateTime>("BatchDate"),
                                RecordCount = d.Field<int>("RecordCount"),
                                FileName = d.Field<string>("FileName"),
                                UploadDownload = d.Field<string>("UploadDownload"),
                                IsComplete = d.Field<bool>("IsComplete"),
                                Message = d.Field<string>("Message"),
                                InterfaceFileVersion = d.Field<string>("InterfaceFileVersion"),
                            }).ToList<SafetyNetLogBatch>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatch.SelectSafetyNetLogBatchListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetLastBatchSequenceNumberToday()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("GetSafetyNetLogBatchLastBatchSequenceNumberToday", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BatchNumber", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["BatchNumber"].Value != DBNull.Value)
                    {
                        BatchNumber = (int)sqlManager.CurrentCommand.Parameters["BatchNumber"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatch.GetSafetyNetLogBatchLastBatchSequenceNumberToday");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SafetyNetLogBatch
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSafetyNetLogBatch", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LogID", SqlDbType.Int, LogID),
                    SQL.SQLParameter("BatchNumber", SqlDbType.Int, BatchNumber),
                    SQL.SQLParameter("BatchDate", SqlDbType.DateTime, BatchDate),
                    SQL.SQLParameter("RecordCount", SqlDbType.Int, RecordCount),
                    SQL.SQLParameter("FileName", SqlDbType.VarChar, FileName),
                    SQL.SQLParameter("UploadDownload", SqlDbType.VarChar, UploadDownload),
                    SQL.SQLParameter("IsComplete", SqlDbType.Bit, IsComplete),
                    SQL.SQLParameter("Message", SqlDbType.VarChar, Message),
                    SQL.SQLParameter("LogIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("InterfaceFileVersion", SqlDbType.VarChar, InterfaceFileVersion),
                    SQL.SQLParameter("SourceSystem", SqlDbType.VarChar, SourceSystem),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LogIDOut"].Value != DBNull.Value)
                        {
                            LogID = (int)sqlManager.CurrentCommand.Parameters["LogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatch.InsertUpdateSafetyNetLogBatch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SafetyNetLogBatch
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSafetyNetLogBatch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LogID", SqlDbType.Int, LogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SafetyNetLogBatch.DeleteSafetyNetLogBatch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}