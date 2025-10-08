using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Entities;

namespace CentralSupplierDatabase.Entities
{
    public class RequestOwnershipFileEntity : EntityBase
    {
        #region Properties

        public int OwnershipFileID { get; set; }
        public string Name { get; set; }
        //public string TypeOfDocument { get; set; }
        public int SupportingDocumentTypeID { get; set; }
        public string SupportingDocumentType { get; set; }
        public int FileSize { get; set; }
        public string UploadedBy { get; set; }
        public string FileSizeKB { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public string CreatedByUserEmail { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public string EditedByUserEmail { get; set; }
        public DateTime EditDate { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool Deleted { get; set; }

        public bool Verified { get; set; }
        public byte[] Contents { get; set; }

        public int RequestOwnershipFileID { get; set; }
        public int RequestOwnershipID { get; set; }
        public string Comment { get; set; }
        public int MasterOwnershipFileID { get; set; }
        public DateTime SubmitDate { get; set; }

        public int DeletedByUserID { get; set; }


        public bool IsActive { get; set; }
        public string ValidationStatus { get; set; }
        public int DocumentValidationID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestAddressPOAFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipFileID", SqlDbType.Int, RequestOwnershipFileID),
                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestOwnershipFileID = dt.GetDataCellValue(0, "RequestOwnershipFileID").ToInt32();
                    RequestOwnershipID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    MasterOwnershipFileID = dt.GetDataCellValue(0, "MasterOwnershipFileID").ToInt32();
                    //SupportingDocumentTypeID = dt.GetDataCellValue(0, "SupportingDocumentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    UploadedBy = dt.GetDataCellValue(0, "UploadedBy");
                    FileSizeKB = dt.GetDataCellValue(0, "FileSizeKB");
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    Verified = dt.GetDataCellValue(0, "Verified").ToBoolean();
                    Comment = dt.GetDataCellValue(0, "Comment");

                    MasterOwnershipFileID = dt.GetDataCellValue(0, "MasterOwnershipFileID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipFileEntity.GetRequestOwnershipFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestAddressPOAFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestOwnershipFileEntity> GetListSearch(int RequestOwnershipID , int MasterOwnershipID, int IncludeDeleted = 0)
        {
            List<RequestOwnershipFileEntity> list = new List<RequestOwnershipFileEntity>();
           
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
                    SQL.SQLParameter("IncludeDeleted", SqlDbType.Int, IncludeDeleted)
                });

                if (dt.Rows.Count > 0)
                {          

                    list = (from d in dt.AsEnumerable()
                            select new RequestOwnershipFileEntity
                            {
                                RequestOwnershipFileID = d.Field<int>("RequestOwnershipFileID"),
                                RequestOwnershipID = d.Field<int>("RequestOwnershipID"),
                                SupportingDocumentTypeID = dt.Columns["SupportingDocumentTypeID"].DataType == typeof(string) ? int.Parse(d.Field<string>("SupportingDocumentTypeID")) : d.Field<int>("SupportingDocumentTypeID"),
                                SupportingDocumentType = d.Field<string>("SupportingDocumentType"),
                                Name = d.Field<string>("Name"),
                                FileSize = d.Field<int>("FileSize"),
                                UploadedBy = d.Field<string>("UploadedBy"),
                                FileSizeKB = d.Field<string>("FileSizeKB"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                DeletedByUserID = d.Field<int>("DeletedByUserID"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                Verified = d.Field<bool>("Verified"),
                                Comment = d.Field<string>("Comment"),
                                MasterOwnershipFileID = d.Field<int>("MasterOwnershipFileID"),


                                DocumentValidationID = d.Field<int>("DocumentValidationID"),
                                IsActive = d.Field<bool>("IsActive"),
                                ValidationStatus = d.Field<string>("ValidationStatus")
                            }).ToList<RequestOwnershipFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOile.GetRequestOwnershipFileListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list.OrderByDescending(x => x.CreatedDate).ToList(); ;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestAddressPOAFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnershipFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipFileID", SqlDbType.Int, RequestOwnershipFileID),
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("SupportingDocumentTypeID", SqlDbType.Int, SupportingDocumentTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("UploadedBy", SqlDbType.VarChar, UploadedBy),
                    SQL.SQLParameter("FileSizeKB", SqlDbType.VarChar, FileSizeKB),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("Verified", SqlDbType.Bit, Verified),
                    //SQL.SQLParameter("DateOnPOA", SqlDbType.DateTime, DateOnPOA),
                    //SQL.SQLParameter("ExpiryOfPOA", SqlDbType.DateTime, ExpiryOfPOA),
                    //SQL.SQLParameter("IsPOACertifiedByCommissionerOfOath", SqlDbType.Bit, IsPOACertifiedByCommissionerOfOath),
                    //SQL.SQLParameter("CommissionerOfOathName", SqlDbType.VarChar, CommissionerOfOathName),
                    //SQL.SQLParameter("POASignedByOnDate", SqlDbType.DateTime, POASignedByOnDate),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),

                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate),
                    SQL.SQLParameter("RequestOwnershipFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RequestOwnershipFileIDOut"].Value != DBNull.Value)
                        {
                            RequestOwnershipFileID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities..AddUpdateRequestOwnershipFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateRequestOwnershipFile(int RequestOwnershipFileID, int RequestOwnershipID, int CreatedUserID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRequestOwnershipFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipFileID", SqlDbType.Int, RequestOwnershipFileID),
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    //SQL.SQLParameter("SupportingDocumentTypeID", SqlDbType.Int, SupportingDocumentTypeID),
                    //SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    //SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    //SQL.SQLParameter("UploadedBy", SqlDbType.VarChar, UploadedBy),
                    //SQL.SQLParameter("FileSizeKB", SqlDbType.VarChar, FileSizeKB),
                    //SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID)
                    //SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    //SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    //SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    //SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    //SQL.SQLParameter("Verified", SqlDbType.Bit, Verified),
                    //SQL.SQLParameter("DateOnPOA", SqlDbType.DateTime, DateOnPOA),
                    //SQL.SQLParameter("ExpiryOfPOA", SqlDbType.DateTime, ExpiryOfPOA),
                    //SQL.SQLParameter("IsPOACertifiedByCommissionerOfOath", SqlDbType.Bit, IsPOACertifiedByCommissionerOfOath),
                    //SQL.SQLParameter("CommissionerOfOathName", SqlDbType.VarChar, CommissionerOfOathName),
                    //SQL.SQLParameter("POASignedByOnDate", SqlDbType.DateTime, POASignedByOnDate),
                    //SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),

                    //SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID),
                    //SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate),
                    //SQL.SQLParameter("RequestOwnershipFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    //if (sqlManager.CurrentCommand.Parameters["RequestOwnershipFileIDOut"].Value != DBNull.Value)
                    //{
                    //    RequestOwnershipFileID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipFileIDOut"].Value;
                    //}

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities..AddUpdateRequestOwnershipFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RequestOwnershipFileEntity> DeactiveFile(int RequestOwnershipID, int MasterOwnershipID, int IncludeDeleted = 0)
        {
            List<RequestOwnershipFileEntity> list = new List<RequestOwnershipFileEntity>();

            try
            {
                 sqlManager.ExcecuteNonQuery("DeactiveFileRecord", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipID)
                });

                //if (dt.Rows.Count > 0)
                //{
                //    list = (from d in dt.AsEnumerable()
                //            select new RequestOwnershipFileEntity
                //            {
                //                RequestOwnershipFileID = d.Field<int>("RequestOwnershipFileID"),
                //                RequestOwnershipID = d.Field<int>("RequestOwnershipID"),
                //                SupportingDocumentTypeID = int.Parse(d.Field<string>("SupportingDocumentTypeID")),
                //                SupportingDocumentType = d.Field<string>("SupportingDocumentType"),
                //                Name = d.Field<string>("Name"),
                //                FileSize = d.Field<int>("FileSize"),
                //                UploadedBy = d.Field<string>("UploadedBy"),
                //                FileSizeKB = d.Field<string>("FileSizeKB"),
                //                FileURL = d.Field<string>("FileURL"),
                //                CreatedUserID = d.Field<int>("CreatedUserID"),
                //                CreatedDate = d.Field<DateTime>("CreatedDate"),
                //                EditUserID = d.Field<int>("EditUserID"),
                //                EditDate = d.Field<DateTime>("EditDate"),
                //                Deleted = d.Field<bool>("Deleted"),
                //                Verified = d.Field<bool>("Verified"),
                //                Comment = d.Field<string>("Comment"),
                //                MasterOwnershipFileID = d.Field<int>("MasterOwnershipFileID")

                //            }).ToList<RequestOwnershipFileEntity>();
                //}
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOile.GetRequestOwnershipFileListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestAddressPOAFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestOwnershipFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipFileID", SqlDbType.Int, RequestOwnershipFileID),
                     SQL.SQLParameter("CreatedUserID", SqlDbType.Int, DeletedByUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestAddressPOAFile.DeleteRequestAddressPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}