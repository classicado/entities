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
    public class RequestBBBEEFileEntity : EntityBase
    {
        #region Properties

        public int OwnershipFileID { get; set; }
        public string Name { get; set; }
        //public string TypeOfDocument { get; set; }
        public int CertificateTypeID { get; set; }
        public string CertificateType { get; set; }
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

        public int RequestBBBEEFileID { get; set; }
        public int RequestBBBEEDetailsID { get; set; }
        public string Comment { get; set; }
        public int MasterBBBEEFileID { get; set; }
        public DateTime SubmitDate { get; set; }

        public int DeletedByUserID { get; set; }


        public bool IsActive { get; set; }
        public string ValidationStatus { get; set; }

        public int MDValidationStatusID { get; set; }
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
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBBBEEFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestBBBEEFileID = dt.GetDataCellValue(0, "RequestBBBEEFileID").ToInt32();
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    MasterBBBEEFileID = dt.GetDataCellValue(0, "MasterBBBEEFileID").ToInt32();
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

                    MasterBBBEEFileID = dt.GetDataCellValue(0, "MasterBBBEEFileID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEFileEntity.GetRequestBBBEEFileDetails");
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
        public List<RequestBBBEEFileEntity> GetListSearch(int RequestBBBEEDetailsID, int MasterBBBEEDetailsID, int IncludeDeleted = 0)
        {
            List<RequestBBBEEFileEntity> list = new List<RequestBBBEEFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBBBEEFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
                    SQL.SQLParameter("IncludeDeleted", SqlDbType.Int, IncludeDeleted)
                });

                if (dt.Rows.Count > 0)
                {

                    list = (from d in dt.AsEnumerable()
                            select new RequestBBBEEFileEntity
                            {
                                RequestBBBEEFileID = d.Field<int>("RequestBBBEEFileID"),
                                RequestBBBEEDetailsID = d.Field<int>("RequestBBBEEDetailsID"),
                                CertificateTypeID = dt.Columns["CertificateTypeID"].DataType == typeof(string) ? int.Parse(d.Field<string>("CertificateTypeID")) : d.Field<int>("CertificateTypeID"),
                                CertificateType = d.Field<string>("CertificateType"),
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
                                MasterBBBEEFileID = d.Field<int>("MasterBBBEEFileID"),
                                DocumentValidationID = d.Field<int>("DocumentValidationID"),
                                IsActive = d.Field<bool>("IsActive"),
                                ValidationStatus = d.Field<string>("ValidationStatus")
                            }).ToList<RequestBBBEEFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOile.GetRequestBBBEEFileListSearch");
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
                sqlManager.ExcecuteNonQuery("AddUpdateRequestBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    SQL.SQLParameter("CertificateTypeID", SqlDbType.Int, CertificateTypeID),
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
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),
                    SQL.SQLParameter("MDValidationStatusID", SqlDbType.Int, MDValidationStatusID),
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate),
                    SQL.SQLParameter("RequestBBBEEFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RequestBBBEEFileIDOut"].Value != DBNull.Value)
                    {
                        RequestBBBEEFileID = (int)sqlManager.CurrentCommand.Parameters["RequestBBBEEFileIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities..AddUpdateRequestBBBEEFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateRequestBBBEEFile(int RequestBBBEEFileID, int RequestBBBEEDetailsID, int CreatedUserID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRequestBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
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

                    //SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID),
                    //SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate),
                    //SQL.SQLParameter("RequestBBBEEFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    //if (sqlManager.CurrentCommand.Parameters["RequestBBBEEFileIDOut"].Value != DBNull.Value)
                    //{
                    //    RequestBBBEEFileID = (int)sqlManager.CurrentCommand.Parameters["RequestBBBEEFileIDOut"].Value;
                    //}

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities..AddUpdateRequestBBBEEFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RequestBBBEEFileEntity> DeactiveFile(int RequestBBBEEFileID, int MasterBBBEEFileID, int IncludeDeleted = 0)
        {
            List<RequestBBBEEFileEntity> list = new List<RequestBBBEEFileEntity>();

            try
            {
                sqlManager.ExcecuteNonQuery("DeactiveBBBEEFileRecord", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID)
                });

                //if (dt.Rows.Count > 0)
                //{
                //    list = (from d in dt.AsEnumerable()
                //            select new RequestBBBEEFileEntity
                //            {
                //                RequestBBBEEFileID = d.Field<int>("RequestBBBEEFileID"),
                //                RequestBBBEEDetailsID = d.Field<int>("RequestBBBEEDetailsID"),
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
                //                MasterBBBEEFileID = d.Field<int>("MasterBBBEEFileID")

                //            }).ToList<RequestBBBEEFileEntity>();
                //}
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOile.GetRequestBBBEEFileListSearch");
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
        public void Delete(int RequestBBBEEFileID, int MasterBBBEEFileID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
                         SQL.SQLParameter("CreatedUserID", SqlDbType.Int, DeletedByUserID)
                    });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestBBBEEFile.DeleteRequestBBBEEFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEFileID", SqlDbType.Int, RequestBBBEEFileID),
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

        public void DeletebyFileName(string FileName, int UserID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEFileByFileName", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("FileName", SqlDbType.VarChar, FileName),
                         SQL.SQLParameter("CreatedUserID", SqlDbType.Int, DeletedByUserID)
                    });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestBBBEEFile.DeleteRequestBBBEEFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}