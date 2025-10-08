using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterOwnershipFileEntity : EntityBase 
    {
        #region Properties

        public int MasterOwnershipFileID { get; set; }
        public int MasterOwnershipID { get; set; }
        public int SupportingDocumentTypeId { get; set; }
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

        public int SupportingDocumentTypeID { get; set; }
        public string SupportingDocumentType { get; set; }


        public bool IsActive { get; set; }
        public string ValidationStatus { get; set; }
        public int DocumentValidationID { get; set; }



        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterOwnershipPOAFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterOwnershipFileID = dt.GetDataCellValue(0, "MasterOwnershipFileID").ToInt32();
                    MasterOwnershipID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                   // OwnershipDocumentTypeId = dt.GetDataCellValue(0, "OwnershipDocumentTypeId").ToInt32();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipPOAFile.SelectMasterOwnershipPOAFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterOwnershipPOAFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterOwnershipFileEntity> GetListSearch(string searchValue)
        {
            List<MasterOwnershipFileEntity> list = new List<MasterOwnershipFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterOwnershipFileEntity
                            {
                                MasterOwnershipFileID = d.Field<int>("MasterOwnershipFileID"),
                                MasterOwnershipID = d.Field<int>("MasterOwnershipID"),
                                //OwnershipDocumentTypeId = d.Field<int>("OwnershipDocumentTypeId"),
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

                            }).ToList<MasterOwnershipFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipPOAFile.SelectMasterOwnershipPOAFileListSearch");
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
        /// Inserts or updates the specified MasterOwnershipPOAFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterOwnershipFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
                    SQL.SQLParameter("SupportingDocumentTypeId", SqlDbType.Int, SupportingDocumentTypeId),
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
                    SQL.SQLParameter("DeletedByUserID", SqlDbType.Int, DeletedByUserID), 
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, (Deleted)?  DateTime.Now : DateTime.Parse("1900/01/01") ),
                    SQL.SQLParameter("MasterOwnershipFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["MasterOwnershipFileIDOut"].Value != DBNull.Value)
                        {
                            MasterOwnershipFileID = (int)sqlManager.CurrentCommand.Parameters["MasterOwnershipFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipPOAFile.InsertUpdateMasterOwnershipPOAFile");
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
        public List<MasterOwnershipFileEntity> GetListSearch(int MasterOwnershipID, int IncludeDeleted = 0)
        {
            List<MasterOwnershipFileEntity> list = new List<MasterOwnershipFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {                    
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
            
                });
                
                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterOwnershipFileEntity
                            {
                                MasterOwnershipFileID = d.Field<int>("MasterOwnershipFileID"),
                                MasterOwnershipID = d.Field<int>("MasterOwnershipID"),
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
                                Deleted = d.Field<bool>("Deleted"),
                                Verified = d.Field<bool>("Verified"),
                                Comment = d.Field<string>("Comment"),


                                DocumentValidationID = d.Field<int>("DocumentValidationID"),
                                IsActive = d.Field<bool>("IsActive"),
                                ValidationStatus = d.Field<string>("ValidationStatus")
                            }).ToList<MasterOwnershipFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Business.Supplier.MasterBBBEEFile.GetMasterOwnershipFileListSearch");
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
        /// Deletes the specified MasterOwnershipPOAFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterOwnershipFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipFileID", SqlDbType.Int, MasterOwnershipFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipFile.DeleteMasterOwnershipPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}