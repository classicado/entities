using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterAddressPOAFileEntity : EntityBase 
    {
        #region Properties

        public int MasterAddressFileID { get; set; }
        public int MasterAddressID { get; set; }
        public int AddressDocumentTypeId { get; set; }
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
        
        public bool IsActive { get; set; }
        public string ValidationStatus { get; set; } 

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterAddressPOAFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAddressPOAFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    MasterAddressFileID = dt.GetDataCellValue(0, "MasterAddressFileID").ToInt32();
                    MasterAddressID = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();
                    AddressDocumentTypeId = dt.GetDataCellValue(0, "AddressDocumentTypeId").ToInt32();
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
                    DeletedByUserID = dt.GetDataCellValue(0, "DeletedByUserID").ToInt32();
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();

                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    ValidationStatus = dt.GetDataCellValue(0, "ValidationStatus");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddressPOAFile.SelectMasterAddressPOAFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterAddressPOAFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterAddressPOAFileEntity> GetListSearch(string searchValue)
        {
            List<MasterAddressPOAFileEntity> list = new List<MasterAddressPOAFileEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAddressPOAFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterAddressPOAFileEntity
                            {
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                                MasterAddressID = d.Field<int>("MasterAddressID"),
                                AddressDocumentTypeId = d.Field<int>("AddressDocumentTypeId"),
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
                                DeletedByUserID = d.Field<int>("DeletedByUserID"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                
                            }).ToList<MasterAddressPOAFileEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddressPOAFile.SelectMasterAddressPOAFileListSearch");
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
        /// Inserts or updates the specified MasterAddressPOAFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterAddressPOAFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("AddressDocumentTypeId", SqlDbType.Int, AddressDocumentTypeId),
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
                    SQL.SQLParameter("DeletedByUserID", SqlDbType.Int, DeletedByUserID), 
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, (Deleted)?  DateTime.Now : DateTime.Parse("1900/01/01") ),
                    SQL.SQLParameter("MasterAddressFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    ,SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["MasterAddressFileIDOut"].Value != DBNull.Value)
                        {
                            MasterAddressFileID = (int)sqlManager.CurrentCommand.Parameters["MasterAddressFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddressPOAFile.InsertUpdateMasterAddressPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterAddressPOAFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterAddressPOAFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddressPOAFile.DeleteMasterAddressPOAFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}