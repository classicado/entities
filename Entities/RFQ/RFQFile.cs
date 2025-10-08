using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFile : EntityBase
    {
        #region Properties

        public int RFQFileID { get; set; }
        public int RFQID { get; set; }
        public int FileSize { get; set; }
        public string FileURL { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public bool Mandatory { get; set; }
        public int MDRFQDocumentTypeID { get; set; }
        public string RFQDocumentTypeTitle { get; set; }
        public bool IsMandatoryDocument { get; set; }
        
        #endregion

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
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    Mandatory = dt.GetDataCellValue(0, "Mandatory").ToBoolean();
                    MDRFQDocumentTypeID = dt.GetDataCellValue(0, "MDRFQDocumentTypeID").ToInt32();
                    RFQDocumentTypeTitle = dt.GetDataCellValue(0, "RFQDocumentTypeTitle");
                    IsMandatoryDocument = dt.GetDataCellValue(0, "IsMandatoryDocument").ToBoolean();
                    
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

        /// <summary>
        /// Selects a list of all RFQFile for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFile> GetListSearch(string searchValue)
        {
            List<RFQFile> list = new List<RFQFile>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFileListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFile
                            {
                                RFQFileID = d.Field<int>("RFQFileID"),
                                RFQID = d.Field<int>("RFQID"),
                                FileSize = d.Field<int>("FileSize"),
                                FileURL = d.Field<string>("FileURL"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                Mandatory = d.Field<bool>("Mandatory"),
                                MDRFQDocumentTypeID = d.Field<int>("MDRFQDocumentTypeID"),
                                RFQDocumentTypeTitle = d.Field<string>("RFQDocumentTypeTitle"),
                                IsMandatoryDocument = d.Field<bool>("IsMandatoryDocument"),
                                
                            }).ToList<RFQFile>();
                }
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
                    SQL.SQLParameter("Mandatory", SqlDbType.Bit, Mandatory),
                    SQL.SQLParameter("MDRFQDocumentTypeID", SqlDbType.Int, MDRFQDocumentTypeID),
                    SQL.SQLParameter("RFQDocumentTypeTitle", SqlDbType.VarChar, RFQDocumentTypeTitle),
                    SQL.SQLParameter("IsMandatoryDocument", SqlDbType.Bit, IsMandatoryDocument),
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

        #endregion
    }
}