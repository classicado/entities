using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class GovernmentEmployeeFiles: EntityBase
    {
        #region Properties

        public Guid GovernmentEmployeeFileID { get; set; }
        public string SourceFileName { get; set; }
        public string FileContent { get; set; }
        public int FileSize { get; set; }
        public string ContentType { get; set; }
        public int UserID { get; set; }
        public int MDGovernmentTypeID { get; set; }
        public string Period { get; set; }
        public int RowsTotal { get; set; }
        public int RowsProcessed { get; set; }
        public int RowsFail { get; set; }
        public int RowsTracking { get; set; }
        public DateTime CreatedDate { get; set; }
        public MDGovernmentType GovernmentType { get; set; }
        public string LastStatusName { get; set; }
        public string LastStatusCode { get; set; }
        public int ErrorCount { get; set; }

        public GovernmentEmployeeFiles()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployeeFiles
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFilesDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    GovernmentEmployeeFileID = Guid.Parse(dt.GetDataCellValue(0, "GovernmentEmployeeFileID"));
                    SourceFileName = dt.GetDataCellValue(0, "SourceFileName");
                    FileContent = dt.GetDataCellValue(0, "FileContent");
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    ContentType = dt.GetDataCellValue(0, "ContentType");
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    Period = dt.GetDataCellValue(0, "Period");
                    RowsTotal = dt.GetDataCellValue(0, "RowsTotal").ToInt32();
                    RowsProcessed = dt.GetDataCellValue(0, "RowsProcessed").ToInt32();
                    RowsFail = dt.GetDataCellValue(0, "RowsFail").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    RowsTracking = dt.GetDataCellValue(0, "RowsTracking").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.SelectGovernmentEmployeeFilesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetTrackingDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFilesTrackingDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    GovernmentEmployeeFileID = Guid.Parse(dt.GetDataCellValue(0, "GovernmentEmployeeFileID"));
                    RowsTotal = dt.GetDataCellValue(0, "RowsTotal").ToInt32();
                    RowsProcessed = dt.GetDataCellValue(0, "RowsProcessed").ToInt32();
                    RowsFail = dt.GetDataCellValue(0, "RowsFail").ToInt32();
                    RowsTracking = dt.GetDataCellValue(0, "RowsTracking").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.SelectGovernmentEmployeeFilesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployeeFiles for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployeeFiles> GetListSearch(string searchValue)
        {
            List<GovernmentEmployeeFiles> list = new List<GovernmentEmployeeFiles>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFilesListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployeeFiles
                            {
                                GovernmentEmployeeFileID = d.Field<Guid>("GovernmentEmployeeFileID"),
                                SourceFileName = d.Field<string>("SourceFileName"),
                                FileSize = d.Field<int>("FileSize"),
                                ContentType = d.Field<string>("ContentType"),
                                UserID = d.Field<int>("UserID"),
                                MDGovernmentTypeID = d.Field<int>("MDGovernmentTypeID"),
                                Period = d.Field<string>("Period"),
                                RowsTotal = d.Field<int>("RowsTotal"),
                                RowsProcessed = d.Field<int>("RowsProcessed"),
                                RowsFail = d.Field<int>("RowsFail"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                ErrorCount = d.Field<int>("ErrorCount"),
                                LastStatusCode = d.Field<string>("LastStatusCode"),
                                LastStatusName = d.Field<string>("LastStatusName"),
                                GovernmentType = new MDGovernmentType(d.Field<int>("MDGovernmentTypeID")),
                                RowsTracking = d.Field<int>("RowsTracking"),
                            }).ToList<GovernmentEmployeeFiles>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.SelectGovernmentEmployeeFilesListSearch");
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
        /// Inserts or updates the specified GovernmentEmployeeFiles
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateGovernmentEmployeeFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("SourceFileName", SqlDbType.VarChar, SourceFileName),
                    SQL.SQLParameter("FileContent", SqlDbType.Text, FileContent),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("ContentType", SqlDbType.VarChar, ContentType),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("Period", SqlDbType.VarChar, Period),
                    SQL.SQLParameter("RowsTotal", SqlDbType.Int, RowsTotal),
                    SQL.SQLParameter("RowsProcessed", SqlDbType.Int, RowsProcessed),
                    SQL.SQLParameter("RowsFail", SqlDbType.Int, RowsFail),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("GovernmentEmployeeFileIDOut", SqlDbType.UniqueIdentifier, 4, ParameterDirection.Output),
                    SQL.SQLParameter("RowsTracking", SqlDbType.Int, RowsTracking),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileIDOut"].Value != DBNull.Value)
                    {
                        GovernmentEmployeeFileID = (Guid)sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.InsertUpdateGovernmentEmployeeFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified GovernmentEmployeeFiles
        /// </summary>
        public void UpdateTracking()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateGovernmentEmployeeFileTracking", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("RowsTracking", SqlDbType.Int, RowsTracking),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.UpdateGovernmentEmployeeFileTracking");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified GovernmentEmployeeFiles
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteGovernmentEmployeeFiles", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFiles.DeleteGovernmentEmployeeFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
