using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class SupplierOrdersFiles : EntityBase
    {
        #region Properties

        public Guid SupplierOrdersFileID { get; set; }
        public string SourceFileName { get; set; }
        public string FileContent { get; set; }
        public int FileSize { get; set; }
        public string ContentType { get; set; }
        public int UserID { get; set; }
        public int MDGovernmentTypeID { get; set; }
        public int RowsTotal { get; set; }
        public int RowsProcessed { get; set; }
        public int RowsFail { get; set; }
        public int RowsTracking { get; set; }
        public DateTime CreatedDate { get; set; }
        public MDGovernmentType GovernmentType { get; set; }
        public string LastStatusName { get; set; }
        public string LastStatusCode { get; set; }
        public int ErrorCount { get; set; }

        #endregion

        public SupplierOrdersFiles()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSupplierOrdersFiles
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFilesDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierOrdersFileID = Guid.Parse(dt.GetDataCellValue(0, "SupplierOrdersFileID"));
                    SourceFileName = dt.GetDataCellValue(0, "SourceFileName");
                    FileContent = dt.GetDataCellValue(0, "FileContent");
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    ContentType = dt.GetDataCellValue(0, "ContentType");
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    RowsTotal = dt.GetDataCellValue(0, "RowsTotal").ToInt32();
                    RowsProcessed = dt.GetDataCellValue(0, "RowsProcessed").ToInt32();
                    RowsFail = dt.GetDataCellValue(0, "RowsFail").ToInt32();
                    RowsTracking = dt.GetDataCellValue(0, "RowsTracking").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.SelectSupplierOrdersFilesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierOrdersFiles for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierOrdersFiles> GetListSearch(string searchValue)
        {
            List<SupplierOrdersFiles> list = new List<SupplierOrdersFiles>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFilesListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierOrdersFiles
                            {
                                SupplierOrdersFileID = d.Field<Guid>("SupplierOrdersFileID"),
                                SourceFileName = d.Field<string>("SourceFileName"),
                                FileSize = d.Field<int>("FileSize"),
                                ContentType = d.Field<string>("ContentType"),
                                UserID = d.Field<int>("UserID"),
                                MDGovernmentTypeID = d.Field<int>("MDGovernmentTypeID"),
                                RowsTotal = d.Field<int>("RowsTotal"),
                                RowsProcessed = d.Field<int>("RowsProcessed"),
                                RowsFail = d.Field<int>("RowsFail"),
                                RowsTracking = d.Field<int>("RowsTracking"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                ErrorCount = d.Field<int>("ErrorCount"),
                                LastStatusCode = d.Field<string>("LastStatusCode"),
                                LastStatusName = d.Field<string>("LastStatusName"),
                                GovernmentType = new MDGovernmentType(d.Field<int>("MDGovernmentTypeID")),
                            }).ToList<SupplierOrdersFiles>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.SelectSupplierOrdersFilesListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetTrackingDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFilesTrackingDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    SupplierOrdersFileID = Guid.Parse(dt.GetDataCellValue(0, "SupplierOrdersFileID"));
                    RowsTotal = dt.GetDataCellValue(0, "RowsTotal").ToInt32();
                    RowsProcessed = dt.GetDataCellValue(0, "RowsProcessed").ToInt32();
                    RowsFail = dt.GetDataCellValue(0, "RowsFail").ToInt32();
                    RowsTracking = dt.GetDataCellValue(0, "RowsTracking").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.GetSupplierOrdersFilesTrackingDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SupplierOrdersFiles
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierOrdersFiles", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("SourceFileName", SqlDbType.VarChar, SourceFileName),
                    SQL.SQLParameter("FileContent", SqlDbType.Text, FileContent),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("ContentType", SqlDbType.VarChar, ContentType),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("RowsTotal", SqlDbType.Int, RowsTotal),
                    SQL.SQLParameter("RowsProcessed", SqlDbType.Int, RowsProcessed),
                    SQL.SQLParameter("RowsFail", SqlDbType.Int, RowsFail),
                    SQL.SQLParameter("RowsTracking", SqlDbType.Int, RowsTracking),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("SupplierOrdersFileIDOut", SqlDbType.UniqueIdentifier, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SupplierOrdersFileIDOut"].Value != DBNull.Value)
                        {
                            SupplierOrdersFileID = (Guid)sqlManager.CurrentCommand.Parameters["SupplierOrdersFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.InsertUpdateSupplierOrdersFiles");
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
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierOrdersFileTracking", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("RowsTracking", SqlDbType.Int, RowsTracking),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.AddUpdateSupplierOrdersFileTracking");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SupplierOrdersFiles
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierOrdersFiles", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFiles.DeleteSupplierOrdersFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}