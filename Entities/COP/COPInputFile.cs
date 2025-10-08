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
    public class COPInputFileEntity : EntityBase
    {
        #region Properties
        public int COPInputFileID { get; set; }
        public int COPOutputFileID { get; set; }
        public string FileName { get; set; }
        public DateTime UploadDate { get; set; }
        public int RowCount { get; set; }
        public int CountErrorRows { get; set; }
        public int CountSuccessRows { get; set; }
        public DateTime GenerateDate { get; set; }
        public int OrganofStateID { get; set; }
        public int IsGenerated { get; set; }
        public int FileSize { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public int IsDeleted { get; set; }

        #endregion
         
        public COPInputFileEntity()
        {
            sqlManager = new SqlDataManager("DB_CSD_COP", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedCOPInputFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPInputFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPInputFileID", SqlDbType.Int, COPInputFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    COPInputFileID = dt.GetDataCellValue(0, "COPInputFileID").ToInt32();
                    FileName = dt.GetDataCellValue(0, "FileName");
                    UploadDate = dt.GetDataCellValue(0, "UploadDate").ToDateTime();
                    RowCount = dt.GetDataCellValue(0, "RowCount").ToInt32();
                    CountErrorRows = dt.GetDataCellValue(0, "CountErrorRows").ToInt32();
                    CountSuccessRows = dt.GetDataCellValue(0, "CountSuccessRows").ToInt32();
                    GenerateDate = dt.GetDataCellValue(0, "GenerateDate").ToDateTime();
                    OrganofStateID = dt.GetDataCellValue(0, "OrganofStateID").ToInt32();
                    IsGenerated = dt.GetDataCellValue(0, "IsGenerated").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFile.SelectCOPInputFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all COPInputFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<COPInputFileEntity> GetListSearch(string searchValue)
        {
            List<COPInputFileEntity> list = new List<COPInputFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPInputFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new COPInputFileEntity
                            {
                                COPInputFileID = d.Field<int>("COPInputFileID"),
                                FileName = d.Field<string>("FileName"),
                                UploadDate = d.Field<DateTime>("UploadDate"),
                                RowCount = d.Field<int>("RowCount"),
                                CountErrorRows = d.Field<int>("CountErrorRows"),
                                CountSuccessRows = d.Field<int>("CountSuccessRows"),
                                GenerateDate = d.Field<DateTime>("GenerateDate"),
                                OrganofStateID = d.Field<int>("OrganofStateID"),
                                IsGenerated = d.Field<int>("IsGenerated"),
                                FileSize = d.Field<int>("FileSize"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                IsDeleted = d.Field<int>("IsDeleted"),
                                COPOutputFileID = d.Field<int>("COPOutputFileID")
                            }).ToList<COPInputFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFile.SelectCOPInputFileListSearch");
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
        /// Inserts or updates the specified COPInputFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateCOPInputFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("COPInputFileID", SqlDbType.Int, COPInputFileID),
                    SQL.SQLParameter("FileName", SqlDbType.VarChar, FileName),
                    SQL.SQLParameter("UploadDate", SqlDbType.DateTime, UploadDate),
                    SQL.SQLParameter("RowCount", SqlDbType.Int, RowCount),
                    SQL.SQLParameter("CountErrorRows", SqlDbType.Int, CountErrorRows),
                    SQL.SQLParameter("CountSuccessRows", SqlDbType.Int, CountSuccessRows),
                    SQL.SQLParameter("GenerateDate", SqlDbType.DateTime, GenerateDate),
                    SQL.SQLParameter("OrganofStateID", SqlDbType.Int, OrganofStateID),
                    SQL.SQLParameter("IsGenerated", SqlDbType.Int, IsGenerated),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Int, IsDeleted),
                    SQL.SQLParameter("COPOutputFileID", SqlDbType.Int, COPOutputFileID),
                    SQL.SQLParameter("COPInputFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["COPInputFileIDOut"].Value != DBNull.Value)
                        {
                            COPInputFileID = (int)sqlManager.CurrentCommand.Parameters["COPInputFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFile.InsertUpdateCOPInputFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified COPInputFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteCOPInputFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPInputFileID", SqlDbType.Int, COPInputFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFile.DeleteCOPInputFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}