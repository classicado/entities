using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Text.RegularExpressions;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class RequestAccreditation : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationsID { get; set; }
        public int RequestAccreditationID { get; set; }
        public int MasterAccreditationID { get; set; }
        public int AccreditationBodyID { get; set; }
        public string AccreditationBody { get; set; }
        public string AccreditationNumber { get; set; }
        public string RegistrationNumber { get; set; }
        public DateTime ?RegistrationDate { get; set; }
        public DateTime ?ExpiryDate { get; set; }
        public string Description { get; set; }
        public string GradingDesignation { get; set; }
        public bool IsVerified { get; set; }
        public int StatusID { get; set; }
        public string Status { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public DateTime LastVerificationDate { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public bool IsPotentiallyEmerging { get; set; }
        public bool RequestRemoved { get; set; }
        public bool CanDelete { get; set; }
        public string AccreditationNumberLabel { get; set; }
        public bool ResultsFound { get; set; }
        public DateTime SubmitDate { get; set; }
        public string IdentificationNumber { get; set; }
        public int MasterTGCSAID { get; set; }
        public string StatusText { get; set; }
        public int StarGrading { get; set; }
        public string Category { get; set; }
        public string SubCategory { get; set; }
        public string Url { get; set; }
        public DateTime AssessmentDate { get; set; }
        public DateTime VerificationDate { get; set; }
        public string MemberID { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestAccreditation
        /// </summary>
        /// <returns></returns>
        public void GetRequestDetails()
        {
            try
            {
                ResultsFound = false;

                var dt = sqlManager.ExcecuteDataTable("GetRequestAccreditationDetails", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    AccreditationBody = dt.GetDataCellValue(0, "AccreditationBody");
                    AccreditationNumber = dt.GetDataCellValue(0, "AccreditationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    StatusID = dt.GetDataCellValue(0, "StatusID").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.GetRequestDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetails()
        {
            try
            {
                ResultsFound = false;
                var dt = sqlManager.ExcecuteDataTable("GetAccreditationDetails", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsFound = true;
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    AccreditationBody = dt.GetDataCellValue(0, "AccreditationBody");
                    AccreditationNumberLabel = dt.GetDataCellValue(0, "AccreditationNumberLabel");
                    AccreditationNumber = dt.GetDataCellValue(0, "AccreditationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    StatusID = dt.GetDataCellValue(0, "StatusID").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    LastVerificationDate  = dt.GetDataCellValue(0, "LastVerificationDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void GetCIDBDetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetCIDBAccreditationDetails", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    AccreditationBody = dt.GetDataCellValue(0, "AccreditationBody");
                    AccreditationNumberLabel = dt.GetDataCellValue(0, "AccreditationNumberLabel");
                    AccreditationNumber = dt.GetDataCellValue(0, "AccreditationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    StatusID = dt.GetDataCellValue(0, "StatusID").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    LastVerificationDate = dt.GetDataCellValue(0, "LastVerificationDate").ToDateTime();
                    GradingDesignation = dt.GetDataCellValue(0, "GradingDesignation");
                    IsPotentiallyEmerging = dt.GetDataCellValue(0, "IsPotentiallyEmerging").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetTGCSADetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTGCSAAccreditationDetails", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    AccreditationBody = dt.GetDataCellValue(0, "AccreditationBody");
                    AccreditationNumberLabel = dt.GetDataCellValue(0, "AccreditationNumberLabel");
                    AccreditationNumber = dt.GetDataCellValue(0, "AccreditationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    StatusID = dt.GetDataCellValue(0, "StatusID").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    LastVerificationDate = dt.GetDataCellValue(0, "LastVerificationDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();

                    StatusText = dt.GetDataCellValue(0, "StatusText");
                    StarGrading = dt.GetDataCellValue(0, "StarGrading").ToInt32();
                    Category = dt.GetDataCellValue(0, "Category");
                    SubCategory = dt.GetDataCellValue(0, "SubCategory");
                    Url = dt.GetDataCellValue(0, "Url");
                    AssessmentDate = dt.GetDataCellValue(0, "AssessmentDate").ToDateTime();
                    MemberID = dt.GetDataCellValue(0, "MemberID");
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetMasterTGCSADetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTGCSADetailsList", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationsID),
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterTGCSAID = dt.GetDataCellValue(0, "RequestTGCSAID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    StatusText = dt.GetDataCellValue(0, "StatusText");
                    StarGrading = dt.GetDataCellValue(0, "StarGrading").ToInt32();
                    Category = dt.GetDataCellValue(0, "Category");
                    SubCategory = dt.GetDataCellValue(0, "SubCategory");
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Url = dt.GetDataCellValue(0, "Url");
                    AssessmentDate = dt.GetDataCellValue(0, "AssessmentDate").ToDateTime();
                    VerificationDate = dt.GetDataCellValue(0, "VerificationDate").ToDateTime();
                    MemberID = dt.GetDataCellValue(0, "MemberID");
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    LastVerificationDate = dt.GetDataCellValue(0, "VerificationDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestAccreditation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestAccreditation> GetList()
        {
            List<RequestAccreditation> list = new List<RequestAccreditation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAccreditationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationsID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestAccreditation
                            {
                                RequestAccreditationID = d.Field<int>("RequestAccreditationID"),
                                MasterAccreditationID = d.Field<int>("MasterAccreditationID"),
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                AccreditationBody = d.Field<string>("AccreditationBody"),
                                AccreditationNumber = d.Field<string>("AccreditationNumber"),
                                RegistrationDate = d.Field<DateTime>("RegistrationDate"),
                                ExpiryDate = d.Field<DateTime>("ExpiryDate"),
                                Description = d.Field<string>("Description"),
                                IsVerified = d.Field<bool>("IsVerified"),
                                LastVerificationDate = d.Field<DateTime>("LastVerificationDate") != null?  d.Field<DateTime>("LastVerificationDate"):new DateTime(1900,1,1),
                                StatusID = d.Field<int>("StatusID"),
                                Status = d.Field<string>("Status"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CanDelete = d.Field<bool>("CanDelete")
                            }).ToList<RequestAccreditation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.SelectRequestAccreditationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public bool CheckAccreditationInfoBelongToSupplier(int RequestSupplierIdentificationID, int MasterSupplierIdentificationID, string ContractorRegistrationNumber)
        {
            bool ContractorRegNoMatchOut = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckAccreditationInfoBelongToSupplier", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("ContractorRegistrationNumber", SqlDbType.VarChar, ContractorRegistrationNumber),
                    SQL.SQLParameter("SupplierRegistrationNumberOut", SqlDbType.VarChar, 50, ParameterDirection.Output),
                    SQL.SQLParameter("ContractorRegNoMatchOut", SqlDbType.Bit, 4, ParameterDirection.Output)
                });

                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["ContractorRegNoMatchOut"].Value != DBNull.Value)
                    {

                    }
                    if (sqlManager.CurrentCommand.Parameters["SupplierRegistrationNumberOut"].Value != DBNull.Value)
                    {
                        RegistrationNumber = sqlManager.CurrentCommand.Parameters["SupplierRegistrationNumberOut"].Value.ToString();

                        ContractorRegNoMatchOut = Regex.Replace(RegistrationNumber, @"[^a-zA-Z0-9 -]", "").ToUpper().Replace(" ","") == Regex.Replace(ContractorRegistrationNumber, @"[^a-zA-Z0-9 -]", "").ToUpper().Replace(" ", "") ? true : false;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.CheckAccreditationInfoBelongToSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return ContractorRegNoMatchOut;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestAccreditation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestAccreditation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("AccreditationBodyID", SqlDbType.VarChar, AccreditationBodyID.ToString()),
                    SQL.SQLParameter("AccreditationNumber", SqlDbType.VarChar, AccreditationNumber),
                    SQL.SQLParameter("RegistrationDate", SqlDbType.DateTime, RegistrationDate.NormalizeDateTime()),
                    SQL.SQLParameter("ExpiryDate", SqlDbType.DateTime, ExpiryDate.NormalizeDateTime()),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("IsVerified", SqlDbType.Bit, IsVerified),
                    SQL.SQLParameter("LastVerificationDate", SqlDbType.DateTime, LastVerificationDate.NormalizeDateTime()),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, StatusID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate.NormalizeDateTime()),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate.NormalizeDateTime()),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                    SQL.SQLParameter("RequestAccreditationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestAccreditationIDOut"].Value != DBNull.Value)
                    {
                        RequestAccreditationID = (int)sqlManager.CurrentCommand.Parameters["RequestAccreditationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.InsertUpdateRequestAccreditation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateRequestTGCSA()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateTGCSA", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("StatusText", SqlDbType.VarChar, StatusText.ToString()),
                    SQL.SQLParameter("StarGrading", SqlDbType.Int, StarGrading),
                    SQL.SQLParameter("Category", SqlDbType.VarChar, Category),
                    SQL.SQLParameter("SubCategory", SqlDbType.VarChar, SubCategory),
                    SQL.SQLParameter("Url", SqlDbType.VarChar, Url),
                    SQL.SQLParameter("AssessmentDate", SqlDbType.DateTime, AssessmentDate.NormalizeDateTime()),
                    SQL.SQLParameter("ExpiryDate", SqlDbType.DateTime, ExpiryDate.NormalizeDateTime()),
                    SQL.SQLParameter("VerificationDate", SqlDbType.DateTime, VerificationDate.NormalizeDateTime()),
                    SQL.SQLParameter("MemberID", SqlDbType.VarChar, MemberID),
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreatedDate.NormalizeDateTime()),
                    SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate.NormalizeDateTime())
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.InsertUpdateRequestAccreditation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestAccreditation
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestAccreditation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("RequestRemoved", SqlDbType.Bit, 4, ParameterDirection.Output)
                });
                
                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value != DBNull.Value)
                    {
                        RequestRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.DeleteRequestAccreditation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}