using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using CentralSupplierDatabase.Models.Request;
using System.IO;
using System.Configuration;
using CentralSupplierDatabase.Models;
using CentralSupplierDatabase.Models.Response.SupplierCommodityQuestionnaire;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class MyQuestionnaire : EntityBase
    {
        #region Properties
        public int SupplierCommodityQuestionnareID { get; set; }
        public string QuestionnareNumber { get; set; }
        public int CommodityID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int AuthorisedBy { get; set; }
        public DateTime AuthorisedDate { get; set; }
        public DateTime QuestionnareEndDate { get; set; }
        public int MDQuestionaireStatusID { get; set; }
        public int MDSupplierCommodityQuestionarerRejectionReasonID { get; set; }
        public int IsActive { get; set; }
        public int UserID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        /// 

        public List<CommodityQuestionareAssessmentQuestionListResponseData> GetCommodityQuestionnareAssessments(CommodityQuestionnareAssessmentRequest request, int userId)
        {
            List<CommodityQuestionareAssessmentQuestionListResponseData> list = new List<CommodityQuestionareAssessmentQuestionListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareAssessmentDetailSetup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityQuestionareAssessmentQuestionListResponseData
                            {                                
                                CommodityQuestionnareAssessmentDetailID = d.Field<int>("CommodityQuestionnareAssessmentDetailID"),
                                SupplierCommodityQuestionnareID = d.Field<int>("SupplierCommodityQuestionnareID"),
                                Description = d.Field<string>("Description"),
                                AssessmentMethod = d.Field<string>("Name"),
                                IsDefault = d.Field<bool>("IsDefault"),
                                IsProvideEvidence = (d.IsNull("ProvideEvidence") ? "No" : ((d.Field<bool>("ProvideEvidence") == true) ? "Yes" : "No"))
                            }).ToList<CommodityQuestionareAssessmentQuestionListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnare");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<SupplierCommodityQuestionnaireListResponseData> GetListFindQuestionnare(SupplierCommodityQuestionareListRequest request, int userId)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetFindCommodityQuestionnareList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommodityId", SqlDbType.Int, request.CommodityId),
                    SQL.SQLParameter("@GovermentID", SqlDbType.Int, request.GovermentTypeID),
                    SQL.SQLParameter("@LoggedGovermentID", SqlDbType.Int, request.LoggedGovermentTypeID),
                    SQL.SQLParameter("@MDQuestionaireStatusID", SqlDbType.Int, request.SelectedStatus),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnaireListResponseData
                            {
                                SupplierCommodityQuestionareID = d.Field<int>("SupplierCommodityQuestionnareID"),
                                QuestionnareNumber = d.Field<string>("QuestionnareNumber"),
                                CommodityID = d.Field<int>("CommodityID"),
                                Description = d.Field<string>("CommodityName"),
                                Organ_of_State = d.Field<string>("OrganOfState"),                             
                                QuestionnareEndDate = d.Field<DateTime>("QuestionnareEndDate"),
                                MDQuestionaireStatusID = d.Field<int>("MDQuestionaireStatusID"),
                                NumberOfQuestions  = d.Field<int>("Number Of Questions"),
                                MDQuestionaireStatus = d.Field<string>("QuestionnareStatus")
                            }).ToList<SupplierCommodityQuestionnaireListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnare");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierCommodityQuestionnaireListResponseData> GetSupplierCommodityQuestionnare(SupplierCommodityQuestionareListRequest request, int userId)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommoditySearchPhrase", SqlDbType.VarChar, request.SearchValue),
                    SQL.SQLParameter("@MyQuestionnare", SqlDbType.Bit, request.MyQuestionare),
                    SQL.SQLParameter("@GovermentID", SqlDbType.Int, request.GovermentTypeID),
                    SQL.SQLParameter("@QuestionnareStatus", SqlDbType.Int, request.SelectedStatus),
                    SQL.SQLParameter("@QuestionnareNumber", SqlDbType.VarChar, ((request.QuestionNumber == null) ? "" : request.QuestionNumber)),
                    SQL.SQLParameter("@Authorise", SqlDbType.Int, request.OptionID),
                    
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnaireListResponseData
                            {
                                SupplierCommodityQuestionareID = d.Field<int>("SupplierCommodityQuestionnareID"),
                                QuestionnareNumber = d.Field<string>("QuestionnareNumber"),
                                CommodityID = d.Field<int>("CommodityID"),
                                Description = d.Field<string>("CommodityName"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedByUser = String.Format("{0} / {1}", d.Field<string>("CreatedByUser"), d.Field<string>("CreatedDates")),
                                Createdby = d.Field<string>("CreatedByUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.IsNull("EditUserID") ? 0 : d.Field<int>("EditUserID"),
                                EditDate = d.IsNull("EditDate") ? d.Field<DateTime>("CreatedDate") : d.Field<DateTime>("EditDate"),
                                AuthorisedBy = d.IsNull("AuthorisedBy") ? 0 : d.Field<int>("AuthorisedBy"),
                                AuthorisedByEmail = d.IsNull("AuthorisedBy") ? "" : String.Format("{0} / {1}", d.Field<string>("AuthorisedByEmail"), d.Field<string>("AuthorisedDates")),
                                AuthorisedDate = d.IsNull("AuthorisedDate") ? DateTime.Now : d.Field<DateTime>("AuthorisedDate"),
                                QuestionnareEndDate = d.Field<DateTime>("QuestionnareEndDate"),
                                MDQuestionaireStatusID = d.Field<int>("MDQuestionaireStatusID"),
                                MDSupplierCommodityQuestionarerRejectionReasonID = 0,
                                IsActive = d.Field<bool>("IsActive"),
                                MDQuestionaireStatus = d.Field<string>("QuestionnareStatus")
                            }).ToList<SupplierCommodityQuestionnaireListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnare");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public SupplierCommodityQuestionnaireListResponseData GetSupplierCommodityQuestionnareComments(SupplierCommodityQuestionareListRequest request)
        {

             string commments = "";
             SupplierCommodityQuestionnaireListResponseData data = new SupplierCommodityQuestionnaireListResponseData();
             List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierCommodityQuestionnareComments", CommandType.StoredProcedure, new List<SqlParameter>() {
                                SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnaireListResponseData
                            {
                                Name = dt.GetDataCellValue(0, "Name").ToString(),
                                Surname = dt.GetDataCellValue(0, "Surname").ToString(),
                                CreatedDates = dt.GetDataCellValue(0, "CreateDates").ToString(),
                                Comments = dt.GetDataCellValue(0, "Comment").ToString()

                            }).ToList();



                    foreach (var x in list)
                    {
                        commments += commments + string.Format("{0} {1} {2}\n{3}\n\n", x.Name, x.Surname, x.CreatedDates, x.Comments);

                    }


                    data.Comments = commments;

                }
                else
                    data.Comments = "";



            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnareData");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return data;
        }

        public SupplierCommodityQuestionnaireListResponseData GetSupplierCommodityQuestionnareData(SupplierCommodityQuestionareListRequest request)
        {
            SupplierCommodityQuestionnaireListResponseData data = new SupplierCommodityQuestionnaireListResponseData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                });


         
                if (dt.Rows.Count > 0)
                {
                    data.SupplierCommodityQuestionareID = dt.GetDataCellValue(0, "SupplierCommodityQuestionnareID").ToInt32();
                    data.QuestionnareNumber = dt.GetDataCellValue(0, "QuestionnareNumber").ToString();
                    data.CommodityID = dt.GetDataCellValue(0, "CommodityID").ToInt32();
                    data.Description = dt.GetDataCellValue(0, "CommodityName").ToString();               
                    data.QuestionnareEndDate = dt.GetDataCellValue(0, "QuestionnareEndDate").ToDateTime();
                    data.MDSupplierCommodityQuestionarerRejectionReasonID = 0;
                    data.MDQuestionaireStatus = dt.GetDataCellValue(0, "QuestionnareStatus").ToString();
                    data.Segment = dt.GetDataCellValue(0, "SegmentName").ToString();
                    data.Family = dt.GetDataCellValue(0, "FamilyName").ToString();
                    data.Class = dt.GetDataCellValue(0, "ClassName").ToString();
                    data.MDQuestionaireStatusID = dt.GetDataCellValue(0, "MDQuestionaireStatusID").ToInt32();
                    data.CreatedUserID = dt.GetDataCellValue(0, "MDQuestionaireStatusID").ToInt32();
                    data.CreatedByUser = dt.GetDataCellValue(0, "CreatedByUser").ToString();
                    data.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    data.CreatedDates = dt.GetDataCellValue(0, "CreatedDates").ToString();
                    data.EditDates = dt.GetDataCellValue(0, "EditDates").ToString();
                    data.QuestionnareStatus = dt.GetDataCellValue(0, "QuestionnareStatus").ToString();                    

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "EditDate")))
                    {
                        data.EditDate = DateTime.Now;
                    }
                    else
                    {
                        data.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "EditUserID")))
                    {
                        data.EditByUserID = "";
                    }
                    else
                    {
                        data.EditByUserID = dt.GetDataCellValue(0, "EditByUserID").ToString();
                    }


                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "AuthorisedBy")))
                    {
                        data.AuthorisedBy = 0;
                    }
                    else
                    {
                        data.AuthorisedBy = dt.GetDataCellValue(0, "AuthorisedBy").ToInt32();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "Comments")))
                    {
                        data.Comments = "";
                    }
                    else
                    {
                        data.Comments = dt.GetDataCellValue(0, "Comments").ToString();
                    }


                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "RejectedReason")))
                    {
                        data.Reason = "";
                    }
                    else
                    {
                        data.Reason = dt.GetDataCellValue(0, "RejectedReason").ToString();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnareData");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return data;
        }
        
        public List<SupplierCommodityQuestionnaireListResponseData> GetSearchSupplierCommodityQuestionnare(SupplierCommodityQuestionareListRequest request)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommoditySearchPhrase", SqlDbType.VarChar, request.SearchValue),
                    SQL.SQLParameter("@MyQuestionnare", SqlDbType.Bit, request.MyQuestionare),
                    SQL.SQLParameter("@LoggedInUser", SqlDbType.Int, request.LoggedInUser),
                    SQL.SQLParameter("@QuestionnareStatus", SqlDbType.Int, request.SelectedStatus),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnaireListResponseData
                            {
                                SupplierCommodityQuestionareID = d.Field<int>("SupplierCommodityQuestionnareID"),
                                QuestionnareNumber = d.Field<string>("QuestionnareNumber"),
                                CommodityID = d.Field<int>("CommodityID"),
                                Description = d.Field<string>("CommodityName"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedByUser = String.Format("{0} / {1}", d.Field<string>("CreatedByUser"), d.Field<string>("CreatedDates")),
                                Createdby = d.Field<string>("CreatedByUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.IsNull("EditUserID") ? 0 : d.Field<int>("EditUserID"),
                                EditDate = d.IsNull("EditDate") ? d.Field<DateTime>("CreatedDate") : d.Field<DateTime>("EditDate"),
                                AuthorisedBy = d.IsNull("AuthorisedBy") ? 0 : d.Field<int>("AuthorisedBy"),
                                AuthorisedByEmail = d.IsNull("AuthorisedBy") ? "" : String.Format("{0} / {1}", d.Field<string>("AuthorisedByEmail"), d.Field<string>("AuthorisedDate")),
                                AuthorisedDate = d.IsNull("AuthorisedDate") ? DateTime.Now : d.Field<DateTime>("AuthorisedDate"),
                                QuestionnareEndDate = d.Field<DateTime>("QuestionnareEndDate"),
                                MDQuestionaireStatusID = d.Field<int>("MDQuestionaireStatusID"),
                                MDSupplierCommodityQuestionarerRejectionReasonID = 0,
                                IsActive = d.Field<bool>("IsActive"),
                                MDQuestionaireStatus = d.Field<string>("QuestionnareStatus")
                            }).ToList<SupplierCommodityQuestionnaireListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierCommodityQuestionnare");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<SupplierCommodityQuestionnareStatusResponseData> GetCommodityQuestionnareStatusList()
        {
            List<SupplierCommodityQuestionnareStatusResponseData> list = new List<SupplierCommodityQuestionnareStatusResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnareStatusResponseData
                            {
                                MDQuestionaireStatusID = d.Field<int>("MDQuestionaireStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierCommodityQuestionnareStatusResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetCommodityQuestionnareStatusList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<CommodityQuestionnareAssessmentRejectionResponseData> GetAssessmentRejectionReasons()
        {
            List<CommodityQuestionnareAssessmentRejectionResponseData> list = new List<CommodityQuestionnareAssessmentRejectionResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareRejectionList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityQuestionnareAssessmentRejectionResponseData
                            {
                                MDCommodityQuestionarerRejectionReasonID = d.Field<int>("MDCommodityQuestionarerRejectionReasonID"),
                                Name = d.Field<string>("Name")
                            }).ToList<CommodityQuestionnareAssessmentRejectionResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentRejectionReasons");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<SupplierCommodityQuestionnareAssessmentResponseData> GetCommodityQuestionnareAssessmentMethodList()
        {
            List<SupplierCommodityQuestionnareAssessmentResponseData> list = new List<SupplierCommodityQuestionnareAssessmentResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareAssessmentMethodList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierCommodityQuestionnareAssessmentResponseData
                            {
                                MDQuestionnareAssesmentMethodID = d.Field<int>("MDQuestionnareAssesmentMethodID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierCommodityQuestionnareAssessmentResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentMethodlist");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Create Assessment Questions
                

        public QuestionnareAssessmentMethodQuestionsReponseData GetAssessmentQuestionsLineDetails(CommodityQuestionnareAssessmentRequest request)
        {
            QuestionnareAssessmentMethodQuestionsReponseData data = new QuestionnareAssessmentMethodQuestionsReponseData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareAssessmentDetailSetup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                    SQL.SQLParameter("@CommodityQuestionnareAssessmentDetailID", SqlDbType.Int, request.CommodityQuestionnareAssessmentDetailID)
                });

                if (dt.Rows.Count > 0)
                {

                    try
                    {
                        data.Description = dt.GetDataCellValue(0, "Description").ToString();
                        data.MDMDQuestionnareAssesmentMethodID = dt.GetDataCellValue(0, "MDMDQuestionnareAssesmentMethodID").ToInt32();

                        if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "ProvideEvidence")))
                        {
                            data.ProvideEvidence = false;
                        }
                        else
                        {
                            data.ProvideEvidence = dt.GetDataCellValue(0, "ProvideEvidence").ToBoolean();
                        }

                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.GetCommodityQuestionnareAssessmentDetailSetup");

                        return null;
                    }
                    finally
                    {
                        sqlManager.CloseConnectionNoTransaction();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetCommodityQuestionnareAssessmentDetailSetup");
                return null;
            }

            return data;
        }


        public bool CheckDuplicateCommodityQuestionnareQuestionsOnEdit(CommodityQuestionnareAssessmentRequest request)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareQuestionsCheckDupplicateOnEdit", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                    SQL.SQLParameter("@Description", SqlDbType.VarChar, request.Description),
                    SQL.SQLParameter("@MDMDQuestionnareAssesmentMethodID", SqlDbType.Int, request.MDMDQuestionnareAssesmentMethodID),
                    SQL.SQLParameter("@CommodityQuestionnareAssessmentDetailID", SqlDbType.Int, request.CommodityQuestionnareAssessmentDetailID)
                });

                if (dt.Rows.Count > 0)
                {

                    try
                    {
                        return true;
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentMethodlist");

                        return true;
                    }
                    finally
                    {
                        sqlManager.CloseConnectionNoTransaction();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierCommodityQuestionnare");
                return true;
            }

            return false;
        }

        public bool CheckDuplicateCommodityQuestionnareQuestions(CommodityQuestionnareAssessmentRequest request)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityQuestionnareQuestionsCheckDupplicate", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                    SQL.SQLParameter("@Description", SqlDbType.VarChar, request.Description),
                    SQL.SQLParameter("@MDMDQuestionnareAssesmentMethodID", SqlDbType.Int, request.MDMDQuestionnareAssesmentMethodID)             
                });

                if (dt.Rows.Count > 0)
                {

                    try
                    {
                        return true;
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentMethodlist");

                        return true;
                    }
                    finally
                    {
                        sqlManager.CloseConnectionNoTransaction();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierCommodityQuestionnare");
                return true;
            }

            return false;
        }
     
        public void DeleteSupplierCommodityAssessmentDetail(CommodityQuestionnareAssessmentRequest request, int UseID)
        {


            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("DeleteSupplierCommodityAssessmentDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommodityQuestionnareAssessmentDetailID", SqlDbType.Int, request.CommodityQuestionnareAssessmentDetailID),
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.DeleteSupplierCommodityAssessmentDetail");
            }

        }
        public void SaveSupplierCommodityQuestionnare(CommodityQuestionnareAssessmentRequest request, int UseID)
        {


            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SaveSupplierCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),               
                    SQL.SQLParameter("@MDQuestionaireStatus", SqlDbType.VarChar, request.MDQuestionaireStatus),
                    SQL.SQLParameter("@LoggedInUserID", SqlDbType.VarChar, UseID),
                    SQL.SQLParameter("@AssessmentDate", SqlDbType.DateTime, request.AssessmentDate),                    
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SaveSupplierCommodityQuestionnare");
            }

        }
        public void UpdateQuestionnareAssessmentDetailSetup(CommodityQuestionnareAssessmentRequest request, int UseID)
        {


            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("UpdateQuestionnareAssessmentDetailSetup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommodityQuestionnareAssessmentDetailID", SqlDbType.Int, request.CommodityQuestionnareAssessmentDetailID),
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                    SQL.SQLParameter("@Description", SqlDbType.VarChar, (request.Description.Length > 250) ?  request.Description.Substring(0,250) : request.Description),
                    SQL.SQLParameter("@LoggedInUser", SqlDbType.Int, UseID),
                    SQL.SQLParameter("@MDMDQuestionnareAssesmentMethodID", SqlDbType.Int, request.MDMDQuestionnareAssesmentMethodID),
                    SQL.SQLParameter("@ProvideEvidence", SqlDbType.Bit, request.ProvideEvidence),
                    SQL.SQLParameter("@AssessmentDate", SqlDbType.DateTime, request.AssessmentDate),
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateQuestionnareAssessmentDetailSetup");
            }

        }
        public void AddCommodityQuestionnareAssessmentDetailSetup(CommodityQuestionnareAssessmentRequest request, int UseID)
        {
  

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CommodityQuestionnareAssessmentDetailSetup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                    SQL.SQLParameter("@Description", SqlDbType.VarChar, (request.Description.Length > 250) ?  request.Description.Substring(0,250) : request.Description),
                    SQL.SQLParameter("@LoggedInUser", SqlDbType.Int, UseID),
                    SQL.SQLParameter("@MDMDQuestionnareAssesmentMethodID", SqlDbType.Int, request.MDMDQuestionnareAssesmentMethodID),
                    SQL.SQLParameter("@IsDefault", SqlDbType.Bit, false),
                    SQL.SQLParameter("@ProvideEvidence", SqlDbType.Bit, request.ProvideEvidence),
                    SQL.SQLParameter("@AssessmentDate", SqlDbType.DateTime, request.AssessmentDate),
                });
               
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.AddCommodityQuestionnareAssessmentDetailSetup");
            }

        }

        #endregion

        #region Create Questionnare
       

        public bool CheckCommodityQuestionnare(SupplierCommodityQuestionnareAssessmentRequest request, int UseID)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@OptionID", SqlDbType.Int, (request.CommodityQuestionnareAssessmentDetailID == 0) ? 0 : 1),
                    SQL.SQLParameter("@CommodityID", SqlDbType.Int, request.CommodityID),
                    SQL.SQLParameter("@GovermentID", SqlDbType.Int, request.GovermentTypeID),
                });

                if (dt.Rows.Count > 0)
                {

                    try
                    {
                        return true;
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentMethodlist");

                        return true;
                    }
                    finally
                    {
                        sqlManager.CloseConnectionNoTransaction();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierCommodityQuestionnare");
                return true;
            }

            return false;
        }
        
        public SupplierCommodityQuestionnaireListResponseData CreateQuestionnareFromExisting(SupplierCommodityQuestionnareAssessmentRequest request, int UseID)
        {
            SupplierCommodityQuestionnaireListResponseData list = new SupplierCommodityQuestionnaireListResponseData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CreateSupplierCommodityQuestionnareFromExisting", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommodityID", SqlDbType.Int, request.CommodityID),
                    SQL.SQLParameter("@LoggedInUserID", SqlDbType.Int, UseID),                    
                    SQL.SQLParameter("@SupplierCommodityQuestionnareId", SqlDbType.Int, request.SupplierCommodityQuestionareID),
                    SQL.SQLParameter("@QuestionnareEndDate", SqlDbType.DateTime, request.QuestionnareEndDate),
                    SQL.SQLParameter("@GovermentID", SqlDbType.Int, request.GovermentTypeID)
                });

                if (dt.Rows.Count > 0)
                {

                    list.QuestionnareNumber = dt.GetDataCellValue(0, "QuestionnareNumber").ToString();
                    list.SupplierCommodityQuestionareID = dt.GetDataCellValue(0, "SupplierCommodityQuestionnareID").ToInt32();
                    list.Organ_of_State = dt.GetDataCellValue(0, "OrganOfState").ToString();
                    list.NumberOfQuestions = dt.GetDataCellValue(0, "Ques").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierCommodityQuestionnare");
            }

            return list;
        }
        public void DeleteQuestionnare(CommodityQuestionnareAssessmentRequest request, int UseID)
        {

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("DeleteSupplierCommodityQuestionare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SupplierCommodityQuestionarID", SqlDbType.Int, request.SupplierCommodityQuestionnareID),
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.DeleteQuestionnare");
            }

        }


        public void AuthoriseQuestionnareAssessmentSubmit(SupplierCommodityQuestionnareAssessmentRequest request, int UseID)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("AuthoriseSupplierCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@LoggedInUserID", SqlDbType.Int, UseID),
                    SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, request.SupplierCommodityQuestionareID),
                    SQL.SQLParameter("@ApprovalValue", SqlDbType.VarChar, request.MDQuestionaireStatus),
                    SQL.SQLParameter("@Comments", SqlDbType.VarChar, request.Comment),
                    SQL.SQLParameter("@MDRejectionReasonID", SqlDbType.Int, request.MDSupplierCommodityQuestionarerRejectionReasonID),
                     
                });
               
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.AuthoriseQuestionnareAssessmentSubmit");
            }

        }

        public int CreateSupplierCommodityQuestionnare(SupplierCommodityQuestionnareAssessmentRequest request, int UseID)
        {
            List<SupplierCommodityQuestionnaireListResponseData> list = new List<SupplierCommodityQuestionnaireListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CreateSupplierCommodityQuestionnare", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@CommodityID", SqlDbType.Int, request.CommodityID),
                    SQL.SQLParameter("@LoggedInUserID", SqlDbType.Int, UseID),
                    SQL.SQLParameter("@QuestionnareEndDate", SqlDbType.DateTime, request.QuestionnareEndDate),
                    SQL.SQLParameter("@QuestionaireStatus", SqlDbType.VarChar, request.MDQuestionaireStatus),
                    SQL.SQLParameter("@GovermentID", SqlDbType.Int, request.GovermentTypeID)
                });

                if (dt.Rows.Count > 0)
                {

                    try
                    {

                                    SupplierCommodityQuestionnareID = dt.GetDataCellValue(0, "SupplierCommodityQuestionnareID").ToInt32();

                                    DataTable d_ = sqlManager.ExcecuteDataTable("CommodityQuestionnareAssessmentDetailSetup", CommandType.StoredProcedure, new List<SqlParameter>() {
                                                SQL.SQLParameter("@SupplierCommodityQuestionnareID", SqlDbType.Int, SupplierCommodityQuestionnareID),
                                                SQL.SQLParameter("@Description", SqlDbType.VarChar, "Meet the requirements and recommendations?"),
                                                SQL.SQLParameter("@LoggedInUser", SqlDbType.Int, UseID),
                                                SQL.SQLParameter("@MDMDQuestionnareAssesmentMethodID", SqlDbType.Int, 3),
                                                 SQL.SQLParameter("@ProvideEvidence", SqlDbType.Bit, false),                                                
                                                SQL.SQLParameter("@IsDefault", SqlDbType.Bit, true)
                                        });
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.GetAssessmentMethodlist");
                    }
                    finally
                    {
                        sqlManager.CloseConnectionNoTransaction();
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierCommodityQuestionnare");
            }

            return SupplierCommodityQuestionnareID;
        }

        #endregion

    }
}