using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQEvaluationFileDownloadLog : EntityBase
    {
        #region Properties

        public int RFQEvaluationFileDownloadLogID { get; set; }
        public int RFQAwardingFileID { get; set; }
        public int RFQID { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQEvaluationFileDownloadLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationFileDownloadLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogID", SqlDbType.Int, RFQEvaluationFileDownloadLogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQEvaluationFileDownloadLogID = dt.GetDataCellValue(0, "RFQEvaluationFileDownloadLogID").ToInt32();
                    RFQAwardingFileID = dt.GetDataCellValue(0, "RFQAwardingFileID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluationFileDownloadLog.SelectRFQEvaluationFileDownloadLogDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQEvaluationFileDownloadLog for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQEvaluationFileDownloadLog> GetListSearch(string searchValue)
        {
            List<RFQEvaluationFileDownloadLog> list = new List<RFQEvaluationFileDownloadLog>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationFileDownloadLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQEvaluationFileDownloadLog
                            {
                                RFQEvaluationFileDownloadLogID = d.Field<int>("RFQEvaluationFileDownloadLogID"),
                                RFQAwardingFileID = d.Field<int>("RFQAwardingFileID"),
                                RFQID = d.Field<int>("RFQID"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<RFQEvaluationFileDownloadLog>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluationFileDownloadLog.SelectRFQEvaluationFileDownloadLogListSearch");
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
        /// Inserts or updates the specified RFQEvaluationFileDownloadLog
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluationFileDownloadLog", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogID", SqlDbType.Int, RFQEvaluationFileDownloadLogID),
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQEvaluationFileDownloadLogIDOut"].Value != DBNull.Value)
                        {
                            RFQEvaluationFileDownloadLogID = (int)sqlManager.CurrentCommand.Parameters["RFQEvaluationFileDownloadLogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluationFileDownloadLog.InsertUpdateRFQEvaluationFileDownloadLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQEvaluationFileDownloadLog
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQEvaluationFileDownloadLog", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogID", SqlDbType.Int, RFQEvaluationFileDownloadLogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluationFileDownloadLog.DeleteRFQEvaluationFileDownloadLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}