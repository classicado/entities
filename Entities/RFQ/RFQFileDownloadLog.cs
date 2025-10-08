using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFileDownloadLogEntity : EntityBase
    {
        #region Properties

        public int RFQFileDownloadLogID { get; set; }
        public int RFQEvaluationFileDownloadLogID { get; set; }
        public int RFQFileID { get; set; }
        public int RFQID { get; set; }
        public int RFQAwardingFileID { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }

        #endregion

        public RFQFileDownloadLogEntity()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFileDownloadLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFileDownloadLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFileDownloadLogID", SqlDbType.Int, RFQFileDownloadLogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFileDownloadLogID = dt.GetDataCellValue(0, "RFQFileDownloadLogID").ToInt32();
                    RFQFileID = dt.GetDataCellValue(0, "RFQFileID").ToInt32();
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
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RFQFileDownloadLog.SelectRFQFileDownloadLogDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFileDownloadLog for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFileDownloadLogEntity> GetListSearch(string searchValue)
        {
            List<RFQFileDownloadLogEntity> list = new List<RFQFileDownloadLogEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFileDownloadLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFileDownloadLogEntity
                            {
                                RFQFileDownloadLogID = d.Field<int>("RFQFileDownloadLogID"),
                                RFQFileID = d.Field<int>("RFQFileID"),
                                RFQID = d.Field<int>("RFQID"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<RFQFileDownloadLogEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RFQFileDownloadLog.SelectRFQFileDownloadLogListSearch");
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
        /// Inserts or updates the specified RFQFileDownloadLog
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFileDownloadLog", CommandType.StoredProcedure, new List<SqlParameter>() 
                {
                    SQL.SQLParameter("RFQFileDownloadLogID", SqlDbType.Int, RFQFileDownloadLogID),
                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("RFQFileDownloadLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFileDownloadLogIDOut"].Value != DBNull.Value)
                        {
                            RFQFileDownloadLogID = (int)sqlManager.CurrentCommand.Parameters["RFQFileDownloadLogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RFQFileDownloadLog.InsertUpdateRFQFileDownloadLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        // AddUpdate method


        public void AddUpdateEvaluationDocumnets() // AddUpdate :  AddUpdateEvaluationDocumnets
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluationFileDownloadLog", CommandType.StoredProcedure, new List<SqlParameter>() // AddUpdateRFQFileDownloadLog : AddUpdateRFQEvaluationFileDownloadLog
                {
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogID", SqlDbType.Int, RFQFileDownloadLogID),
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("RFQEvaluationFileDownloadLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output),


                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RFQEvaluationFileDownloadLogIDOut"].Value != DBNull.Value)
                    {
                        RFQFileDownloadLogID = (int)sqlManager.CurrentCommand.Parameters["RFQEvaluationFileDownloadLogIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RFQFileDownloadLog.InsertUpdateRFQEvaluationFileDownloadLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }




        // ends...




        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFileDownloadLog
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFileDownloadLog", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFileDownloadLogID", SqlDbType.Int, RFQFileDownloadLogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RFQFileDownloadLog.DeleteRFQFileDownloadLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}