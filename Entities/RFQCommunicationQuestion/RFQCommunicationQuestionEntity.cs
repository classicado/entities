using CentralSupplierDatabase.Models.Request.RFQCommunicationQuestion;
using CentralSupplierDatabase.Models.Response.RFQCommunicationQuestion;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities.RFQCommunicationQuestion
{
    public class RFQCommunicationQuestionEntity : EntityBase 
    {
        public List<RFQCommunicationQuestionResponseData> GetRFQCommunicationQuestions(RFQCommunicationQuestionRequest questionRequest)
        {
            List<RFQCommunicationQuestionResponseData> list = new List<RFQCommunicationQuestionResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommunicationQuestions", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, questionRequest.RFQId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, questionRequest.SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQCommunicationQuestionResponseData
                            {
                                QuestionId = d.Field<int>("RFQCommunicationQuestionId"), 
                                Question = d.Field<string>("Question"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                MDRFQCommunicationId = d.Field<int?>("MDRFQCommunicationId")
                            }).ToList<RFQCommunicationQuestionResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.GetRFQCommunicationQuestions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQCommunicationQuestionResponseData> GetRFQCommunicationUnAnsweredQuestions(RFQCommunicationQuestionRequest questionRequest)
        {
            List<RFQCommunicationQuestionResponseData> list = new List<RFQCommunicationQuestionResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommunicationUnAnsweredQuestions", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, questionRequest.RFQId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQCommunicationQuestionResponseData
                            {
                                QuestionId = d.Field<int>("RFQCommunicationQuestionId"),
                                Question = d.Field<string>("Question"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                SupplierNumber = d.Field<string>("SupplierNumber")
                            }).ToList<RFQCommunicationQuestionResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.GetRFQCommunicationUnAnsweredQuestions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQCommunicationQuestionAndAnswerResponseData> GetMyRFQCommunicationQuestionAndAnswers(RFQCommunicationQuestionRequest questionRequest, int userId)
        {
            List<RFQCommunicationQuestionAndAnswerResponseData> list = new List<RFQCommunicationQuestionAndAnswerResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMyRFQCommunicationQuestionAndAnswers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, questionRequest.RFQId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, questionRequest.SupplierNumber),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQCommunicationQuestionAndAnswerResponseData
                            {
                                Answer = d.Field<string>("Answer"),
                                ACreateDate = d.Field<DateTime?>("ACreateDate"),
                                QuestionId = d.Field<int>("RFQCommunicationQuestionId"),
                                QCreateDate = d.Field<DateTime>("QCreateDate")
                            }).ToList<RFQCommunicationQuestionAndAnswerResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.GetMyRFQCommunicationQuestionAndAnswers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public void SubmitQuestion(SubmitQuestionRequest questionRequest, int UserId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SubmitQuestion", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, questionRequest.RFQId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, questionRequest.SupplierNumber),
                    SQL.SQLParameter("Question", SqlDbType.VarChar, questionRequest.Question_),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId)
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.SubmitQuestions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void SubmitQuestionAndAnswer(QnA qa, int UserId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SubmitQuestionAndAnswer", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, qa.RFQId),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, qa.SupplierNumber),
                    SQL.SQLParameter("QuestionId", SqlDbType.Int, qa.QuestionId),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("Answer", SqlDbType.VarChar, qa.Answere),
                    SQL.SQLParameter("MDRFQCommunicationId", SqlDbType.Int, qa.ReasonId)
                    
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.SubmitQuestionAndAnswer");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RFQCommunicationQuestionAndAnswerResponseData> GetRFQCommunicationAnsweredQuestions(RFQCommunicationQuestionRequest questionRequest)
        {
            List<RFQCommunicationQuestionAndAnswerResponseData> list = new List<RFQCommunicationQuestionAndAnswerResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommunicationAnsweredQuestions", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQId", SqlDbType.Int, questionRequest.RFQId),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQCommunicationQuestionAndAnswerResponseData
                            {
                                Answer = d.Field<string>("Answer"),
                                ACreateDate = d.Field<DateTime?>("ACreateDate"),
                                QuestionId = d.Field<int>("RFQCommunicationQuestionId"),
                                QCreateDate = d.Field<DateTime>("QCreateDate"),
                                AnsweredBy = d.Field<string>("AnsweredBy")
                            }).ToList<RFQCommunicationQuestionAndAnswerResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQCommunicationQuestion.GetRFQCommunicationAnsweredQuestions");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
