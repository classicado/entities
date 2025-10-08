/*
using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQSupplierCriteriaAttachmentsAnswers : EntityBase
    {
        #region Properties

        public Guid AnswerID { get; set; }
        public int AttachmentID { get; set; }
        public  string Content { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }
        public string SupplierNumber { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQSupplierCriteriaAttachmentsAnswers
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQSupplierCriteriaAttachmentsAnswersDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AnswerID", SqlDbType.UniqueIdentifier, AnswerID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    AnswerID = dt.GetDataCellValue(0, "AnswerID");
                    AttachmentID = dt.GetDataCellValue(0, "AttachmentID").ToInt32();
                    Content = dt.GetDataCellValue(0, "Content");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQSupplierCriteriaAttachmentsAnswers.SelectRFQSupplierCriteriaAttachmentsAnswersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQSupplierCriteriaAttachmentsAnswers for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQSupplierCriteriaAttachmentsAnswers> GetListSearch(string searchValue)
        {
            List<RFQSupplierCriteriaAttachmentsAnswers> list = new List<RFQSupplierCriteriaAttachmentsAnswers>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQSupplierCriteriaAttachmentsAnswersListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQSupplierCriteriaAttachmentsAnswers
                            {
                                AnswerID = d.Field<Guid>("AnswerID"),
                                AttachmentID = d.Field<int>("AttachmentID"),
                                Content = d.Field<>("Content"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                
                            }).ToList<RFQSupplierCriteriaAttachmentsAnswers>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQSupplierCriteriaAttachmentsAnswers.SelectRFQSupplierCriteriaAttachmentsAnswersListSearch");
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
        /// Inserts or updates the specified RFQSupplierCriteriaAttachmentsAnswers
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQSupplierCriteriaAttachmentsAnswers", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("AnswerID", SqlDbType.UniqueIdentifier, AnswerID),
                    SQL.SQLParameter("AttachmentID", SqlDbType.Int, AttachmentID),
                    SQL.SQLParameter("Content", SqlDbType.VarChar, Content),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("AnswerIDOut", SqlDbType.UniqueIdentifier, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["AnswerIDOut"].Value != DBNull.Value)
                        {
                            AnswerID = (Guid)sqlManager.CurrentCommand.Parameters["AnswerIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQSupplierCriteriaAttachmentsAnswers.InsertUpdateRFQSupplierCriteriaAttachmentsAnswers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQSupplierCriteriaAttachmentsAnswers
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQSupplierCriteriaAttachmentsAnswers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AnswerID", SqlDbType.UniqueIdentifier, AnswerID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQSupplierCriteriaAttachmentsAnswers.DeleteRFQSupplierCriteriaAttachmentsAnswers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}*/