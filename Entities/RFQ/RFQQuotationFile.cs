using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQQuotationFile : EntityBase
    {
        #region Properties

        public int RFQQuotationFileID { get; set; }
        public int CreatedUserId { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsActive { get; set; }
        public bool Deleted { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public int RFQID { get; set; }
        public string SupplierNumber { get; set; }
        public int RFQFileID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQQuotationFile
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQQuotationFileDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQQuotationFileID", SqlDbType.Int, RFQQuotationFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQQuotationFileID = dt.GetDataCellValue(0, "RFQQuotationFileID").ToInt32();
                    CreatedUserId = dt.GetDataCellValue(0, "CreatedUserId").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    RFQFileID = dt.GetDataCellValue(0, "RFQFileID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQQuotationFile.SelectRFQQuotationFileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQQuotationFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQQuotationFile> GetListSearch(string searchValue)
        {
            List<RFQQuotationFile> list = new List<RFQQuotationFile>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQQuotationFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQQuotationFile
                            {
                                RFQQuotationFileID = d.Field<int>("RFQQuotationFileID"),
                                CreatedUserId = d.Field<int>("CreatedUserId"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                Deleted = d.Field<bool>("Deleted"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                RFQID = d.Field<int>("RFQID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                RFQFileID = d.Field<int>("RFQFileID"),
                                
                            }).ToList<RFQQuotationFile>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQQuotationFile.SelectRFQQuotationFileListSearch");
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
        /// Inserts or updates the specified RFQQuotationFile
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQQuotationFile", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQQuotationFileID", SqlDbType.Int, RFQQuotationFileID),
                    SQL.SQLParameter("CreatedUserId", SqlDbType.Int, CreatedUserId),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("FileSize", SqlDbType.Int, FileSize),
                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, FileURL),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("RFQFileID", SqlDbType.Int, RFQFileID),
                    SQL.SQLParameter("RFQQuotationFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQQuotationFileIDOut"].Value != DBNull.Value)
                        {
                            RFQQuotationFileID = (int)sqlManager.CurrentCommand.Parameters["RFQQuotationFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQQuotationFile.InsertUpdateRFQQuotationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQQuotationFile
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQQuotationFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQQuotationFileID", SqlDbType.Int, RFQQuotationFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQQuotationFile.DeleteRFQQuotationFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}