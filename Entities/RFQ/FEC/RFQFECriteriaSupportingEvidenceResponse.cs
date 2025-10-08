using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFECriteriaSupportingEvidenceResponse : EntityBase
    {
        public RFQFECriteriaSupportingEvidenceResponse()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
        }

        #region Properties

        public int RFQFECriteriaSupportingEvidenceResponseID { get; set; }
        public int RFQFECriteriaSupportingEvidenceID { get; set; }

        public string Content { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }
        public string SupplierNumber { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string CreatedByUserEmail { get; set; }
        public string EditedByUserEmail { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFECriteriaSupportingEvidenceResponse
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceResponseDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFECriteriaSupportingEvidenceResponseID = dt.GetDataCellValue(0, "RFQFECriteriaSupportingEvidenceResponseID").ToInt32();
                    RFQFECriteriaSupportingEvidenceID = dt.GetDataCellValue(0, "RFQFECriteriaSupportingEvidenceID").ToInt32();
                    Content = dt.GetDataCellValue(0, "Content");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    CreatedByUserEmail = dt.GetDataCellValue(0, "CreatedByUserEmail");
                    EditedByUserEmail = dt.GetDataCellValue(0, "EditedByUserEmail");
                    DeletedByUserEmail = dt.GetDataCellValue(0, "DeletedByUserEmail");
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponse.SelectRFQFECriteriaSupportingEvidenceResponseDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFECriteriaSupportingEvidenceResponse for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFECriteriaSupportingEvidenceResponse> GetListSearch(string searchValue)
        {
            List<RFQFECriteriaSupportingEvidenceResponse> list = new List<RFQFECriteriaSupportingEvidenceResponse>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceResponseListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFECriteriaSupportingEvidenceResponse
                            {
                                RFQFECriteriaSupportingEvidenceResponseID = d.Field<int>("RFQFECriteriaSupportingEvidenceResponseID"),
                                RFQFECriteriaSupportingEvidenceID = d.Field<int>("RFQFECriteriaSupportingEvidenceID"),
                                Content = d.Field<string>("Content"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQFECriteriaSupportingEvidenceResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponse.SelectRFQFECriteriaSupportingEvidenceResponseListSearch");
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
        /// Inserts or updates the specified RFQFECriteriaSupportingEvidenceResponse
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFECriteriaSupportingEvidenceResponse", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseID),
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceID),
                    SQL.SQLParameter("Content", SqlDbType.VarChar, Content),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceResponseIDOut"].Value != DBNull.Value)
                        {
                            RFQFECriteriaSupportingEvidenceResponseID = (int)sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceResponseIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponse.InsertUpdateRFQFECriteriaSupportingEvidenceResponse");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFECriteriaSupportingEvidenceResponse
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFECriteriaSupportingEvidenceResponse", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceResponseID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceResponseID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidenceResponse.DeleteRFQFECriteriaSupportingEvidenceResponse");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}