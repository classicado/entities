using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQAwardingFile : EntityBase
    {
        #region Properties

        public int RFQAwardingFileID { get; set; }
        public int RFQID { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public Guid CSDRFQCode { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public int CreatedUserID { get; set; }
        public int MDRFQEvaluationSupportDocumentTypeID { get; set; }
        public string RFQEvaluationSupportDocumentTypeTitle { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQAwardingFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAwardingFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQAwardingFileID = dt.GetDataCellValue(0, "RFQAwardingFileID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MDRFQEvaluationSupportDocumentTypeID = dt.GetDataCellValue(0, "MDRFQEvaluationSupportDocumentTypeID").ToInt32();
                    RFQEvaluationSupportDocumentTypeTitle = dt.GetDataCellValue(0, "RFQEvaluationSupportDocumentTypeTitle");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.SelectRFQAwardingFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQAwardingFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQAwardingFile> GetListSearch(string searchValue)
        {
            List<RFQAwardingFile> list = new List<RFQAwardingFile>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAwardingFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQAwardingFile
                            {
                                RFQAwardingFileID = d.Field<int>("RFQAwardingFileID"),
                                RFQID = d.Field<int>("RFQID"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                MDRFQEvaluationSupportDocumentTypeID = d.Field<int>("MDRFQEvaluationSupportDocumentTypeID"),
                                RFQEvaluationSupportDocumentTypeTitle = d.Field<string>("RFQEvaluationSupportDocumentTypeTitle"),
                                
                            }).ToList<RFQAwardingFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.SelectRFQAwardingFileListSearch");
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
        /// Inserts or updates the specified RFQAwardingFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQAwardingFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MDRFQEvaluationSupportDocumentTypeID", SqlDbType.Int, MDRFQEvaluationSupportDocumentTypeID),
                    SQL.SQLParameter("RFQEvaluationSupportDocumentTypeTitle", SqlDbType.VarChar, RFQEvaluationSupportDocumentTypeTitle),
                    SQL.SQLParameter("RFQAwardingFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQAwardingFileIDOut"].Value != DBNull.Value)
                        {
                            RFQAwardingFileID = (int)sqlManager.CurrentCommand.Parameters["RFQAwardingFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.InsertUpdateRFQAwardingFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQAwardingFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQAwardingFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.DeleteRFQAwardingFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}