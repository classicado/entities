using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class BulkFile : EntityBase 
    {
        #region Properties

        public int BulkFileID { get; set; }
        public string FileName { get; set; }
        public int FileNumber { get; set; }
        public int BatchNumber { get; set; }
        public int Version { get; set; }
        public string BulkType { get; set; }
        public bool ReturnContacts { get; set; }
        public bool ReturnAddresses { get; set; }
        public bool ReturnBankAccounts { get; set; }
        public bool ReturnCommodities { get; set; }
        public string XMLFileSize { get; set; }
        public string ZipFileSize { get; set; }
        public bool IsFileCreated { get; set; }
        public bool IsFileMovedToDestination { get; set; }
        public bool IsArchived { get; set; }
        public string SupplierCount { get; set; }
        public string WriteDuration { get; set; }
        public string CompressionDuration { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        public int BulkFileJobID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedBulkFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileID", SqlDbType.Int, BulkFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BulkFileID = dt.GetDataCellValue(0, "BulkFileID").ToInt32();
                    FileName = dt.GetDataCellValue(0, "FileName");
                    FileNumber = dt.GetDataCellValue(0, "FileNumber").ToInt32();
                    Version = dt.GetDataCellValue(0, "Version").ToInt32();
                    BulkType = dt.GetDataCellValue(0, "BulkType");
                    ReturnContacts = dt.GetDataCellValue(0, "ReturnContacts").ToBoolean();
                    ReturnAddresses = dt.GetDataCellValue(0, "ReturnAddresses").ToBoolean();
                    ReturnBankAccounts = dt.GetDataCellValue(0, "ReturnBankAccounts").ToBoolean();
                    ReturnCommodities = dt.GetDataCellValue(0, "ReturnCommodities").ToBoolean();
                    XMLFileSize = dt.GetDataCellValue(0, "XMLFileSize");
                    ZipFileSize = dt.GetDataCellValue(0, "ZipFileSize");
                    IsFileCreated = dt.GetDataCellValue(0, "IsFileCreated").ToBoolean();
                    IsFileMovedToDestination = dt.GetDataCellValue(0, "IsFileMovedToDestination").ToBoolean();
                    IsArchived = dt.GetDataCellValue(0, "IsArchived").ToBoolean();
                    SupplierCount = dt.GetDataCellValue(0, "SupplierCount");
                    WriteDuration = dt.GetDataCellValue(0, "WriteDuration");
                    CompressionDuration = dt.GetDataCellValue(0, "CompressionDuration");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    BulkFileJobID = dt.GetDataCellValue(0, "BulkFileJobID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFile.SelectBulkFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Selects a list of all BulkFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<BulkFile> GetBulkFileList()
        {
            List<BulkFile> list = new List<BulkFile>();
             
            try
            { 
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileList", CommandType.StoredProcedure, new List<SqlParameter>() { 
                    SQL.SQLParameter("BatchNumber", SqlDbType.Int, BatchNumber), 
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID) 
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BulkFile
                            {
                                BulkFileID = d.Field<int>("BulkFileID"),
                                FileName = d.Field<string>("FileName"),
                                FileNumber = d.Field<int>("FileNumber"),
                                BatchNumber = d.Field<int>("BatchNumber"),
                                Version = d.Field<int>("Version"),
                                BulkType = d.Field<string>("BulkType"),
                                ReturnContacts = d.Field<bool>("ReturnContacts"),
                                ReturnAddresses = d.Field<bool>("ReturnAddresses"),
                                ReturnBankAccounts = d.Field<bool>("ReturnBankAccounts"),
                                ReturnCommodities = d.Field<bool>("ReturnCommodities"),
                                XMLFileSize = d.Field<string>("XMLFileSize"),
                                ZipFileSize = d.Field<string>("ZipFileSize"),
                                IsFileCreated = d.Field<bool>("IsFileCreated"),
                                IsFileMovedToDestination = d.Field<bool>("IsFileMovedToDestination"),
                                IsArchived = d.Field<bool>("IsArchived"),
                                SupplierCount = d.Field<string>("SupplierCount"),
                                WriteDuration = d.Field<string>("WriteDuration"),
                                CompressionDuration = d.Field<string>("CompressionDuration"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                BulkFileJobID = d.Field<int>("BulkFileJobID"),

                            }).ToList<BulkFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFile.SelectBulkFileListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        /// <summary>
        /// Selects a list of all BulkFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<BulkFile> GetListSearch(string searchValue)
        {
            List<BulkFile> list = new List<BulkFile>();
             
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BulkFile
                            {
                                BulkFileID = d.Field<int>("BulkFileID"),
                                FileName = d.Field<string>("FileName"),
                                FileNumber = d.Field<int>("FileNumber"),
                                BatchNumber = d.Field<int>("BatchNumber"),
                                Version = d.Field<int>("Version"),
                                BulkType = d.Field<string>("BulkType"),
                                ReturnContacts = d.Field<bool>("ReturnContacts"),
                                ReturnAddresses = d.Field<bool>("ReturnAddresses"),
                                ReturnBankAccounts = d.Field<bool>("ReturnBankAccounts"),
                                ReturnCommodities = d.Field<bool>("ReturnCommodities"),
                                XMLFileSize = d.Field<string>("XMLFileSize"),
                                ZipFileSize = d.Field<string>("ZipFileSize"),
                                IsFileCreated = d.Field<bool>("IsFileCreated"),
                                IsFileMovedToDestination = d.Field<bool>("IsFileMovedToDestination"),
                                IsArchived = d.Field<bool>("IsArchived"),
                                SupplierCount = d.Field<string>("SupplierCount"),
                                WriteDuration = d.Field<string>("WriteDuration"),
                                CompressionDuration = d.Field<string>("CompressionDuration"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                BulkFileJobID = d.Field<int>("BulkFileJobID"),
                                
                            }).ToList<BulkFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFile.SelectBulkFileListSearch");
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
        /// Inserts or updates the specified BulkFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateBulkFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BulkFileID", SqlDbType.Int, BulkFileID),
                    SQL.SQLParameter("FileName", SqlDbType.VarChar, FileName),
                    SQL.SQLParameter("FileNumber", SqlDbType.Int, FileNumber),
                    SQL.SQLParameter("Version", SqlDbType.Int, Version),
                    SQL.SQLParameter("BulkType", SqlDbType.VarChar, BulkType),
                    SQL.SQLParameter("ReturnContacts", SqlDbType.Bit, ReturnContacts),
                    SQL.SQLParameter("ReturnAddresses", SqlDbType.Bit, ReturnAddresses),
                    SQL.SQLParameter("ReturnBankAccounts", SqlDbType.Bit, ReturnBankAccounts),
                    SQL.SQLParameter("ReturnCommodities", SqlDbType.Bit, ReturnCommodities),
                    SQL.SQLParameter("XMLFileSize", SqlDbType.VarChar, XMLFileSize),
                    SQL.SQLParameter("ZipFileSize", SqlDbType.VarChar, ZipFileSize),
                    SQL.SQLParameter("IsFileCreated", SqlDbType.Bit, IsFileCreated),
                    SQL.SQLParameter("IsFileMovedToDestination", SqlDbType.Bit, IsFileMovedToDestination),
                    SQL.SQLParameter("IsArchived", SqlDbType.Bit, IsArchived),
                    SQL.SQLParameter("SupplierCount", SqlDbType.VarChar, SupplierCount),
                    SQL.SQLParameter("WriteDuration", SqlDbType.VarChar, WriteDuration),
                    SQL.SQLParameter("CompressionDuration", SqlDbType.VarChar, CompressionDuration),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID),
                    SQL.SQLParameter("BulkFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BulkFileIDOut"].Value != DBNull.Value)
                        {
                            BulkFileID = (int)sqlManager.CurrentCommand.Parameters["BulkFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFile.InsertUpdateBulkFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified BulkFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteBulkFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileID", SqlDbType.Int, BulkFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFile.DeleteBulkFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}