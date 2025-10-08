using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQCommunicationAnswer : EntityBase
    {
        #region Properties

        public int RFQCommunicationAnswerId { get; set; }
        public string Answer { get; set; }
        public DateTime CreateDate { get; set; }
        public int CreatedBy { get; set; }
        public int RFQId { get; set; }
        public string SupplierNumber { get; set; }
        public int RFQCommunicationQuestionId { get; set; }
        public int AnsweredBy { get; set; }
        public bool IsRead { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQCommunicationAnswer
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommunicationAnswerDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQCommunicationAnswerId", SqlDbType.Int, RFQCommunicationAnswerId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQCommunicationAnswerId = dt.GetDataCellValue(0, "RFQCommunicationAnswerId").ToInt32();
                    Answer = dt.GetDataCellValue(0, "Answer");
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    CreatedBy = dt.GetDataCellValue(0, "CreatedBy").ToInt32();
                    RFQId = dt.GetDataCellValue(0, "RFQId").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    RFQCommunicationQuestionId = dt.GetDataCellValue(0, "RFQCommunicationQuestionId").ToInt32();
                    AnsweredBy = dt.GetDataCellValue(0, "AnsweredBy").ToInt32();
                    IsRead = dt.GetDataCellValue(0, "IsRead").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationAnswer.SelectRFQCommunicationAnswerDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQCommunicationAnswer for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQCommunicationAnswer> GetListSearch(string searchValue)
        {
            List<RFQCommunicationAnswer> list = new List<RFQCommunicationAnswer>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommunicationAnswerListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQCommunicationAnswer
                            {
                                RFQCommunicationAnswerId = d.Field<int>("RFQCommunicationAnswerId"),
                                Answer = d.Field<string>("Answer"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                CreatedBy = d.Field<int>("CreatedBy"),
                                RFQId = d.Field<int>("RFQId"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                RFQCommunicationQuestionId = d.Field<int>("RFQCommunicationQuestionId"),
                                AnsweredBy = d.Field<int>("AnsweredBy"),
                                IsRead = d.Field<bool>("IsRead"),
                                
                            }).ToList<RFQCommunicationAnswer>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationAnswer.SelectRFQCommunicationAnswerListSearch");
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
        /// Inserts or updates the specified RFQCommunicationAnswer
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQCommunicationAnswer", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQCommunicationAnswerId", SqlDbType.Int, RFQCommunicationAnswerId),
                    SQL.SQLParameter("Answer", SqlDbType.Text, Answer),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("CreatedBy", SqlDbType.Int, CreatedBy),
                    SQL.SQLParameter("RFQId", SqlDbType.Int, RFQId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("RFQCommunicationQuestionId", SqlDbType.Int, RFQCommunicationQuestionId),
                    SQL.SQLParameter("AnsweredBy", SqlDbType.Int, AnsweredBy),
                    SQL.SQLParameter("IsRead", SqlDbType.Bit, IsRead),
                    SQL.SQLParameter("RFQCommunicationAnswerIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQCommunicationAnswerIdOut"].Value != DBNull.Value)
                        {
                            RFQCommunicationAnswerId = (int)sqlManager.CurrentCommand.Parameters["RFQCommunicationAnswerIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationAnswer.InsertUpdateRFQCommunicationAnswer");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQCommunicationAnswer
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQCommunicationAnswer", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQCommunicationAnswerId", SqlDbType.Int, RFQCommunicationAnswerId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationAnswer.DeleteRFQCommunicationAnswer");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}