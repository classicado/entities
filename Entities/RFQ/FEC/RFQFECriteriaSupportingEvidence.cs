using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFECriteriaSupportingEvidence : EntityBase
    {
        public RFQFECriteriaSupportingEvidence()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
        }

        #region Properties

        public int RFQFECriteriaSupportingEvidenceID { get; set; }
        public int RFQID { get; set; }
        public string Heading { get; set; }
        public string Content { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }
        public int RFQFECriteriaID { get; set; }
        public bool Deleted { get; set; }
        public string CreatedByUserEmail { get; set; }
        public string EditedByUserEmail { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFECriteriaSupportingEvidence
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFECriteriaSupportingEvidenceID = dt.GetDataCellValue(0, "RFQFECriteriaSupportingEvidenceID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    Heading = dt.GetDataCellValue(0, "Heading");
                    Content = dt.GetDataCellValue(0, "Content");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    RFQFECriteriaID = dt.GetDataCellValue(0, "RFQFECriteriaID").ToInt32();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CreatedByUserEmail = dt.GetDataCellValue(0, "CreatedByUserEmail");
                    EditedByUserEmail = dt.GetDataCellValue(0, "EditedByUserEmail");
                    DeletedByUserEmail = dt.GetDataCellValue(0, "DeletedByUserEmail");
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidence.SelectRFQFECriteriaSupportingEvidenceDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFECriteriaSupportingEvidence for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFECriteriaSupportingEvidence> GetListSearch(string searchValue)
        {
            List<RFQFECriteriaSupportingEvidence> list = new List<RFQFECriteriaSupportingEvidence>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaSupportingEvidenceListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFECriteriaSupportingEvidence
                            {
                                RFQFECriteriaSupportingEvidenceID = d.Field<int>("RFQFECriteriaSupportingEvidenceID"),
                                RFQID = d.Field<int>("RFQID"),
                                Heading = d.Field<string>("Heading"),
                                Content = d.Field<string>("Content"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                RFQFECriteriaID = d.Field<int>("RFQFECriteriaID"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQFECriteriaSupportingEvidence>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidence.SelectRFQFECriteriaSupportingEvidenceListSearch");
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
        /// Inserts or updates the specified RFQFECriteriaSupportingEvidence
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFECriteriaSupportingEvidence", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("Heading", SqlDbType.VarChar, Heading),
                    SQL.SQLParameter("Content", SqlDbType.Text, Content),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("RFQFECriteriaID", SqlDbType.Int, RFQFECriteriaID),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceIDOut"].Value != DBNull.Value)
                        {
                            RFQFECriteriaSupportingEvidenceID = (int)sqlManager.CurrentCommand.Parameters["RFQFECriteriaSupportingEvidenceIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidence.InsertUpdateRFQFECriteriaSupportingEvidence");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFECriteriaSupportingEvidence
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFECriteriaSupportingEvidence", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaSupportingEvidenceID", SqlDbType.Int, RFQFECriteriaSupportingEvidenceID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaSupportingEvidence.DeleteRFQFECriteriaSupportingEvidence");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}