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
    public class COPOutputFile : EntityBase
    {
        #region Properties

        public int COPOutputFileID { get; set; }
        public string FileName { get; set; }
        public DateTime UploadDate { get; set; }
        public int RowCount { get; set; }
        public DateTime GenerateDate { get; set; }
        public int OrganofStateID { get; set; }
        public int IsDownloaded { get; set; }
        public int COPInputFileID { get; set; }
        public string FileSize { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public int IsDeleted { get; set; }

        #endregion
        public COPOutputFile()
        {
            sqlManager = new SqlDataManager("DB_CSD_COP", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedCOPOutputFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPOutputFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPOutputFileID", SqlDbType.Int, COPOutputFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    COPOutputFileID = dt.GetDataCellValue(0, "COPOutputFileID").ToInt32();
                    FileName = dt.GetDataCellValue(0, "FileName");
                    UploadDate = dt.GetDataCellValue(0, "UploadDate").ToDateTime();
                    RowCount = dt.GetDataCellValue(0, "RowCount").ToInt32();
                    GenerateDate = dt.GetDataCellValue(0, "GenerateDate").ToDateTime();
                    OrganofStateID = dt.GetDataCellValue(0, "OrganofStateID").ToInt32();
                    IsDownloaded = dt.GetDataCellValue(0, "IsDownloaded").ToInt32();
                    COPInputFileID = dt.GetDataCellValue(0, "COPInputFileID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPOutputFile.SelectCOPOutputFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all COPOutputFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<COPOutputFile> GetListSearch(string searchValue)
        {
            List<COPOutputFile> list = new List<COPOutputFile>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPOutputFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new COPOutputFile
                            {
                                COPOutputFileID = d.Field<int>("COPOutputFileID"),
                                FileName = d.Field<string>("FileName"),
                                UploadDate = d.Field<DateTime>("UploadDate"),
                                RowCount = d.Field<int>("RowCount"),
                                GenerateDate = d.Field<DateTime>("GenerateDate"),
                                OrganofStateID = d.Field<int>("OrganofStateID"),
                                IsDownloaded = d.Field<int>("IsDownloaded"),
                                COPInputFileID = d.Field<int>("COPInputFileID"),
                                FileSize = d.Field<string>("FileSize"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                IsDeleted = d.Field<int>("IsDeleted"),
                                
                            }).ToList<COPOutputFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPOutputFile.SelectCOPOutputFileListSearch");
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
        /// Inserts or updates the specified COPOutputFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateCOPOutputFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("COPOutputFileID", SqlDbType.Int, COPOutputFileID),
                    SQL.SQLParameter("FileName", SqlDbType.VarChar, FileName),
                    SQL.SQLParameter("UploadDate", SqlDbType.DateTime, UploadDate),
                    SQL.SQLParameter("RowCount", SqlDbType.Int, RowCount),
                    SQL.SQLParameter("GenerateDate", SqlDbType.DateTime, GenerateDate),
                    SQL.SQLParameter("OrganofStateID", SqlDbType.Int, OrganofStateID),
                    SQL.SQLParameter("IsDownloaded", SqlDbType.Int, IsDownloaded),
                    SQL.SQLParameter("COPInputFileID", SqlDbType.Int, COPInputFileID),
                    SQL.SQLParameter("FileSize", SqlDbType.VarChar, FileSize),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Int, IsDeleted),
                    SQL.SQLParameter("COPOutputFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["COPOutputFileIDOut"].Value != DBNull.Value)
                        {
                            COPOutputFileID = (int)sqlManager.CurrentCommand.Parameters["COPOutputFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPOutputFile.InsertUpdateCOPOutputFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified COPOutputFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteCOPOutputFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPOutputFileID", SqlDbType.Int, COPOutputFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPOutputFile.DeleteCOPOutputFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}