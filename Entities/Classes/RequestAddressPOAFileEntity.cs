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
    public class RequestAddressPOAFileEntity : EntityBase
    {
        #region Properties

        public int RequestAddressFileID { get; set; }
        public int MasterAddressFileID { get; set; }
        public int RequestAddressID { get; set; }
        public int MasterAddressID { get; set; }
        public int AddressDocumentTypeID { get; set; }
        public string AddressDocumentType { get; set; }
        public string Name { get; set; }
        public int FileSize { get; set; }
        public string UploadedBy { get; set; }
        public string FileSizeKB { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public bool Verified { get; set; }
        public DateTime DateOnPOA { get; set; }
        public DateTime ExpiryOfPOA { get; set; }
        public bool IsPOACertifiedByCommissionerOfOath { get; set; }
        public string CommissionerOfOathName { get; set; }
        public DateTime POASignedByOnDate { get; set; }
        public string Comment { get; set; }

        public int DeletedByUserID { get; set; }
        public DateTime DeletedDate { get; set; }
        public DateTime SubmitDate { get; set; }
 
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
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestAddressPOAFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAddressFileID", SqlDbType.Int, RequestAddressFileID),
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestAddressFileID = dt.GetDataCellValue(0, "RequestAddressFileID").ToInt32();
                    RequestAddressID = dt.GetDataCellValue(0, "RequestAddressID").ToInt32();
                    MasterAddressID = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();
                    AddressDocumentTypeID = dt.GetDataCellValue(0, "AddressDocumentTypeID").ToInt32();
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
                    DateOnPOA = dt.GetDataCellValue(0, "DateOnPOA").ToDateTime();
                    ExpiryOfPOA = dt.GetDataCellValue(0, "ExpiryOfPOA").ToDateTime();
                    IsPOACertifiedByCommissionerOfOath = dt.GetDataCellValue(0, "IsPOACertifiedByCommissionerOfOath").ToBoolean();
                    CommissionerOfOathName = dt.GetDataCellValue(0, "CommissionerOfOathName");
                    POASignedByOnDate = dt.GetDataCellValue(0, "POASignedByOnDate").ToDateTime();
                    Comment = dt.GetDataCellValue(0, "Comment");

                    MasterAddressFileID = dt.GetDataCellValue(0, "MasterAddressFileID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();

                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    ValidationStatus = dt.GetDataCellValue(0, "ValidationStatus");
                    DocumentValidationID = dt.GetDataCellValue(0, "DocumentValidationID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestAddressPOAFile.SelectRequestAddressPOAFileDetails");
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
        public List<RequestAddressPOAFileEntity> GetListSearch(int RequestAddressID , int MasterAddressID, int IncludeDeleted = 0)
        {
            List<RequestAddressPOAFileEntity> list = new List<RequestAddressPOAFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestAddressPOAFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("IncludeDeleted", SqlDbType.Int, IncludeDeleted)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestAddressPOAFileEntity
                            {
                                RequestAddressFileID = d.Field<int>("RequestAddressFileID"),
                                RequestAddressID = d.Field<int>("RequestAddressID"),
                                MasterAddressID = d.Field<int>("MasterAddressID"),
                                AddressDocumentTypeID = d.Field<int>("AddressDocumentTypeID"),
                                AddressDocumentType = d.Field<string>("AddressDocumentType"),
                                Name = d.Field<string>("Name"),
                                FileSize = d.Field<int>("FileSize"),
                                UploadedBy = d.Field<string>("UploadedBy"),
                                FileSizeKB = d.Field<string>("FileSizeKB"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                Verified = d.Field<bool>("Verified"),
                                DateOnPOA = d.Field<DateTime>("DateOnPOA"),
                                ExpiryOfPOA = d.Field<DateTime>("ExpiryOfPOA"),
                                IsPOACertifiedByCommissionerOfOath = d.Field<bool>("IsPOACertifiedByCommissionerOfOath"),
                                CommissionerOfOathName = d.Field<string>("CommissionerOfOathName"),
                                POASignedByOnDate = d.Field<DateTime>("POASignedByOnDate"),
                                Comment = d.Field<string>("Comment"),
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                          //      SubmitDate = d.Field<DateTime>("SubmitDate"),
                                DocumentValidationID = d.Field<int>("DocumentValidationID"),
                                IsActive = d.Field<bool>("IsActive"),
                                ValidationStatus = d.Field<string>("ValidationStatus"),
                            }).ToList<RequestAddressPOAFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestAddressPOAFile.SelectRequestAddressPOAFileListSearch");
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
        /// Inserts or updates the specified RequestAddressPOAFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestAddressPOAFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAddressFileID", SqlDbType.Int, RequestAddressFileID),
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID),
                    SQL.SQLParameter("AddressDocumentTypeID", SqlDbType.Int, AddressDocumentTypeID),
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
                    SQL.SQLParameter("DateOnPOA", SqlDbType.DateTime, DateOnPOA),
                    SQL.SQLParameter("ExpiryOfPOA", SqlDbType.DateTime, ExpiryOfPOA),
                    SQL.SQLParameter("IsPOACertifiedByCommissionerOfOath", SqlDbType.Bit, IsPOACertifiedByCommissionerOfOath),
                    SQL.SQLParameter("CommissionerOfOathName", SqlDbType.VarChar, CommissionerOfOathName),
                    SQL.SQLParameter("POASignedByOnDate", SqlDbType.DateTime, POASignedByOnDate),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),

                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate),
                    SQL.SQLParameter("RequestAddressFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RequestAddressFileIDOut"].Value != DBNull.Value)
                        {
                            RequestAddressFileID = (int)sqlManager.CurrentCommand.Parameters["RequestAddressFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.RequestAddressPOAFile.InsertUpdateRequestAddressPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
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
                sqlManager.ExcecuteNonQuery("DeleteRequestAddressPOAFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAddressFileID", SqlDbType.Int, RequestAddressFileID),
                     SQL.SQLParameter("DeletedByUserID", SqlDbType.Int, DeletedByUserID)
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