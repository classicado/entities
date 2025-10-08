using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterBBBEEFileEntity : EntityBase
    {
        #region Properties

        public int MasterBBBEEFileID { get; set; }
        public int MasterBBBEEDetailsID { get; set; }
        public int CertificateTypeId { get; set; }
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
        //public DateTime DateOnPOA { get; set; }
        //public DateTime ExpiryOfPOA { get; set; }
        //public bool IsPOACertifiedByCommissionerOfOath { get; set; }
        //public string CommissionerOfOathName { get; set; }
        //public DateTime POASignedByOnDate { get; set; }
        public string Comment { get; set; }
        public int DeletedByUserID { get; set; }
        public DateTime DeletedDate { get; set; }

        public int CertificateTypeID { get; set; }
        public string CertificateType { get; set; }


        public bool IsActive { get; set; }
        public string ValidationStatus { get; set; }
        public int DocumentValidationID { get; set; }

        public int MDValidationStatusID { get; set; }


        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterBBBEEPOAFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID)

                });

                if (dt.Rows.Count > 0)
                {
                    MasterBBBEEFileID = dt.GetDataCellValue(0, "MasterBBBEEFileID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    // BBBEEDocumentTypeId = dt.GetDataCellValue(0, "BBBEEDocumentTypeId").ToInt32();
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
                    //DateOnPOA = dt.GetDataCellValue(0, "DateOnPOA").ToDateTime();
                    //ExpiryOfPOA = dt.GetDataCellValue(0, "ExpiryOfPOA").ToDateTime();
                    //IsPOACertifiedByCommissionerOfOath = dt.GetDataCellValue(0, "IsPOACertifiedByCommissionerOfOath").ToBoolean();
                    //CommissionerOfOathName = dt.GetDataCellValue(0, "CommissionerOfOathName");
                    //POASignedByOnDate = dt.GetDataCellValue(0, "POASignedByOnDate").ToDateTime();
                    Comment = dt.GetDataCellValue(0, "Comment");
                    DeletedByUserID = dt.GetDataCellValue(0, "DeletedByUserID").ToInt32();
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEPOAFile.SelectMasterBBBEEPOAFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterBBBEEPOAFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterBBBEEFileEntity> GetListSearch(string searchValue)
        {
            List<MasterBBBEEFileEntity> list = new List<MasterBBBEEFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterBBBEEFileEntity
                            {
                                MasterBBBEEFileID = d.Field<int>("MasterBBBEEFileID"),
                                MasterBBBEEDetailsID = d.Field<int>("MasterBBBEEDetailsID"),
                                //BBBEEDocumentTypeId = d.Field<int>("BBBEEDocumentTypeId"),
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
                                //DateOnPOA = d.Field<DateTime>("DateOnPOA"),
                                //ExpiryOfPOA = d.Field<DateTime>("ExpiryOfPOA"),
                                //IsPOACertifiedByCommissionerOfOath = d.Field<bool>("IsPOACertifiedByCommissionerOfOath"),
                                //CommissionerOfOathName = d.Field<string>("CommissionerOfOathName"),
                                //POASignedByOnDate = d.Field<DateTime>("POASignedByOnDate"),
                                Comment = d.Field<string>("Comment"),
                                DeletedByUserID = d.Field<int>("DeletedByUserID"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),

                                IsActive = d.Field<bool>("IsActive"),
                                ValidationStatus = d.Field<string>("ValidationStatus"),
                                DocumentValidationID = d.Field<int>("DocumentValidationID"),

                            }).ToList<MasterBBBEEFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEPOAFile.SelectMasterBBBEEPOAFileListSearch");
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
        /// Inserts or updates the specified MasterBBBEEPOAFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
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
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),
                    SQL.SQLParameter("DeletedByUserID", SqlDbType.Int, DeletedByUserID),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, (Deleted)?  DateTime.Now : DateTime.Parse("1900/01/01") ),
                    SQL.SQLParameter("MDValidationStatusID", SqlDbType.Int, MDValidationStatusID),
                     SQL.SQLParameter("IsActive", SqlDbType.Int, IsActive),
                    SQL.SQLParameter("MasterBBBEEFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterBBBEEFileIDOut"].Value != DBNull.Value)
                    {
                        MasterBBBEEFileID = (int)sqlManager.CurrentCommand.Parameters["MasterBBBEEFileIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEFile.InsertUpdateMasterBBBEEFileIDOut");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of allMasterAddressPOAFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterBBBEEFileEntity> GetListSearch(int MasterBBBEEIDetailsID, int IncludeDeleted = 0)
        {
            List<MasterBBBEEFileEntity> list = new List<MasterBBBEEFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterBBBEEFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEIDetailsID),

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterBBBEEFileEntity
                            {
                                MasterBBBEEFileID = d.Field<int>("MasterBBBEEFileID"),
                                MasterBBBEEDetailsID = d.Field<int>("MasterBBBEEDetailsID"),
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
                                Deleted = d.Field<bool>("Deleted"),
                                Verified = d.Field<bool>("Verified"),
                                Comment = d.Field<string>("Comment"),
                                IsActive = (d["IsActive"]) != DBNull.Value ? d.Field<bool>("IsActive") : false,
                                ValidationStatus = d.Field<string>("ValidationStatus")
                            }).ToList<MasterBBBEEFileEntity>();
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

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterBBBEEPOAFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterBBBEEFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterBBBEEFileID", SqlDbType.Int, MasterBBBEEFileID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterBBBEEFile.DeleteMasterBBBEEPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}