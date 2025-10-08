using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFECriteriaSupportingEvidenceResponseFile : EntityBase
    {
        public RFQFECriteriaSupportingEvidenceResponseFile()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
        }

        #region Properties

        public int RFQFECriteriaSupportingEvidenceResponseFileID { get; set; }
        public int RFQFECriteriaSupportingEvidenceResponseID { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public string CreatedByUserEmail { get; set; }
        public string EditedByUserEmail { get; set; }
        public DateTime EditedDate { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFECriteriaSupportingEvidenceResponseFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceResponseFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseFileID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFECriteriaSupportingEvidenceResponseFileID = dt.GetDataCellValue(0, "RFQFECriteriaSupportingEvidenceResponseFileID").ToInt32();
                    RFQFECriteriaSupportingEvidenceResponseID = dt.GetDataCellValue(0, "RFQFECriteriaSupportingEvidenceResponseID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CreatedByUserEmail = dt.GetDataCellValue(0, "CreatedByUserEmail");
                    EditedByUserEmail = dt.GetDataCellValue(0, "EditedByUserEmail");
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    DeletedByUserEmail = dt.GetDataCellValue(0, "DeletedByUserEmail");
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponseFile.SelectRFQFECriteriaSupportingEvidenceResponseFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFECriteriaSupportingEvidenceResponseFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFECriteriaSupportingEvidenceResponseFile> GetListSearch(string searchValue)
        {
            List<RFQFECriteriaSupportingEvidenceResponseFile> list = new List<RFQFECriteriaSupportingEvidenceResponseFile>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceResponseFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFECriteriaSupportingEvidenceResponseFile
                            {
                                RFQFECriteriaSupportingEvidenceResponseFileID = d.Field<int>("RFQFECriteriaSupportingEvidenceResponseFileID"),
                                RFQFECriteriaSupportingEvidenceResponseID = d.Field<int>("RFQFECriteriaSupportingEvidenceResponseID"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQFECriteriaSupportingEvidenceResponseFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponseFile.SelectRFQFECriteriaSupportingEvidenceResponseFileListSearch");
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
        /// Inserts or updates the specified RFQFECriteriaSupportingEvidenceResponseFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFECriteriaSupportingEvidenceResponseFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseFileID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseFileID),
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceResponseFileIDOut"].Value != DBNull.Value)
                        {
                            RFQFECriteriaSupportingEvidenceResponseFileID = (int)sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceResponseFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponseFile.InsertUpdateRFQFECriteriaSupportingEvidenceResponseFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFECriteriaSupportingEvidenceResponseFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFECriteriaSupportingEvidenceResponseFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseFileID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponseFile.DeleteRFQFECriteriaSupportingEvidenceResponseFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}