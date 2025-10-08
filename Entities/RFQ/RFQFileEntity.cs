using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using System.IO;
using System.Configuration;
using CentralSupplierDatabase.Models.Request;
using Newtonsoft.Json;
using CentralSupplierDatabase.Models.Base;


namespace CentralSupplierDatabase.Entities
{
    public class RFQFileEntity : EntityBase
    {
        #region Properties

        public int RFQFileID { get; set; }
   
        public int RFQAwardingFileID { get; set; }
        public int RFQID { get; set; }
        public int FileSize { get; set; }
        public string UploadedBy { get; set; }
        public string FileSizeKB { get; set; }
        public int fileCount { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public Guid CSDRFQCode { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public int MDRFQStatusID { get; set; }

        public int MDRFQDocumentTypeID { get; set; }
        public string MDRFQDocumentType { get; set; }
        public string MDRFQEvaluationSupportDocumentType { get; set; }
        public bool IsMandatoryDocument { get; set; }
        public string RFQDocumentTypeTitle { get; set; }
        public string CreatedBy { get; set; }

        public int MDRFQEvaluationSupportDocumentTypeID { get; set; }
        public string RFQEvaluationSupportDocumentTypeTitle { get; set; }



        #endregion


        public RFQFileEntity()
        {
            //sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    RFQFileID = dt.GetDataCellValue(0, "RFQFileID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileSizeKB = (FileSize > 0) ? String.Format("{0:0.00}", (FileSize / 1024.00)) + " KB" : "0 KB"; //Removed Uplodedby and file count here..           
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();

                    RFQDocumentTypeTitle = dt.GetDataCellValue(0, "RFQDocumentTypeTitle");
                    IsMandatoryDocument = dt.GetDataCellValue(0, "IsMandatoryDocument").ToBoolean();
                    MDRFQDocumentTypeID = dt.GetDataCellValue(0, "MDRFQDocumentTypeID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.SelectRFQFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        // GetDetails : GetRFQEvaluationDetails


        public void GetRFQEvaluationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    RFQAwardingFileID = dt.GetDataCellValue(0, "RFQAwardingFileID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileSizeKB = (FileSize > 0) ? String.Format("{0:0.00}", (FileSize / 1024.00)) + " KB" : "0 KB";
                    UploadedBy = dt.GetDataCellValue(0, "UploadedBy").ToString();  //Just Added this line..... 
                    fileCount = dt.GetDataCellValue(0, "fileCount").ToInt32();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.SelectRFQFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        //



        /// <summary>
        /// Selects a list of all RFQFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFileEntity> GetListSearch(string searchValue)
        {
            List<RFQFileEntity> list = new List<RFQFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                foreach (DataRow rrow in dt.Rows)
                {
                    RFQFileEntity d = new RFQFileEntity();

                    d.RFQFileID = (rrow["RFQFileID"] != DBNull.Value) ? (int)rrow["RFQFileID"] : 0;

                    d.RFQID = (rrow["RFQID"] != DBNull.Value) ? (int)rrow["RFQID"] : 0;

                    d.FileSize = (rrow["FileSize"] != DBNull.Value) ? (int)rrow["FileSize"] : 0;

                    d.FileURL = (rrow["FileURL"] != DBNull.Value) ? (string)rrow["FileURL"] : "";

                    d.CreatedUserID = (rrow["CreatedUserID"] != DBNull.Value) ? (int)rrow["CreatedUserID"] : 0;

                    d.CreatedDate = (rrow["CreatedDate"] != DBNull.Value) ? (DateTime)rrow["CreatedDate"] : DateTime.Parse("1900/01/01");

                    d.EditUserID = (rrow["CreatedUserID"] != DBNull.Value) ? (int)rrow["CreatedUserID"] : 0;

                    d.EditDate = (rrow["EditDate"] != DBNull.Value) ? (DateTime)rrow["EditDate"] : DateTime.Parse("1900/01/01");

                    d.Deleted = (rrow["Deleted"] != DBNull.Value) ? (Boolean)rrow["Deleted"] : false;

                    d.MDRFQStatusID = (rrow["MDRFQStatusID"] != DBNull.Value) ? (int)rrow["MDRFQStatusID"] : 0;
                     
                    d.RFQDocumentTypeTitle = (rrow["RFQDocumentTypeTitle"] != DBNull.Value) ? (string)rrow["RFQDocumentTypeTitle"] : "";
                    d.IsMandatoryDocument = (rrow["IsMandatoryDocument"] != DBNull.Value) ? (Boolean)rrow["IsMandatoryDocument"] : false;
                    d.MDRFQDocumentTypeID = (rrow["MDRFQDocumentTypeID"] != DBNull.Value) ? (int)rrow["MDRFQDocumentTypeID"] : 0;
                    d.CreatedBy = (rrow["CreatedBy"] != DBNull.Value) ? (string)rrow["CreatedBy"] : "";

                    d.MDRFQDocumentType = (rrow["MDRFQDocumentType"] != DBNull.Value) ? (string)rrow["MDRFQDocumentType"] : "";


                    d.RFQDocumentTypeTitle = string.IsNullOrEmpty(d.RFQDocumentTypeTitle) ? d.MDRFQDocumentType : "Other : " + d.RFQDocumentTypeTitle;

                    list.Add(d);
                }

                //    if (dt.Rows.Count > 0)
                //    {
                //        list = (from d in dt.AsEnumerable()
                //                select new RFQFileEntity
                //                {
                //                /*    RFQFileID = d.Field<int?>("RFQFileID") ?? 0 ,
                //                    RFQID =  d.Field<int?>("RFQID") ?? 0,
                //                    FileSize = d.Field<int?>("FileSize") ?? 0,
                //                    FileURL = d.Field<string>("FileURL"),
                //                    CreatedUserID = d.Field<int?>("CreatedUserID") ?? 0,
                //                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                //                    EditUserID = d.Field<int?>("EditUserID") ?? 0,
                //                    EditDate = d.Field<DateTime>("EditDate"),
                //                    Deleted = d.Field<bool>("Deleted")
                //                    */


                //                    /*
                //                                       RFQFileID = d.GetDataCellValue(0, "RFQFileID").ToInt32(),
                //                                        RFQID = d.GetDataCellValue(0, "RFQID").ToInt32(),
                //                                        FileSize = t.GetDataCellValue(0, "FileSize").ToInt32(),
                //                                        FileURL = t.GetDataCellValue(0, "FileURL"),
                //                                        CreatedUserID = t.GetDataCellValue(0, "CreatedUserID").ToInt32(),
                //                                        CreatedDate = t.GetDataCellValue(0, "CreatedDate").ToDateTime(),
                //                                        EditUserID = t.GetDataCellValue(0, "EditUserID").ToInt32(),
                //                                        EditDate = t.GetDataCellValue(0, "EditDate").ToDateTime(),
                //                                        Deleted = t.GetDataCellValue(0, "Deleted").ToBoolean(),
                //                                    */

                //        if (!row.IsNull("RFQFileID"))
                //        {
                //            here you can use it safety
                //            long someValue = (long)row["RFQFileID"];
                //        }



                //    }).ToList<RFQFileEntity>();
                //}
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.SelectRFQFileListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        // GetListSearch : GetRFQEvalutionList

        public List<RFQFileEntity> GetRFQEvalutionList(string searchValue)
        {
            List<RFQFileEntity> list = new List<RFQFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() { // GetRFQFileListSearch : GetRFQEvaluationFileListSearch
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                foreach (DataRow rrow in dt.Rows)
                {
                    RFQFileEntity d = new RFQFileEntity();

                    d.RFQAwardingFileID = (rrow["RFQAwardingFileID"] != DBNull.Value) ? (int)rrow["RFQAwardingFileID"] : 0;
 
                    d.RFQID = (rrow["RFQID"] != DBNull.Value) ? (int)rrow["RFQID"] : 0;

                    d.FileSize = (rrow["FileSize"] != DBNull.Value) ? (int)rrow["FileSize"] : 0;

                    d.FileURL = (rrow["FileURL"] != DBNull.Value) ? (string)rrow["FileURL"] : "";
                    d.UploadedBy = (rrow["UploadedBy"] != DBNull.Value) ? (string)rrow["UploadedBy"] : "";

         
                     d.fileCount = (rrow["fileCount"] != DBNull.Value) ? (int)rrow["fileCount"] : 0;
                    d.CreatedUserID = (rrow["CreatedUserID"] != DBNull.Value) ? (int)rrow["CreatedUserID"] : 0;

                    d.CreatedDate = (rrow["CreatedDate"] != DBNull.Value) ? (DateTime)rrow["CreatedDate"] : DateTime.Parse("1900/01/01");

                    d.EditUserID = (rrow["CreatedUserID"] != DBNull.Value) ? (int)rrow["CreatedUserID"] : 0;

                    d.EditDate = (rrow["EditDate"] != DBNull.Value) ? (DateTime)rrow["EditDate"] : DateTime.Parse("1900/01/01");

                    d.Deleted = (rrow["Deleted"] != DBNull.Value) ? (Boolean)rrow["Deleted"] : false;

                    d.RFQEvaluationSupportDocumentTypeTitle = (rrow["RFQEvaluationSupportDocumentTypeTitle"] != DBNull.Value) ? (string)rrow["RFQEvaluationSupportDocumentTypeTitle"] : "";
                    d.MDRFQEvaluationSupportDocumentTypeID = (rrow["MDRFQEvaluationSupportDocumentTypeID"] != DBNull.Value) ? (int)rrow["MDRFQEvaluationSupportDocumentTypeID"] : 0;
                    d.MDRFQEvaluationSupportDocumentType = (rrow["MDRFQEvaluationSupportDocumentType"] != DBNull.Value) ? (string)rrow["MDRFQEvaluationSupportDocumentType"] : "";
                    d.CreatedBy = (rrow["CreatedBy"] != DBNull.Value) ? (string)rrow["CreatedBy"] : "";


                    d.RFQEvaluationSupportDocumentTypeTitle = string.IsNullOrEmpty(d.RFQEvaluationSupportDocumentTypeTitle) ? d.MDRFQEvaluationSupportDocumentType : "Other : " + d.RFQEvaluationSupportDocumentTypeTitle;

                  




                    list.Add(d);
                }

                //    if (dt.Rows.Count > 0)
                //    {
                //        list = (from d in dt.AsEnumerable()
                //                select new RFQFileEntity
                //                {
                //                /*    RFQFileID = d.Field<int?>("RFQFileID") ?? 0 ,
                //                    RFQID =  d.Field<int?>("RFQID") ?? 0,
                //                    FileSize = d.Field<int?>("FileSize") ?? 0,
                //                    FileURL = d.Field<string>("FileURL"),
                //                    CreatedUserID = d.Field<int?>("CreatedUserID") ?? 0,
                //                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                //                    EditUserID = d.Field<int?>("EditUserID") ?? 0,
                //                    EditDate = d.Field<DateTime>("EditDate"),
                //                    Deleted = d.Field<bool>("Deleted")
                //                    */


                //                    /*
                //                                       RFQFileID = d.GetDataCellValue(0, "RFQFileID").ToInt32(),
                //                                        RFQID = d.GetDataCellValue(0, "RFQID").ToInt32(),
                //                                        FileSize = t.GetDataCellValue(0, "FileSize").ToInt32(),
                //                                        FileURL = t.GetDataCellValue(0, "FileURL"),
                //                                        CreatedUserID = t.GetDataCellValue(0, "CreatedUserID").ToInt32(),
                //                                        CreatedDate = t.GetDataCellValue(0, "CreatedDate").ToDateTime(),
                //                                        EditUserID = t.GetDataCellValue(0, "EditUserID").ToInt32(),
                //                                        EditDate = t.GetDataCellValue(0, "EditDate").ToDateTime(),
                //                                        Deleted = t.GetDataCellValue(0, "Deleted").ToBoolean(),
                //                                    */

                //        if (!row.IsNull("RFQFileID"))
                //        {
                //            here you can use it safety
                //            long someValue = (long)row["RFQFileID"];
                //        }



                //    }).ToList<RFQFileEntity>();
                //}
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.GetRFQEvaluationFileListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        //ends..

        public List<RFQQuotationFileListData> GetRFQQuotationFileList(int? rfqId, string SupplierNumber)
        {
            List<RFQQuotationFileListData> list = new List<RFQQuotationFileListData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQQuotationFileList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.VarChar, rfqId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQQuotationFileListData
                            {
                                FileURL = d.Field<string>("FileURL"),
                                FileSize = d.Field<Int32>("FileSize"), 
                                FileSizeKB = d.Field<Int32>("FileSize") > 0 ? $"{d.Field<Int32>("FileSize") / 1024.0:0.00} KB" : "0 KB", 
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                RFQQuotationFileID = d.Field<int>("RFQQuotationFileID"),
                                RFQID = d.Field<int>("RFQID"),
                                RFQFileID = d.Field<int>("RFQFileID")
                            }).ToList<RFQQuotationFileListData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFileEntity.GetRFQQuotationFileList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQAwardingFileListData> GetRFQAwardingFileList(int? rfqId, string SupplierNumber)
        {
            List<RFQAwardingFileListData> list = new List<RFQAwardingFileListData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAwardingFileList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.VarChar, rfqId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQAwardingFileListData
                            {
                                FileURL = d.Field<string>("FileURL"),
                                FileSize = d.Field<Int32>("FileSize"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                RFQAwardingFileID = d.Field<int>("RFQAwardingFileID"),
                                RFQID = d.Field<int>("RFQID")
                            }).ToList<RFQAwardingFileListData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFileEntity.GetRFQAwardingFileList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void SaveRFQQuotationFiles(UploadRFQQuotationFileRequest request, int createdUserID)
        {
            try
            {
                foreach (var item in request.FileContents)
                {
                    try
                    {
                        //Get extention
                        string extention = Path.GetExtension(item.Filename);

                        string RFQFilesDirectory = ConfigurationManager.AppSettings["RFQQuotationFilesDirectory"];

                        if(request.MDRFQQuotationStatusId==(int)PublicEnums.MDRFQQuotationStatus.Quotation_Submitted)
                        {
                              RFQFilesDirectory = RFQFilesDirectory + "Submitted";
                        }
                        else 
                        {
                            RFQFilesDirectory = RFQFilesDirectory + "Draft";
                        }

                        string path = Path.Combine(RFQFilesDirectory, request.RFQID.ToString() , request.SupplierNumber);

                        var fileData = item.FileData;
                        int RFQFileID = 0;
                        try
                        { 
                            var rfqData = JsonConvert.DeserializeObject<RFQData>(fileData); 
                            if (int.TryParse(rfqData.RFQFileID, out int rfqFileId))
                            {
                                RFQFileID = rfqFileId;
                            } 
                        }
                        catch (JsonException ex)
                        {
                            //Console.WriteLine($"Error parsing JSON: {ex.Message}");
                            //I guess we can just ignore this for now. Until all drag and drop fiel uploads are upgraded
                        }


                        bool exists = Directory.Exists(path);

                        if (!exists)
                            Directory.CreateDirectory(path);

                        File.WriteAllBytes(Path.Combine(path, item.Filename), item.Contents);

                        //Only create db entry file was successfully uploaded 
                        if (File.Exists(Path.Combine(path, item.Filename)))
                        {
                            var req = new SupplierList
                            {
                                systemProperties = systemProperties
                            };

                            try
                            {
                                sqlManager.ExcecuteNonQuery("AddRFQQuotationFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("RFQID", SqlDbType.Int, request.RFQID),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, item.Filename),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, item.FileSize),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, request.SupplierNumber),
                                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID),
                                });
                            }
                            catch (Exception ex)
                            {

                                throw;
                            }

                            if (req.error.IsError)
                            {
                                //Delete file if call to create db entry failed
                                if (File.Exists(Path.Combine(path, item.Filename)))
                                {
                                    File.Delete(Path.Combine(path, item.Filename));
                                }
                                LogError("Error creating file", null, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                    }
                }

                //if (request.FileContents.Count == 0)
                //{
                //    sqlManager.ExcecuteNonQuery("AddSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>()
                //                {
                //                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.RFQID),
                //                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, string.Empty),
                //                    SQL.SQLParameter("FileSize", SqlDbType.Int, 0),
                //                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                //                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, true)

                //                });
                //}

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteRFQQuotationFile(int QuotationFileId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQQuotationFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQQuotationFileId", SqlDbType.Int, QuotationFileId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.DeleteRFQQuotationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        // DeleteRFQQuotationFile : DeleteRFQEvaltuionFile method


        public void DeleteRFQEvaltuionFile(int QuotationFileId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQEvaluationFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, QuotationFileId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.DeleteRFQEvaltuionFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        //ends..




        public RFQQuotationFileListData GetRFQQuotationFile(int RFQQuotationFileID)
        {
            RFQQuotationFileListData file = new RFQQuotationFileListData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQQuotationFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQQuotationFileID", SqlDbType.Int, RFQQuotationFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    file.FileURL = dt.GetDataCellValue(0, "FileURL").ToString();
                    file.FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileSizeKB = (FileSize > 0) ? String.Format("{0:##.##}", FileSize / 1024.0) + " KB" : "0 KB";
                    file.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    file.RFQQuotationFileID = dt.GetDataCellValue(0, "RFQQuotationFileID").ToInt32();
                    file.RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    file.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                     

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQQuotationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return file;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RFQFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),

                    SQL.SQLParameter("MDRFQDocumentTypeID", SqlDbType.Int, MDRFQDocumentTypeID),
                    SQL.SQLParameter("IsMandatoryDocument", SqlDbType.Bit, IsMandatoryDocument),
                    SQL.SQLParameter("RFQDocumentTypeTitle", SqlDbType.VarChar, RFQDocumentTypeTitle),

                    SQL.SQLParameter("RFQFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RFQFileIDOut"].Value != DBNull.Value)
                    {
                        RFQFileID = (int)sqlManager.CurrentCommand.Parameters["RFQFileIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.InsertUpdateRFQFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        // Start : AddUpdateRFQEvaluationSupportDoc
        public void AddUpdateRFQEvaluationSupportDoc()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluationSupportDocFile", CommandType.StoredProcedure, new List<SqlParameter>() //  AddUpdateRFQEvaluationSupportDocFile
                {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("MDRFQEvaluationSupportDocumentTypeID", SqlDbType.Int,MDRFQEvaluationSupportDocumentTypeID),
                    SQL.SQLParameter("RFQEvaluationSupportDocumentTypeTitle", SqlDbType.VarChar,  RFQEvaluationSupportDocumentTypeTitle),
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.InsertUpdateRFQFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        // End : AddUpdateRFQEvaluationSupportDoc

        //AddUpdate : AddUpdateRFQEvaluationDoc and also RFQEvaluationSupportDocument

        public void AddUpdateRFQEvaluationDoc()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluationFile", CommandType.StoredProcedure, new List<SqlParameter>() // AddUpdateRFQFile : AddUpdateRFQEvaluationFile
                {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQAwardingFile.InsertUpdateRFQFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        //ends...

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.DeleteRFQFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteEvaluationSupportDoc()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQEvaluationFile", CommandType.StoredProcedure, new List<SqlParameter>() { // DeleteRFQFile : DeleteRFQEvaluationFile
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.DeleteRFQEvaluationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void DeleteFunctionalEvaluationCriteria(int id)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteCriteriaByCriteriaID", CommandType.StoredProcedure, new List<SqlParameter>() { 
                    SQL.SQLParameter("CriteriaIds", SqlDbType.Int, id)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.DeleteRFQEvaluationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        // Delete : DeleteEvaluationDoc

        public void DeleteEvaluationDoc()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQEvaluationFile", CommandType.StoredProcedure, new List<SqlParameter>() { // DeleteRFQFile : DeleteRFQEvaluationFile
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFile.DeleteRFQEvaluationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }




        //ends..


        #endregion



        // Define a class matching the JSON structure
        public class RFQData
        {
            public string CSDRFQCode { get; set; }
            public string RFQID { get; set; }
            public string RFQFileID { get; set; }
        }
    }
}