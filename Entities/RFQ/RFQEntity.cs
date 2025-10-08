using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.ComponentModel.DataAnnotations;
using System.Web.Mvc;
using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Request.RFQ;
using CentralSupplierDatabase.Models.Request;
using CentralSupplierDatabase.Models;
using CentralSupplierDatabase.Models.EmailTemplates.Models;
using Org.BouncyCastle.Ocsp;
using System.Configuration;
using System.Web.WebPages;
using System.Data.SqlTypes;
using System.Xml.Schema;
using System.Web.UI.WebControls.WebParts;
using static CentralSupplierDatabase.Models.Base.PublicEnums;

namespace CentralSupplierDatabase.Entities
{
    public class RFQEntity : EntityBase
    {
        #region Properties

        public int RFQID { get; set; }
        public string UploadedBy { get; set; }
        public int fileCount { get; set; }
        public int RFQAwardingFileID { get; set; }
        public int OOSPublisherID { get; set; }
        public string OOsRFQCode { get; set; }
        public string FileSize { get; set; }
        public Guid CSDRFQCode { get; set; }
        public string Title { get; set; }
        public int RFQDistributorUserID { get; set; }
        public string GeneralInformation { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime DateForClarification { get; set; }
        public DateTime ClosingDate { get; set; }
        public DateTime? ValidityDate { get; set; }
        public DateTime? AwardDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public string EnquiryEmail { get; set; }
        public int InvitedSuppliersCount { get; set; }
        public int QuotationsReceivedCount { get; set; }
        public decimal QuotationsReceivedPercentage { get; set; }

        public int MDGovernmentTypeID { get; set; }

        public string DistributorName { get; set; }
        public string DistributorSurname { get; set; }
        public string DistributorCellphoneNumber { get; set; }
        public string DistributorEmail { get; set; }
        public bool RFQNumberExists { get; set; }
        public string OOSPublisher { get; set; }
        public string StatusName { get; set; }
        public string MDRFQAuthoriserStatusName { get; set; }
        public int? MDRFQStatusID { get; set; }
        public int? MDRFQQuotationStatusID { get; set; }
        public string CancellationReason { get; set; }
        public string EditUser { get; private set; }
        public string EditUserDistributorName { get; private set; }
        public string EditUserDistributorEmail { get; private set; }
        public int ViewdInvitations { get; private set; }
        public string RFQDistributor { get; private set; }
        public int? MDRFQCancellationReasonID { get; set; }

        public int RFQSearchCriteriasID { get; set; }
        public string SupplierCommodity { get; set; }
        public string SupplierLocation { get; set; }
        public bool SelectedSupplierTaxStatus { get; set; }
        public bool SelectedSupplierLocalAddress { get; set; }
        public string SelectedSupplierBBBEELevel { get; set; }
        public bool SelectedRestrictedSupplier { get; set; }
        public string CheckedCommodities { get; set; }
        public string CheckedLocations { get; set; }
        public bool HasValidBankAccount { get; set; }
        public bool HasYouth { get; set; }
        public bool HasDisabled { get; set; }
        public bool HasMilitaryVets { get; set; }
        public bool HasWomen { get; set; }
        public bool HasCooperative { get; set; }
        public bool HasLivingAreaInRTU { get; set; }
        public bool EntTypeEME { get; set; }
        public bool EntTypeQSE { get; set; }
        public bool EntTypeGE { get; set; }
        public string SelectedBeeStatusLevel { get; set; }
        public string SelectedBeeStatusLevelDescription { get; set; }
        public string SelectedPPPFADemographicOperator { get; set; }
        public string SelectedPPPFACriteria { get; set; }
        public bool ShowHasLivingAreaInRTU { get; set; }
        public bool Ownership51Perc { get; set; }
        public string SelectedAccBodies { get; set; }
        public bool AccPotentiallyEmerging { get; set; }
        public string SelectedAccOperator { get; set; }
        public bool ExcludeSuppliersInvited { get; set; }
        public bool ExcludeSuppliersAwarded { get; set; }
        public bool ExcludeSuppliersIssuedAPurchaseOrder { get; set; }
        public string ExcludeSuppliersSelectedPeriod { get; set; }
        public int ExcludeSuppliersInvitedByThisOoSID { get; set; }
        public string SelectedLocationType { get; set; }
        public int SelectedLocationID { get; set; }
        public int SelectedCommodityID { get; set; }
        public string SelectedCommodityType { get; set; }
        public int SelectedSupplierID { get; set; }
        public string SelectedSortType { get; set; }
        public string FileURL { get; set; }
        public string SupplierName { get; set; }
        public List<SelectListItem> BeeStatusLevels { get; set; }
        public int RespondToThisRFQ { get; private set; }
        public string SelectedMyRFQNoResponseReason { get; set; }
        public string Comment { get; set; }
        public int? MDRFQAuthoriserStatusID { get; set; }
        public string AuthoriserStatus { get; set; }
        public int AuthorisedBy { get; set; }
        public DateTime AuthorisedDate { get; set; }
        public int SubmittedCount { get; set; }
        public int PreferentialPointsID { get; set; }
        public int RFQNotificationCount { get; set; }

        public bool IsThereBriefingSession { get; set; }
        public bool IsBriefingSessionCompulsory { get; set; }
        public bool IsOpen { get; set; }
        public DateTime BriefingSessionDateTime { get; set; }
        public string BriefingSessionVenueLink { get; set; }

        public int ResendInvitationCounter { get; set; }
        public DateTime ResendInvitationLastDateTime { get; set; }
        public int MaximumRFQInvitationResends { get; set; }

        public int RFQPointID { get; set; }
        public int People { get; set; }
        public int BlackPeople { get; set; }
        public int Youth { get; set; }
        public int BlackYouth { get; set; }
        public int Women { get; set; }
        public int BlackWomen { get; set; }
        public int Disabled { get; set; }
        public int BlackDisabled { get; set; }
        public int MilitaryVeterans { get; set; }
        public int BlackMilitaryVeterans { get; set; }
        public int Cooperatives { get; set; }
        public int BlackCooperatives { get; set; }
        public int RuralAreasOrTownships { get; set; }
        public int BlackRuralAreasOrTownships { get; set; }
        public int Other { get; set; }
        public int BlackOther { get; set; }
        public int EME { get; set; }
        public int QSE { get; set; }
        public int GE { get; set; }
        public int TotalPoints { get; set; }
        public bool FunctionalityEvaluationRequired { get; set; }
        public int MinimumThresholdScore { get; set; }
        public int MaximumScore { get; set; }
        public string ProcurementGoal { get; set; }
        public List<GoalViewModel> Goals { get; set; }


        public RFQEntity()
        {
           // sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }


        public class GoalViewModel
        {
            public int GoalId { get; set; }
            public string Description { get; set; }
            public int Points { get; set; }
            public bool Deleted { set; get; }
        }

        public List<CriteriaViewModel> EvaluationCriteriaAnswers { get; set; } = new List<CriteriaViewModel>();


        public class CriteriaAnswersViewModel
        {
            public int? CriteriaID { get; set; } // Database-generated or provided ID

            public Guid TempID { get; set; } = Guid.NewGuid(); // Unique identifier for temporary mapping


            public string CriteriaDescription { get; set; }

            public int Weight { get; set; }

            public bool Deleted { set; get; }
            public List<CriteriaEntry> CriteriaEntries { get; set; } = new List<CriteriaEntry>();

            public List<AttachmentAnswersViewModel> Attachments { get; set; } = new List<AttachmentAnswersViewModel>();

            public CriteriaAnswersViewModel()
            {
                CriteriaEntries = new List<CriteriaEntry>();
                Attachments = new List<AttachmentAnswersViewModel>();
            }
        }

        public class AttachmentAnswersViewModel
        {
            public Guid AnswerID { get; set; } = Guid.NewGuid();

            public int RFQID { get; set; }

            public int CriteriaID { get; set; }

            public int AttachmentID { get; set; }

            public string Heading { get; set; }

            public string Content { get; set; }

            public int CreatedUserID { get; set; }

            public DateTime CreatedDate { get; set; } = DateTime.UtcNow;

            public int? EditedUserID { get; set; }

            public DateTime? EditedDate { get; set; }
            public string SupplierNumber { get; set; }

        }


        public List<CriteriaViewModel> EvaluationCriteria { get; set; } = new List<CriteriaViewModel>();

        public class CriteriaViewModel
        {
            public int? CriteriaID { get; set; } // Database-generated or provided ID

            public Guid TempID { get; set; } = Guid.NewGuid(); // Unique identifier for temporary mapping

            public string CriteriaDescription { get; set; }

            public int Weight { get; set; }

            public bool Deleted { set; get; }

            public List<CriteriaEntry> CriteriaEntries { get; set; } = new List<CriteriaEntry>();

            public List<AttachmentViewModel> Attachments { get; set; } = new List<AttachmentViewModel>();

            public CriteriaViewModel()
            {
                CriteriaEntries = new List<CriteriaEntry>();
                Attachments = new List<AttachmentViewModel>();
            }
        }

        public class CriteriaEntry
        {
            public int CriteriaEntryID { get; set; } // Unique identifier for the criteria entry

            public int? CriteriaID { get; set; } // Links this entry to its parent CriteriaViewModel

            public Guid TempID { get; set; } // Temporary unique identifier to map to CriteriaViewModel

            public string Description { get; set; }

            public int Value { get; set; }
        }

        public class AttachmentViewModel
        {
            public int AttachmentID { get; set; } // Unique identifier for the attachment

            public int? CriteriaID { get; set; } // Links this attachment to its parent CriteriaViewModel

            public Guid TempID { get; set; } // Temporary unique identifier to map to CriteriaViewModel

            public string Heading { get; set; }

            public string Content { get; set; }
        }


        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }

        public void AssignEditedValues(int createdUserID, DateTime editDate)
        {
            EditedUserID = createdUserID;
            EditedDate = editDate;
        }



        #endregion


        #region select rfq list with pagination

        public class PaginatedResult<T>
        {
            public List<T> Items { get; set; }
            public int PageNumber { get; set; }
            public int PageSize { get; set; }
            public int TotalItems { get; set; }
            public int TotalPages { get; set; }
            public bool HasPreviousPage { get; set; }
            public bool HasNextPage { get; set; }
        }

        public PaginatedResult<RFQEntity> GetListSearchPaginated(string searchValue, string selectedValue, bool isMyRFQ, int? closedRFQ, string authoriserStatus, int userId, int pageNumber, int pageSize)
        {
            List<RFQEntity> list = new List<RFQEntity>();
            int totalItems = 0;

            int? statusID = null;
            int? LoggedInUserID = null;

            if (isMyRFQ == true) LoggedInUserID = RFQDistributorUserID;

            if (searchValue == null) searchValue = "";

            if (selectedValue == "default")
            {
                statusID = null;
            }
            else if (selectedValue != "0" && selectedValue != null)
            {
                statusID = Int32.Parse(selectedValue);
            }

            try
            {
                // First, get the total count of items
                DataTable countDt = sqlManager.ExcecuteDataTable("GetRFQListSearchCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID == null ? DBNull.Value : (object)LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("ClosedRFQ", SqlDbType.Int, closedRFQ == null ? DBNull.Value : (object)closedRFQ),
                    SQL.SQLParameter("AuthoriserStatus", SqlDbType.VarChar, authoriserStatus),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });

                if (countDt.Rows.Count > 0)
                {
                    totalItems = Convert.ToInt32(countDt.Rows[0]["TotalCount"]);
                }

                // Then get the paginated data
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQListSearchPaginated", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID == null ? DBNull.Value : (object)LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("ClosedRFQ", SqlDbType.Int, closedRFQ == null ? DBNull.Value : (object)closedRFQ),
                    SQL.SQLParameter("AuthoriserStatus", SqlDbType.VarChar, authoriserStatus),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId),
                    SQL.SQLParameter("PageNumber", SqlDbType.Int, pageNumber),
                    SQL.SQLParameter("PageSize", SqlDbType.Int, pageSize)
                });

                if (dt.Rows.Count > 0)
                {

                    /*
                    list = (from d in dt.AsEnumerable()
                            select new RFQEntity
                            {
                                RFQID = d.Field<int>("RFQID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                DateForClarification = d.Field<DateTime>("DateForClarification"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                InvitedSuppliersCount = d.Field<int>("InvitedSuppliersCount"),
                                StatusName = d.Field<string>("Status"),
                                ViewdInvitations = d.Field<int>("ViewdInvitations"),
                                IntentToRespondInvitations = d.Field<int>("IntentToRespondInvitations"),
                                RFQDistributor = d.Field<string>("RFQDistributor"),
                                MDRFQStatusID = d.Field<int?>("MDRFQStatusID"),
                                EnquiryEmail = d.Field<string>("EnquiryEmail"),
                                DistributorEmail = d.Field<string>("DistributorEmail"),
                                DistributorName = d.Field<string>("DistributorName"),
                                DistributorSurname = d.Field<string>("DistributorSurname"),
                                DistributorCellphoneNumber = d.Field<string>("DistributorCellphoneNumber"),
                                CancellationReason = d.Field<string>("CancellationReason"),
                                MDRFQCancellationReasonID = d.Field<int?>("MDRFQCancellationReasonID"),
                                RespondToThisRFQ = d.Field<int>("RespondToThisRFQ"),
                                ValidityDate = d.Field<DateTime?>("ValidityDate"),
                                AwardDate = d.Field<DateTime?>("AwardDate"),
                                MDRFQAuthoriserStatusID = d.Field<int?>("MDRFQAuthoriserStatusID"),
                                MDRFQAuthoriserStatusName = d.Field<string>("MDRFQAuthoriserStatusName"),
                                MDRFQQuotationStatusID = d.Field<int?>("MDRFQQuotationStatusID"),
                                SubmittedCount = d.Field<int>("SubmittedCount"),
                                RFQNotificationCount = d.Field<int>("RFQNotification"),
                                AuthorisedBy = d.Field<int>("AuthorisedBy"),
                                AuthorisedDate = d.Field<DateTime>("AuthorisedDate"),
                                IsThereBriefingSession = d.Field<bool>("IsThereBriefingSession"),
                                IsBriefingSessionCompulsory = d.Field<bool>("IsBriefingSessionCompulsory"),
                                BriefingSessionDateTime = d.Field<DateTime>("BriefingSessionDateTime"),
                                BriefingSessionVenueLink = d.Field<string>("BriefingSessionVenueLink"),
                                ResendInvitationCounter = d.Field<int>("ResendInvitationCounter"),
                                ResendInvitationLastDateTime = d.Field<DateTime>("ResendInvitationLastDateTime"),
                                MaximumRFQInvitationResends = d.Field<int>("MaximumRFQInvitationResends"),
                                IsOpen = d.Field<bool>("IsOpen")
                            }).ToList<RFQEntity>();

                    */


                    list = (from d in dt.AsEnumerable()
                            select new RFQEntity
                            {
                                RFQID = d.Field<int>("RFQID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                DateForClarification = d.Field<DateTime>("DateForClarification"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                InvitedSuppliersCount = d.Field<int>("InvitedSuppliersCount"),
                                StatusName = d.Field<string>("Status"),
                                ViewdInvitations = d.Field<int>("ViewdInvitations"),
                                RFQDistributor = d.Field<string>("RFQDistributor"),
                                MDRFQStatusID = d.Field<int?>("MDRFQStatusID"),
                                EnquiryEmail = d.Field<string>("EnquiryEmail"),
                                RespondToThisRFQ = d.Field<int>("RespondToThisRFQ"),
                                ValidityDate = d.Field<DateTime?>("ValidityDate"),
                                AwardDate = d.Field<DateTime?>("AwardDate"),
                                MDRFQAuthoriserStatusID = d.Field<int?>("MDRFQAuthoriserStatusID"),
                                AuthoriserStatus = d.Field<string>("AuthoriserStatus"),
                                SubmittedCount = d.Field<int>("SubmittedCount"),
                                RFQNotificationCount = d.Field<int>("RFQNotification"),

                                ResendInvitationCounter = d.Field<int>("ResendInvitationCounter"),
                                ResendInvitationLastDateTime = d.Field<DateTime>("ResendInvitationLastDateTime"),
                                MaximumRFQInvitationResends = d.Field<int>("MaximumRFQInvitationResends")

                            }).ToList<RFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetListSearchPaginated");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            // Calculate pagination properties
            int totalPages = (int)Math.Ceiling(totalItems / (double)pageSize);

            return new PaginatedResult<RFQEntity>
            {
                Items = list,
                PageNumber = pageNumber,
                PageSize = pageSize,
                TotalItems = totalItems,
                TotalPages = totalPages,
                HasPreviousPage = pageNumber > 1,
                HasNextPage = pageNumber < totalPages
            };
        }

        #endregion


        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQ
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)

                });
                
                if (dt.Rows.Count > 0)
                {
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    OOSPublisherID = dt.GetDataCellValue(0, "OOSPublisherID").ToInt32();
                    OOsRFQCode = dt.GetDataCellValue(0, "OOsRFQCode");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    Title = dt.GetDataCellValue(0, "Title");
                    RFQDistributorUserID = dt.GetDataCellValue(0, "RFQDistributorUserID").ToInt32();
                    GeneralInformation = dt.GetDataCellValue(0, "GeneralInformation");
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    DateForClarification = dt.GetDataCellValue(0, "DateForClarification").ToDateTime();
                    ClosingDate = dt.GetDataCellValue(0, "ClosingDate").ToDateTime();
                    ValidityDate = dt.GetDataCellValue(0, "ValidityDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    InvitedSuppliersCount = dt.GetDataCellValue(0, "InvitedSuppliersCount").ToInt32();
                    MDRFQStatusID = (dt.Rows[0]["MDRFQStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MDRFQStatusID"));
                   // MDRFQQuotationStatusID = (dt.Rows[0]["MDRFQItemDetailQuotationStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID"));
                    //                   EnquiryEmail = dt.GetDataCellValue(0, "EnquiryEmail");
                    EnquiryEmail = String.Empty;
                    ResendInvitationCounter = (dt.Rows[0]["ResendInvitationCounter"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "ResendInvitationCounter")); // This column was missing..
                    ResendInvitationLastDateTime = (dt.Rows[0]["ResendInvitationLastDateTime"] == DBNull.Value) ? Convert.ToDateTime("1900-01-01") : DateTime.Parse(dt.GetDataCellValue(0, "ResendInvitationLastDateTime")); // This column was missing..
                    MaximumScore = (dt.Rows[0]["MaximumScore"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MaximumScore"));

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        private Guid SafeToGuid(object value)
        {
            return value != DBNull.Value ? (Guid)value : Guid.Empty;
        }

        private bool SafeToBoolean(object value)
        {
            return value != DBNull.Value && Convert.ToBoolean(value);
        }

        private DateTime SafeToDateTime(object value, DateTime defaultValue = default(DateTime))
        {
            return value != DBNull.Value ? Convert.ToDateTime(value) : defaultValue;
        }

        private int SafeToInt32(object value)
        {
            return value != DBNull.Value ? Convert.ToInt32(value) : 0;
        }

        private string SafeToString(object value)
        {
            return value != DBNull.Value ? value.ToString() : string.Empty;
        }

        public static decimal SafeToDecimal(object input)
        {
            if (input == null || input == DBNull.Value)
                return 0m;

            decimal result;
            return decimal.TryParse(input.ToString(), out result) ? result : 0m;
        }

        /// <summary>
        /// Selects the details for the specifiedRFQ
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            var criteriaDictionary = new Dictionary<int, CriteriaViewModel>();
            Goals = new List<GoalViewModel>();
            EvaluationCriteria = new List<CriteriaViewModel>();

            try
            {
                // Fetch the main RFQ details using the existing stored procedure
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>()
        {
            SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
        });

                if (dt.Rows.Count > 0)
                {
                    // Extract primary details from the first row
                    var firstRow = dt.Rows[0];
                    RFQID = SafeToInt32(firstRow["RFQID"]);
                    OOSPublisherID = SafeToInt32(firstRow["OOSPublisherID"]);
                    OOsRFQCode = SafeToString(firstRow["OOsRFQCode"]);
                    CSDRFQCode = SafeToGuid(firstRow["CSDRFQCode"]);
                    Title = SafeToString(firstRow["Title"]);
                    RFQDistributorUserID = SafeToInt32(firstRow["RFQDistributorUserID"]);
                    GeneralInformation = SafeToString(firstRow["GeneralInformation"]);
                    StartDate = SafeToDateTime(firstRow["StartDate"]);
                    DateForClarification = SafeToDateTime(firstRow["DateForClarification"]);
                    ClosingDate = SafeToDateTime(firstRow["ClosingDate"]);
                    ValidityDate = SafeToDateTime(firstRow["ValidityDate"]);
                    CreatedUserID = SafeToInt32(firstRow["CreatedUserID"]);
                    CreatedDate = SafeToDateTime(firstRow["CreatedDate"]);
                    EditUserID = SafeToInt32(firstRow["EditUserID"]);
                    EditDate = SafeToDateTime(firstRow["EditDate"]);
                    Deleted = SafeToBoolean(firstRow["Deleted"]);
                    EnquiryEmail = SafeToString(firstRow["EnquiryEmail"]);
                    InvitedSuppliersCount = SafeToInt32(firstRow["InvitedSuppliersCount"]);

                    // Distributor and EditUser Details
                    DistributorName = SafeToString(firstRow["DistributorName"]);
                    DistributorSurname = SafeToString(firstRow["DistributorSurname"]);
                    DistributorCellphoneNumber = SafeToString(firstRow["DistributorCellphoneNumber"]);
                    DistributorEmail = SafeToString(firstRow["DistributorEmail"]);
                    OOSPublisher = SafeToString(firstRow["OOSPublisher"]);
                    EditUser = SafeToString(firstRow["EditUser"]);
                    EditUserDistributorEmail = SafeToString(firstRow["EditUserDistributorEmail"]);
                    StatusName = SafeToString(firstRow["Status"]);
                    MDRFQAuthoriserStatusName = SafeToString(firstRow["MDRFQAuthoriserStatusName"]);
                    CancellationReason = SafeToString(firstRow["CancellationReason"]);

                    MDRFQCancellationReasonID = SafeToInt32(firstRow["MDRFQCancellationReasonID"]);
                    MDRFQAuthoriserStatusID = SafeToInt32(firstRow["MDRFQAuthoriserStatusID"]);
                    MDRFQStatusID = SafeToInt32(firstRow["MDRFQStatusID"]);
                    PreferentialPointsID = SafeToInt32(firstRow["PreferentialPointsID"]);


                    AuthorisedBy = SafeToInt32(firstRow["AuthorisedBy"]);
                    AuthorisedDate = SafeToDateTime(firstRow["AuthorisedDate"]);

                    IsThereBriefingSession = SafeToBoolean(firstRow["IsThereBriefingSession"]);
                    IsBriefingSessionCompulsory = SafeToBoolean(firstRow["IsBriefingSessionCompulsory"]);
                    BriefingSessionDateTime = SafeToDateTime(firstRow["BriefingSessionDateTime"]);
                    BriefingSessionVenueLink = SafeToString(firstRow["BriefingSessionVenueLink"]);

                    ResendInvitationCounter = SafeToInt32(firstRow["ResendInvitationCounter"]);
                    ResendInvitationLastDateTime = SafeToDateTime(firstRow["ResendInvitationLastDateTime"], DateTime.Parse("1900-01-01"));
                    MaximumRFQInvitationResends = SafeToInt32(firstRow["MaximumRFQInvitationResends"]);

                    // Point-based fields
                    ProcurementGoal = SafeToString(firstRow["ProcurementGoal"]);

                    RFQPointID = SafeToInt32(firstRow["RFQPointID"]);
                    People = SafeToInt32(firstRow["People"]);
                    BlackPeople = SafeToInt32(firstRow["BlackPeople"]);
                    Youth = SafeToInt32(firstRow["Youth"]);
                    BlackYouth = SafeToInt32(firstRow["BlackYouth"]);
                    Women = SafeToInt32(firstRow["Women"]);
                    BlackWomen = SafeToInt32(firstRow["BlackWomen"]);
                    Disabled = SafeToInt32(firstRow["Disabled"]);
                    BlackDisabled = SafeToInt32(firstRow["BlackDisabled"]);
                    MilitaryVeterans = SafeToInt32(firstRow["MilitaryVeterans"]);
                    BlackMilitaryVeterans = SafeToInt32(firstRow["BlackMilitaryVeterans"]);
                    Cooperatives = SafeToInt32(firstRow["Cooperatives"]);
                    BlackCooperatives = SafeToInt32(firstRow["BlackCooperatives"]);
                    RuralAreasOrTownships = SafeToInt32(firstRow["RuralAreasOrTownships"]);
                    BlackRuralAreasOrTownships = SafeToInt32(firstRow["BlackRuralAreasOrTownships"]);
                    Other = SafeToInt32(firstRow["Other"]);
                    BlackOther = SafeToInt32(firstRow["BlackOther"]);
                    EME = SafeToInt32(firstRow["EME"]);
                    QSE = SafeToInt32(firstRow["QSE"]);
                    GE = SafeToInt32(firstRow["GE"]);
                    TotalPoints = SafeToInt32(firstRow["TotalPoints"]);
                    FunctionalityEvaluationRequired = SafeToBoolean(firstRow["FunctionalityEvaluationRequired"]);
                    MinimumThresholdScore = SafeToInt32(firstRow["MinimumThresholdScore"]);
                    MaximumScore = SafeToInt32(firstRow["MaximumScore"]);
                    QuotationsReceivedCount = SafeToInt32(firstRow["QuotationsReceivedCount"]);
                    QuotationsReceivedPercentage = Convert.ToDecimal(firstRow["QuotationsReceivedPercentage"]);
         

                    IsOpen = SafeToBoolean(firstRow["IsOpen"]);


                }

                // Load Goals, Criteria, and Attachments using their own stored procedures
                LoadGoalsByCSDRFQCode();
                LoadCriteriaByCSDRFQCode();
                LoadCriteriaEntriesByCSDRFQCode();
                LoadAttachmentsByCSDRFQCode();
                //LoadAttachmentsByCSDRFQCode(); Moving to the right route of Production
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedRFQ
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByOOsRFQCode()
        {
            try
            {
                // Fetch the main RFQ details using the stored procedure
                DataTable dt = sqlManager.ExcecuteDataTable("GetDetailsByOOsRFQCode", CommandType.StoredProcedure, new List<SqlParameter>()
        {
            SQL.SQLParameter("OOsRFQCode", SqlDbType.VarChar, OOsRFQCode)
        });

                if (dt.Rows.Count > 0)
                {
                    // Extract primary details from the first row
                    var firstRow = dt.Rows[0];
                    RFQID = SafeToInt32(firstRow["RFQID"]);
                    OOSPublisherID = SafeToInt32(firstRow["OOSPublisherID"]);
                    OOsRFQCode = SafeToString(firstRow["OOsRFQCode"]);
                    CSDRFQCode = SafeToGuid(firstRow["CSDRFQCode"]);
                    Title = SafeToString(firstRow["Title"]);
                    RFQDistributorUserID = SafeToInt32(firstRow["RFQDistributorUserID"]);
                    GeneralInformation = SafeToString(firstRow["GeneralInformation"]);
                    StartDate = SafeToDateTime(firstRow["StartDate"]);
                    ClosingDate = SafeToDateTime(firstRow["ClosingDate"]);
                    ValidityDate = SafeToDateTime(firstRow["ValidityDate"]);
                    CreatedUserID = SafeToInt32(firstRow["CreatedUserID"]);
                    CreatedDate = SafeToDateTime(firstRow["CreatedDate"]);
                    EditUserID = SafeToInt32(firstRow["EditUserID"]);
                    EditDate = SafeToDateTime(firstRow["EditDate"]);
                    Deleted = SafeToBoolean(firstRow["Deleted"]);
                    EnquiryEmail = SafeToString(firstRow["EnquiryEmail"]);
                    InvitedSuppliersCount = SafeToInt32(firstRow["InvitedSuppliersCount"]);
                    // Distributor and EditUser Details
                    DistributorName = SafeToString(firstRow["DistributorName"]);
                    DistributorSurname = SafeToString(firstRow["DistributorSurname"]);
                    DistributorCellphoneNumber = SafeToString(firstRow["DistributorCellphoneNumber"]);
                    DistributorEmail = SafeToString(firstRow["DistributorEmail"]);
                    OOSPublisher = SafeToString(firstRow["OOSPublisher"]);
                    EditUser = SafeToString(firstRow["EditUser"]);
                    EditUserDistributorEmail = SafeToString(firstRow["EditUserDistributorEmail"]);
                    StatusName = SafeToString(firstRow["Status"]);
                    MDRFQAuthoriserStatusName = SafeToString(firstRow["MDRFQAuthoriserStatusName"]);
                    CancellationReason = SafeToString(firstRow["CancellationReason"]);

                    MDRFQCancellationReasonID = SafeToInt32(firstRow["MDRFQCancellationReasonID"]);
                    MDRFQAuthoriserStatusID = SafeToInt32(firstRow["MDRFQAuthoriserStatusID"]);
                    MDRFQStatusID = SafeToInt32(firstRow["MDRFQStatusID"]);
                    PreferentialPointsID = SafeToInt32(firstRow["PreferentialPointsID"]);

                    IsThereBriefingSession = SafeToBoolean(firstRow["IsThereBriefingSession"]);
                    IsBriefingSessionCompulsory = SafeToBoolean(firstRow["IsBriefingSessionCompulsory"]);
                    BriefingSessionDateTime = SafeToDateTime(firstRow["BriefingSessionDateTime"]);
                    BriefingSessionVenueLink = SafeToString(firstRow["BriefingSessionVenueLink"]);

                    ResendInvitationCounter = SafeToInt32(firstRow["ResendInvitationCounter"]);
                    ResendInvitationLastDateTime = SafeToDateTime(firstRow["ResendInvitationLastDateTime"], DateTime.Parse("1900-01-01"));
                    MaximumRFQInvitationResends = SafeToInt32(firstRow["MaximumRFQInvitationResends"]);

                    // Point-based fields
                    ProcurementGoal = SafeToString(firstRow["ProcurementGoal"]);

                    RFQPointID = SafeToInt32(firstRow["RFQPointID"]);
                    People = SafeToInt32(firstRow["People"]);
                    BlackPeople = SafeToInt32(firstRow["BlackPeople"]);
                    Youth = SafeToInt32(firstRow["Youth"]);
                    BlackYouth = SafeToInt32(firstRow["BlackYouth"]);
                    Women = SafeToInt32(firstRow["Women"]);
                    BlackWomen = SafeToInt32(firstRow["BlackWomen"]);
                    Disabled = SafeToInt32(firstRow["Disabled"]);
                    BlackDisabled = SafeToInt32(firstRow["BlackDisabled"]);
                    MilitaryVeterans = SafeToInt32(firstRow["MilitaryVeterans"]);
                    BlackMilitaryVeterans = SafeToInt32(firstRow["BlackMilitaryVeterans"]);
                    Cooperatives = SafeToInt32(firstRow["Cooperatives"]);
                    BlackCooperatives = SafeToInt32(firstRow["BlackCooperatives"]);
                    RuralAreasOrTownships = SafeToInt32(firstRow["RuralAreasOrTownships"]);
                    BlackRuralAreasOrTownships = SafeToInt32(firstRow["BlackRuralAreasOrTownships"]);
                    Other = SafeToInt32(firstRow["Other"]);
                    BlackOther = SafeToInt32(firstRow["BlackOther"]);
                    EME = SafeToInt32(firstRow["EME"]);
                    QSE = SafeToInt32(firstRow["QSE"]);
                    TotalPoints = SafeToInt32(firstRow["TotalPoints"]);
                    FunctionalityEvaluationRequired = SafeToBoolean(firstRow["FunctionalityEvaluationRequired"]);
                    MinimumThresholdScore = SafeToInt32(firstRow["MinimumThresholdScore"]);
                    MaximumScore = SafeToInt32(firstRow["MaximumScore"]);
                    DateForClarification = SafeToDateTime(firstRow["DateForClarification"]);
                }
                else
                {
                    Console.WriteLine("No rows returned from stored procedure.");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetDetailsByOOsRFQCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Get RFQ Procument Goals by CSDRFQCODE Guid
        /// </summary>
        public void LoadGoalsByCSDRFQCode()
        {
            // Initialize the Goals list
            Goals = new List<GoalViewModel>();

            // Execute the stored procedure and fetch results
            DataTable dt = sqlManager.ExcecuteDataTable("GetGoalsByOOsRFQCode", CommandType.StoredProcedure,
                new List<SqlParameter>
                {

            SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

            // Iterate through DataTable rows to populate Goals list
            foreach (DataRow row in dt.Rows)
            {
                int goalId = SafeToInt32(row["GoalID"]);
                if (goalId != 0 && !Goals.Any(g => g.GoalId == goalId))
                {
                    Goals.Add(new GoalViewModel
                    {
                        GoalId = goalId,
                        Description = SafeToString(row["GoalDescription"]),
                        Points = SafeToInt32(row["GoalPoints"])

                    });
                }
            }
        }

        public void LoadCriteriaByCSDRFQCode()
        {
            // Execute the stored procedure to fetch RFQCriteria
            DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCriteriaByCSDRFQCode", CommandType.StoredProcedure,
                new List<SqlParameter>
                {
            SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

            foreach (DataRow row in dt.Rows)
            {
                var criteria = new CriteriaViewModel
                {
                    CriteriaID = SafeToInt32(row["CriteriaID"]),
                    CriteriaDescription = SafeToString(row["CriteriaDescription"]),
                    Weight = SafeToInt32(row["Weight"]),
                    CriteriaEntries = new List<CriteriaEntry>(),
                    Attachments = new List<AttachmentViewModel>()
                };

                EvaluationCriteria.Add(criteria);
            }
        }

        public void LoadCriteriaEntriesByCSDRFQCode()
        {
            DataTable dt = sqlManager.ExcecuteDataTable("GetCriteriaEntriesByCSDRFQCode", CommandType.StoredProcedure,
                new List<SqlParameter>
                {
           SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

            foreach (DataRow row in dt.Rows)
            {
                var criteriaId = SafeToInt32(row["CriteriaID"]);
                var criteria = EvaluationCriteria.FirstOrDefault(c => c.CriteriaID == criteriaId);
                if (criteria != null)
                {
                    criteria.CriteriaEntries.Add(new CriteriaEntry
                    {
                        CriteriaEntryID = SafeToInt32(row["CriteriaEntryID"]),
                        CriteriaID = criteriaId,
                        Description = SafeToString(row["Description"]),
                        Value = SafeToInt32(row["Value"])
                    });
                }
            }
        }


        public void LoadAttachmentsByCSDRFQCode()
        {
            DataTable dt = sqlManager.ExcecuteDataTable("GetAttachmentsByCSDRFQCode", CommandType.StoredProcedure,
                new List<SqlParameter>
                {
            SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

            foreach (DataRow row in dt.Rows)
            {
                var criteriaId = SafeToInt32(row["CriteriaID"]);
                var criteria = EvaluationCriteria.FirstOrDefault(c => c.CriteriaID == criteriaId);
                if (criteria != null)
                {
                    criteria.Attachments.Add(new AttachmentViewModel
                    {
                        AttachmentID = SafeToInt32(row["AttachmentID"]),
                        CriteriaID = criteriaId,
                        Heading = SafeToString(row["AttachmentHeading"]),
                        Content = SafeToString(row["AttachmentContent"])
                    });
                }
            }
        }

        /**
         * NB : This function will have to be fixed when we Supplier Quotation FCE
         */
        public void LoadSupplierAttachmentsByCSDRFQCode()
        {
            DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierAttachmentsByCSDRFQCode", CommandType.StoredProcedure,
                new List<SqlParameter>
                {
            SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

            foreach (DataRow row in dt.Rows)
            {
                var criteriaId = SafeToInt32(row["CriteriaID"]);
                var criteria = EvaluationCriteria.FirstOrDefault(c => c.CriteriaID == criteriaId);
                if (criteria != null)
                {
                    criteria.Attachments.Add(new AttachmentViewModel
                    {
                        AttachmentID = SafeToInt32(row["AttachmentID"]),
                        CriteriaID = criteriaId,
                        Heading = SafeToString(row["AttachmentHeading"]),
                        Content = SafeToString(row["AttachmentContent"])
                    });
                }
            }
        }

        // GetDetailsByCode: GetEvaluationDetailsByCode

        public void GetEvaluationDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() { // GetRFQDetailsByCode : GetRFQEvaluationDetailsByCode
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)

                });

                if (dt.Rows.Count > 0)
                {


                    RFQAwardingFileID = dt.GetDataCellValue(0, "RFQAwardingFileID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    FileSize = dt.GetDataCellValue(0, "FileSize");
                    FileURL = dt.GetDataCellValue(0, "FileURL");
                    //UploadedBy = dt.GetDataCellValue(0, "UploadedBy");
                    fileCount = dt.GetDataCellValue(0, "fileCount").ToInt32();
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetEvaluationDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }




        //ende...

        public SupplierComplianceStatusResponseData GetRFQLinkSupplierComplianceStatus(SupplierComplianceStatusRequest request)
        {
            var data = new SupplierComplianceStatusResponseData();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierComplianceStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar,request.SupplierNumber),
                    SQL.SQLParameter("RFQCODE", SqlDbType.UniqueIdentifier,request.RFQCODE),
                });

                if (dt.Rows.Count > 0)
                {
                    data.IsGovEmp = dt.Rows[0]["IsGovEmp"] != DBNull.Value ? dt.GetDataCellValue(0, "IsGovEmp").ToBoolean() : false;
                    data.TaxStatus = dt.Rows[0]["TaxStatus"] != DBNull.Value ? dt.GetDataCellValue(0, "TaxStatus").ToBoolean() : false;
                    data.IsSupplierRestricted = dt.Rows[0]["IsSupplierRestricted"] != DBNull.Value ? dt.GetDataCellValue(0, "IsSupplierRestricted").ToBoolean() : false;
                    data.IsAnyDirectorRestricted = dt.Rows[0]["IsAnyDirectorRestricted"] != DBNull.Value ? dt.GetDataCellValue(0, "IsAnyDirectorRestricted").ToBoolean() : false;
                    data.IsAnyDirectorForeign =  dt.Rows[0]["IsAnyDirectorForeign"] != DBNull.Value ? dt.GetDataCellValue(0, "IsAnyDirectorForeign").ToBoolean() : false;
                    data.LegalName = dt.Rows[0]["LegalName"] != DBNull.Value ? dt.GetDataCellValue(0, "LegalName").ToString() : "";
                    data.TaxValidationResponseMsg = dt.Rows[0]["TaxValidationResponseMsg"] != DBNull.Value ? dt.GetDataCellValue(0, "TaxValidationResponseMsg").ToString() : "";
                    data.TaxLastValidationDate = (dt.Rows[0]["TaxLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["TaxLastValidationDate"];
                    data.GovEmpLastValidationDate = (dt.Rows[0]["GovEmpLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["GovEmpLastValidationDate"];
                    data.SupplierLastValidationDate = (dt.Rows[0]["SupplierLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["SupplierLastValidationDate"];
                    data.PossibleCollusion = dt.GetDataCellValue(0, "PossibleCollusion").ToInt32();
                    data.BBBEELastValidationDate = (dt.Rows[0]["BBBEELastValidationDate"] == DBNull.Value) ? DateTime.Now : (DateTime?)dt.Rows[0]["BBBEELastValidationDate"];
                    data.MasterBBBEEDetailsID = (dt.Rows[0]["MasterBBBEEDetailsID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MasterBBBEEDetailsID"));
                    data.BBBEEStatusID = (dt.Rows[0]["BBBEEStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusID"));
                    data.BBBEEStatusLevelOfContributorID = (dt.Rows[0]["BBBEEStatusLevelOfContributorID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorID"));
                    data.Title = dt.Rows[0]["Title"] != DBNull.Value ? dt.GetDataCellValue(0, "Title").ToString() : "";
                    data.OOsRFQCode = dt.Rows[0]["OOsRFQCode"] != DBNull.Value ? dt.GetDataCellValue(0, "OOsRFQCode").ToString() : "";
                    data.CertificateTypeID = (dt.Rows[0]["CertificateTypeID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "CertificateTypeID"));
                    data.IndirectPossibleCollusionChecked = dt.Rows[0]["IndirectPossibleCollusionChecked"] != DBNull.Value ? dt.GetDataCellValue(0, "IndirectPossibleCollusionChecked").ToBoolean() : false;
                    data.ThereIsIndirectPossibleCollusion = dt.Rows[0]["ThereIsIndirectPossibleCollusion"] != DBNull.Value ? dt.GetDataCellValue(0, "ThereIsIndirectPossibleCollusion").ToBoolean() : false;
                    data.IndirectPossibleCollusionLastCheckedDate = (dt.Rows[0]["IndirectPossibleCollusionLastCheckedDate"] == DBNull.Value) ? DateTime.Now : (DateTime?)dt.Rows[0]["IndirectPossibleCollusionLastCheckedDate"];
                    //Re-Verify 
                    data.BankLastValidationDate = (dt.Rows[0]["BankLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["BankLastValidationDate"];
                    data.OwnershipLastValidationDate = (dt.Rows[0]["OwnershipLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["OwnershipLastValidationDate"];
                    data.AddressLastValidationDate = (dt.Rows[0]["AddressLastValidationDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["AddressLastValidationDate"];
                    // QuotationsReceivedPercentage = Convert.ToDecimal(firstRow["QuotationsReceivedPercentage"]);
                    data.BankVerificationStatus = dt.GetDataCellValue(0, "BankVerificationStatus").ToInt32();
                    data.OwnershipPercentage = Convert.ToDecimal(dt.GetDataCellValue(0, "OwnershipPercentage"));
                    data.OwnershipNonNaturalPercentage = Convert.ToDecimal(dt.GetDataCellValue(0, "OwnershipNonNaturalPercentage"));  
                    data.POAVerificationStatus = (dt.Rows[0]["POAVerificationStatus"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "POAVerificationStatus"));
              

                    data.SupplierRegistrationSecurityNumber = dt.Rows[0]["SupplierRegistrationSecurityNumber"] != DBNull.Value ? dt.GetDataCellValue(0, "SupplierRegistrationSecurityNumber").ToString() : ""; ;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQLinkSupplierComplianceStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return data;
        }

        /// <summary>
        /// Selects a list of all RFQ for the search criteria
        /// </summary>
        /// <returns></returns>
        public bool CheckRFQNumberExist(string searchValue, int RFQID, string rfqNumber)
        {
            bool numberExist = false;
            List<RFQEntity> list = new List<RFQEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQEntity
                            {
                                RFQID = d.Field<int>("RFQID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                DateForClarification = d.Field<DateTime>("DateForClarification"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                InvitedSuppliersCount = d.Field<int>("InvitedSuppliersCount"),
                            }).ToList<RFQEntity>();


                    if (RFQID > 0)
                    {
                        var RFQNumber = (from x in list where x.OOsRFQCode == rfqNumber && x.RFQID != RFQID select x).FirstOrDefault();

                        if (RFQNumber != null)
                        {
                            numberExist = true;
                        }
                    }
                    else
                    {
                        var RFQNumber = (from x in list where x.OOsRFQCode == rfqNumber select x).FirstOrDefault();

                        if (RFQNumber != null)
                        {
                            numberExist = true;
                        }
                    }



                    return numberExist;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.SelectRFQListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return numberExist;
        }

        public void AwarRFQAndSupplier(RFQAwardingRequest rFQAwardingRequest)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AwardRFQAndSuppliers", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    GenerateTypedParameter(rFQAwardingRequest.RFQAwardingResponseDatas),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, rFQAwardingRequest.CSDRFQCode),
                    SQL.SQLParameter("RFQAwarded", SqlDbType.Bit, rFQAwardingRequest.RFQAwarded),
                    SQL.SQLParameter("MDRFQCancellationReasonID", SqlDbType.Int, rFQAwardingRequest.@MDRFQCancellationReasonID),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, rFQAwardingRequest.EditUserID),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, rFQAwardingRequest.Comment)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AwardRFQAndSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void AuthoriseRFQAward(RFQAwardingRequest rFQAwardingRequest)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AuthoriseRFQAward", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, rFQAwardingRequest.CSDRFQCode),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, rFQAwardingRequest.EditUserID),
                    SQL.SQLParameter("Approve", SqlDbType.Bit, rFQAwardingRequest.Approve == null ? false : rFQAwardingRequest.Approve),
                    SQL.SQLParameter("Revise", SqlDbType.Bit, rFQAwardingRequest.Revise == null ? false : rFQAwardingRequest.Revise),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, rFQAwardingRequest.Comment)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AwardRFQAndSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<BidOfficeContactResponseData> GetBidOfficeContactBySupplierNumber(string SupplierNumber)
        {
            List<BidOfficeContactResponseData> list = new List<BidOfficeContactResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierBidOfficeContact", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BidOfficeContactResponseData
                            {
                                EmailAddress = d.Field<string>("EmailAddress"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                UserID = d.Field<int>("UserID")
                            }).ToList<BidOfficeContactResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQAwardingSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<BidOfficeRFQAuthoriserReminderResponseData> GetRFQAuthoriserBidOfficeContact(int RFQID)
        {
            List<BidOfficeRFQAuthoriserReminderResponseData> list = new List<BidOfficeRFQAuthoriserReminderResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAuthoriserBidOfficeContact", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BidOfficeRFQAuthoriserReminderResponseData
                            {
                                EmailAddress = d.Field<string>("EmailAddress"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                OoSName = d.Field<string>("OosName")
                            }).ToList<BidOfficeRFQAuthoriserReminderResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQAuthoriserBidOfficeContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<BidOfficeContactResponseData> GetBidOfficeContactWithEscalationRole(int OOSPublisherID)
        {
            List<BidOfficeContactResponseData> list = new List<BidOfficeContactResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierBidOfficeContactWithEscalationRole", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("OOSPublisherID", SqlDbType.Int, OOSPublisherID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BidOfficeContactResponseData
                            {
                                EmailAddress = d.Field<string>("EmailAddress"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                UserID = d.Field<int>("UserID")
                            }).ToList<BidOfficeContactResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetSupplierBidOfficeContactWithEscalationRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQAwardingResponseData> GetRFQAwardingSuppliers(RFQAwardRequest rFQAwardRequest)
        {
            List<RFQAwardingResponseData> list = new List<RFQAwardingResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAwardingSuppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, rFQAwardRequest.CSDRFQCode),
                    SQL.SQLParameter("SearchString", SqlDbType.VarChar, rFQAwardRequest.SearchString)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQAwardingResponseData
                            {
                                SupplierDescription = d.Field<string>("Description"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                ResponseReceived = d.Field<bool>("ResponseReceived"),
                                AwardedTo = d.Field<bool>("AwardedTo"),
                                RFQValidityDate = d.Field<DateTime?>("ValidityDate"),
                                ClosingDate = d.Field<DateTime?>("ClosingDate"),
                                AwardDate = d.Field<DateTime?>("AwardDate"),
                                RFQAwarded = d.Field<bool?>("RFQAwarded"),
                                MDRFQCancellationReasonID = d.Field<int?>("MDRFQCancellationReasonID"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                CellPhoneNumber = d.Field<string>("CellphoneNumber"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                DateEmailSentOnNotAwarded = d.Field<DateTime?>("DateEmailSentOnNotAwarded"),
                                DateEmailSentOnAwarded = d.Field<DateTime?>("DateEmailSentOnAwarded"),
                                OOSName = d.Field<string>("OOSName"),
                                Title = d.Field<string>("Title"),
                                Email = d.Field<string>("Email"),
                                TradingName = d.Field<string>("TradingName"),
                                PriceQuoted = d.Field<decimal?>("PriceQuoted"),
                                TaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                IsGovEmp = (d["IsGovEmp"]) != DBNull.Value ? d.Field<bool>("IsGovEmp") : false,
                                IsSupplierRestricted = (d["IsSupplierRestricted"]) != DBNull.Value ? d.Field<bool>("IsSupplierRestricted") : false,
                                IsAnyDirectorRestricted = (d["IsAnyDirectorRestricted"]) != DBNull.Value ? d.Field<bool>("IsAnyDirectorRestricted") : false,
                                TaxValidationResponseMsg = d.Field<string>("TaxValidationResponseMsg"),
                                SupplierRegistrationSecurityNumber = d.Field<string>("SupplierRegistrationSecurityNumber"),
                                MDRFQQuotationStatusID = (d["MDRFQItemDetailQuotationStatusID"]) == DBNull.Value ? 0 : d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                PossibleCollusionCount = d.Field<int>("PossibleCollusion"),
                                IndirectPossibleDirectorCollusionCount = d.Field<int>("IndirectPossibleDirectorCollusion"),
                                MasterBBBEEDetailsID = (d["MasterBBBEEDetailsID"]) != DBNull.Value ? d.Field<int>("MasterBBBEEDetailsID") : 0,
                                BBBEEStatusID = (d["BBBEEStatusID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusID") : 0,
                                BBBEEStatusLevelOfContributorID = (d["BBBEEStatusLevelOfContributorID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusLevelOfContributorID") : 0,

                                InvitedSuppliersCount = d.Field<int>("InvitedSuppliersCount"),
                                QuotationsReceivedCount = d.Field<int>("QuotationsReceivedCount"),
                                QuotationsReceivedPercentage = d.Field<decimal>("QuotationsReceivedPercentage")

                            }).ToList<RFQAwardingResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQAwardingSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all RFQ for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQEntity> GetListSearch(string searchValue, string selectedValue, bool isMyRFQ, int? closedRFQ, string authoriserStatus, int userId)
        {
            List<RFQEntity> list = new List<RFQEntity>();

            int? statusID = null;
            int? LoggedInUserID = null;

            if (isMyRFQ == true) LoggedInUserID = RFQDistributorUserID;

            if (searchValue == null) searchValue = "";

            if (selectedValue == "default")
            {
                statusID = null;
            }
            else
            if (selectedValue != "0" && selectedValue != null)
            {
                statusID = Int32.Parse(selectedValue);
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID == null ? DBNull.Value : (object)LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("ClosedRFQ", SqlDbType.Int, closedRFQ == null ? DBNull.Value : (object)closedRFQ),
                    SQL.SQLParameter("AuthoriserStatus", SqlDbType.VarChar, authoriserStatus),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQEntity
                            {
                                RFQID = d.Field<int>("RFQID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                DateForClarification = d.Field<DateTime>("DateForClarification"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                InvitedSuppliersCount = d.Field<int>("InvitedSuppliersCount"),
                                StatusName = d.Field<string>("Status"),
                                ViewdInvitations = d.Field<int>("ViewdInvitations"),
                                RFQDistributor = d.Field<string>("RFQDistributor"),
                                MDRFQStatusID = d.Field<int?>("MDRFQStatusID"),
                                EnquiryEmail = d.Field<string>("EnquiryEmail"),
                                RespondToThisRFQ = d.Field<int>("RespondToThisRFQ"),
                                ValidityDate = d.Field<DateTime?>("ValidityDate"),
                                AwardDate = d.Field<DateTime?>("AwardDate"),
                                MDRFQAuthoriserStatusID = d.Field<int?>("MDRFQAuthoriserStatusID"),
                                AuthoriserStatus = d.Field<string>("AuthoriserStatus"),
                                SubmittedCount = d.Field<int>("SubmittedCount"),
                                RFQNotificationCount = d.Field<int>("RFQNotification"),

                                ResendInvitationCounter = d.Field<int>("ResendInvitationCounter"),
                                ResendInvitationLastDateTime = d.Field<DateTime>("ResendInvitationLastDateTime"),
                                MaximumRFQInvitationResends = d.Field<int>("MaximumRFQInvitationResends")

                            }).ToList<RFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.SelectRFQListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Delete Evaluation Criteria
        public void DeleteRFQEvaluationCriteria(DeleteRFQEvaluationCriteriaRequest req)
        {

            // Step 1: Load data from the database
            LoadCriteriaByCSDRFQCode();
            LoadCriteriaEntriesByCSDRFQCode();
            LoadAttachmentsByCSDRFQCode();


            // Step 2: Prepare a list to collect CriteriaIDs to be deleted
            var criteriaIdsToDelete = new List<int>();
            String idsToDeleteString = String.Empty;
            if (!req.EvaluationCriteriaRequired)
            {
                idsToDeleteString = RFQID.ToString();
                var parameters = new List<SqlParameter>
                {
                    new SqlParameter("@RFQID", SqlDbType.Int) { Value = RFQID }
                };
                if (RFQID != 0)
                {
                    ExecuteMultipleTablesWithNonQuery("DeleteCriteriaByRFQID", CommandType.StoredProcedure, parameters);
                }

            }
            else
            {
                idsToDeleteString = string.Join(",", req.EvaluationCriteria.Where(c => c.Deleted && c.CriteriaID != 0).Select(c => c.CriteriaID));
                var parameters = new List<SqlParameter>
                {
                    new SqlParameter("@CriteriaIds", SqlDbType.VarChar) { Value = idsToDeleteString }
                };
                if (!string.IsNullOrEmpty(idsToDeleteString))
                {
                    ExecuteMultipleTablesWithNonQuery("DeleteCriteriaByCriteriaID", CommandType.StoredProcedure, parameters);
                }

            }

            LoadCriteriaByCSDRFQCode();
            LoadCriteriaEntriesByCSDRFQCode();
            LoadAttachmentsByCSDRFQCode();

        }
        #endregion

        #region Delete RFQ Procument Goals
        public void DeleteRFQProcumentGoals(List<CentralSupplierDatabase.Models.Request.GoalViewModel> ProcumentGoals)
        {
            string GoalIdList = String.Empty;

            // 1. Get Goals from DB
            LoadGoalsByCSDRFQCode();

            // If ProcumentGoals contains items
            if (ProcumentGoals != null && ProcumentGoals.Count > 0)
            {
                // 2. Filter ProcumentGoals where Deleted is true
                var deletedGoalIds = ProcumentGoals
                                     .Where(goal => goal.Deleted == true)
                                     .Select(goal => goal.GoalId.ToString())
                                     .ToList();

                if (deletedGoalIds.Any())
                {
                    // 3. Join the goal IDs and prepare for stored procedure call
                    GoalIdList = string.Join(",", deletedGoalIds);

                    // 4. Execute the stored procedure to delete goals with GoalIds
                    //NB: @RFQIDList parameter is wrong and missleading - supposed to be @GoalIDList since it is GoalIds being passed
                    DataTable dt = sqlManager.ExcecuteDataTable("DeleteRFQGoals", CommandType.StoredProcedure,
                                new List<SqlParameter>
                                {
                            SQL.SQLParameter("@RFQIDList", SqlDbType.VarChar, GoalIdList)
                                });

                }

                foreach (var item in ProcumentGoals)
                {
                    // Copy only if GoalId is 0 and Deleted is not true
                    if (item.GoalId == 0 && item.Deleted != true)
                    {
                        Goals.Add(new GoalViewModel
                        {
                            GoalId = item.GoalId,
                            Description = item.Description,
                            Points = item.Points
                        });
                    }
                }

            }

            //New data will be pushed by the Update function that will be called after this function

        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RFQ
        /// </summary>
        public void AddUpdate()
        {
            try
            {


                DateTime now = DateTime.Now;
                DateTime truncatedNow = now.AddTicks(-(now.Ticks % TimeSpan.TicksPerMillisecond)); // Truncate to milliseconds
                // Populate Goals Table
                DataTable goalsTable = CreateProcumentGoalTable();

                if (Goals != null && Goals.Any())
                {
                    foreach (var goal in Goals)
                    {
                        goalsTable.Rows.Add(
                            goal.GoalId,  // GoalID (auto-generated)
                            goal.Description,
                            goal.Points,
                            CreatedUserID,
                            truncatedNow,
                            EditedUserID,
                            truncatedNow,
                            goal.Deleted
                        );
                    }
                }

                var pars = new List<SqlParameter>();

                // Standard parameters for RFQ
                pars.Add(new SqlParameter("@RFQID", SqlDbType.Int) { Value = RFQID });
                pars.Add(new SqlParameter("@OOSPublisherID", SqlDbType.Int) { Value = OOSPublisherID });
                pars.Add(new SqlParameter("@OOsRFQCode", SqlDbType.VarChar) { Value = OOsRFQCode });
                pars.Add(new SqlParameter("@CSDRFQCode", SqlDbType.UniqueIdentifier) { Value = CSDRFQCode });
                pars.Add(new SqlParameter("@Title", SqlDbType.VarChar) { Value = Title });
                pars.Add(new SqlParameter("@RFQDistributorUserID", SqlDbType.Int) { Value = RFQDistributorUserID });

                // Add a breakpoint here to inspect initial parameters
                pars.Add(new SqlParameter("@GeneralInformation", SqlDbType.VarChar) { Value = GeneralInformation });
                pars.Add(new SqlParameter("@StartDate", SqlDbType.DateTime) { Value = StartDate != DateTime.MinValue ? (object)StartDate : DBNull.Value });
                pars.Add(new SqlParameter("@ClosingDate", SqlDbType.DateTime) { Value = ClosingDate != DateTime.MinValue ? (object)ClosingDate : DBNull.Value });
                pars.Add(new SqlParameter("@ValidityDate", SqlDbType.DateTime) { Value = ValidityDate != DateTime.MinValue ? (object)ValidityDate : DBNull.Value });
                pars.Add(new SqlParameter("@CreatedUserID", SqlDbType.Int) { Value = CreatedUserID });
                pars.Add(new SqlParameter("@CreatedDate", SqlDbType.DateTime) { Value = CreatedDate != DateTime.MinValue ? (object)CreatedDate : DBNull.Value });
                pars.Add(new SqlParameter("@EditUserID", SqlDbType.Int) { Value = EditUserID });
                pars.Add(new SqlParameter("@EditDate", SqlDbType.DateTime) { Value = EditDate != DateTime.MinValue ? (object)EditDate : DBNull.Value });
                pars.Add(new SqlParameter("@Deleted", SqlDbType.Bit) { Value = Deleted });
                pars.Add(new SqlParameter("@EnquiryEmail", SqlDbType.VarChar) { Value = EnquiryEmail });

                // Add a breakpoint here to inspect the next set of parameters

                // Output parameters
                pars.Add(new SqlParameter("@RFQIDOut", SqlDbType.Int) { Direction = ParameterDirection.Output });
                pars.Add(new SqlParameter("@CSDRFQCodeOut", SqlDbType.UniqueIdentifier) { Direction = ParameterDirection.Output });

                // Additional parameters
                pars.Add(new SqlParameter("@MDRFQStatusID", SqlDbType.Int) { Value = MDRFQStatusID ?? (object)DBNull.Value });
                pars.Add(new SqlParameter("@MDRFQCancellationReasonID", SqlDbType.Int) { Value = MDRFQCancellationReasonID ?? (object)DBNull.Value });
                pars.Add(new SqlParameter("@Comment", SqlDbType.VarChar) { Value = Comment ?? (object)DBNull.Value });
                pars.Add(new SqlParameter("@PreferentialPointsID", SqlDbType.Int) { Value = PreferentialPointsID });
                pars.Add(new SqlParameter("@IsThereBriefingSession", SqlDbType.Bit) { Value = IsThereBriefingSession });
                pars.Add(new SqlParameter("@IsBriefingSessionCompulsory", SqlDbType.Bit) { Value = IsBriefingSessionCompulsory });
                pars.Add(new SqlParameter("@BriefingSessionDateTime", SqlDbType.DateTime) { Value = BriefingSessionDateTime != DateTime.MinValue ? (object)BriefingSessionDateTime : DBNull.Value });
                pars.Add(new SqlParameter("@BriefingSessionVenueLink", SqlDbType.VarChar) { Value = BriefingSessionVenueLink });
                pars.Add(new SqlParameter("@RFQPointID", SqlDbType.Int) { Value = RFQPointID });

                // Add a breakpoint here to inspect briefing session parameters

                // Demographic and participation data
                pars.Add(new SqlParameter("@People", SqlDbType.Int) { Value = People });
                pars.Add(new SqlParameter("@BlackPeople", SqlDbType.Int) { Value = BlackPeople });
                pars.Add(new SqlParameter("@Youth", SqlDbType.Int) { Value = Youth });
                pars.Add(new SqlParameter("@BlackYouth", SqlDbType.Int) { Value = BlackYouth });
                pars.Add(new SqlParameter("@Women", SqlDbType.Int) { Value = Women });
                pars.Add(new SqlParameter("@BlackWomen", SqlDbType.Int) { Value = BlackWomen });
                pars.Add(new SqlParameter("@Disabled", SqlDbType.Int) { Value = Disabled });
                pars.Add(new SqlParameter("@BlackDisabled", SqlDbType.Int) { Value = BlackDisabled });
                pars.Add(new SqlParameter("@MilitaryVeterans", SqlDbType.Int) { Value = MilitaryVeterans });
                pars.Add(new SqlParameter("@BlackMilitaryVeterans", SqlDbType.Int) { Value = BlackMilitaryVeterans });
                pars.Add(new SqlParameter("@Cooperatives", SqlDbType.Int) { Value = Cooperatives });
                pars.Add(new SqlParameter("@BlackCooperatives", SqlDbType.Int) { Value = BlackCooperatives });
                pars.Add(new SqlParameter("@RuralAreasOrTownships", SqlDbType.Int) { Value = RuralAreasOrTownships });
                pars.Add(new SqlParameter("@BlackRuralAreasOrTownships", SqlDbType.Int) { Value = BlackRuralAreasOrTownships });
                pars.Add(new SqlParameter("@Other", SqlDbType.Int) { Value = Other });
                pars.Add(new SqlParameter("@BlackOther", SqlDbType.Int) { Value = BlackOther });
                pars.Add(new SqlParameter("@EME", SqlDbType.Int) { Value = EME });
                pars.Add(new SqlParameter("@QSE", SqlDbType.Int) { Value = QSE });
                pars.Add(new SqlParameter("@GE", SqlDbType.Int) { Value = GE });
                pars.Add(new SqlParameter("@TotalPoints", SqlDbType.Int) { Value = TotalPoints });
                pars.Add(new SqlParameter("@DateForClarification", SqlDbType.DateTime) { Value = DateForClarification != DateTime.MinValue ? (object)DateForClarification : DBNull.Value });
                // Table-valued parameters
                pars.Add(new SqlParameter("@GoalsTable", SqlDbType.Structured) { Value = goalsTable });
                pars.Add(new SqlParameter("@ProcurementGoal", SqlDbType.VarChar) { Value = ProcurementGoal ?? (object)DBNull.Value });

                pars.Add(new SqlParameter("@FunctionalityEvaluationRequired", SqlDbType.Int) { Value = FunctionalityEvaluationRequired });
                pars.Add(new SqlParameter("@MinimumThresholdScore", SqlDbType.Int) { Value = MinimumThresholdScore });
                //pars.Add(new SqlParameter("@MaximumScore", SqlDbType.Int) { Value = MaximumScore });



                List<DataTable> tables = ExecuteMultipleTablesWithNonQuery("AddUpdateRFQ", CommandType.StoredProcedure, pars);

                var fqIDOutParam = tables[0].Rows[0][0];
                var csdRFQCodeOutParam = tables[0].Rows[0][1];

                // Retrieve output parameter values
                int rfqId = (int)fqIDOutParam;  // Read the output value for RFQID
                Guid csdRfqCode = (Guid)csdRFQCodeOutParam;  // Read the output value for CSDRFQCode

                if (fqIDOutParam != null && fqIDOutParam != DBNull.Value)
                {
                    RFQID = (int)fqIDOutParam;
                }

                if (csdRFQCodeOutParam != null && csdRFQCodeOutParam != DBNull.Value)
                {
                    CSDRFQCode = (Guid)csdRFQCodeOutParam;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        // AddUpdate : AddUpdateEvaluationDoc

        public List<DataTable> ExecuteMultipleTablesWithNonQuery(string storedProcedure, CommandType commandType, List<SqlParameter> parameters = null)
        {
            List<DataTable> tables = new List<DataTable>();
            DataTable resultTable = sqlManager.ExcecuteDataTable(storedProcedure, commandType, parameters);
            tables.Add(resultTable);
            return tables;
        }

        //AddUpdateMaximumscore
        public void AddUpdateMaximumscore()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRFQMaximumScore", CommandType.StoredProcedure, new List<SqlParameter>()
        {
            SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
            SQL.SQLParameter("NewMaximumScore", SqlDbType.Int, MaximumScore)
        });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.InsertUpdateRFQMaximumScore");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateEvaluationDoc()
        {
            try
            {

                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluation", CommandType.StoredProcedure, new List<SqlParameter>() // AddUpdateRFQ : AddUpdateRFQEvaluation
                {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("OOSPublisherID", SqlDbType.Int, OOSPublisherID),
                    SQL.SQLParameter("OOsRFQCode", SqlDbType.VarChar, OOsRFQCode),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("RFQDistributorUserID", SqlDbType.Int, RFQDistributorUserID),
                    SQL.SQLParameter("GeneralInformation", SqlDbType.VarChar, GeneralInformation),
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, StartDate),
                    SQL.SQLParameter("ClosingDate", SqlDbType.DateTime, ClosingDate),
                    SQL.SQLParameter("ValidityDate", SqlDbType.DateTime, ValidityDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("EnquiryEmail", SqlDbType.VarChar, EnquiryEmail),
                    SQL.SQLParameter("RFQIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("CSDRFQCodeOut", SqlDbType.UniqueIdentifier,4,   ParameterDirection.Output),
                    SQL.SQLParameter("MDRFQStatusID", SqlDbType.Int, MDRFQStatusID == null ? DBNull.Value : (object)MDRFQStatusID),
                    SQL.SQLParameter("MDRFQCancellationReasonID", SqlDbType.Int, MDRFQCancellationReasonID == null ? DBNull.Value : (object)MDRFQCancellationReasonID),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),
                    SQL.SQLParameter("PreferentialPointsID", SqlDbType.Int, PreferentialPointsID),
                    SQL.SQLParameter("IsThereBriefingSession", SqlDbType.Bit, IsThereBriefingSession),
                    SQL.SQLParameter("IsBriefingSessionCompulsory", SqlDbType.Bit, IsBriefingSessionCompulsory),
                    SQL.SQLParameter("BriefingSessionDateTime", SqlDbType.DateTime, (BriefingSessionDateTime  < StartDate) ? Convert.ToDateTime("1900-01-01") : BriefingSessionDateTime),
                    SQL.SQLParameter("BriefingSessionVenueLink", SqlDbType.VarChar, BriefingSessionVenueLink),

            });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RFQIDOut"].Value != DBNull.Value)
                    {
                        RFQID = (int)sqlManager.CurrentCommand.Parameters["RFQIDOut"].Value;
                        CSDRFQCode = (Guid)sqlManager.CurrentCommand.Parameters["CSDRFQCodeOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.InsertUpdateRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }




        //ends...

        #endregion


        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQ
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.DeleteRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        private SqlParameter GenerateTypedParameter(List<RFQAwardingResponseData> RFQAwardingResponseDatas)
        {
            DataTable SystemConfigurationTable = new DataTable();

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "ResponceReceived";
            COLUMN.DataType = typeof(bool);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "AwardedTo";
            COLUMN.DataType = typeof(bool);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "SupplierNumber";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "DateEmailSentOnAwarded";
            COLUMN.DataType = typeof(DateTime);
            COLUMN.AllowDBNull = true;
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "PriceQuoted";
            COLUMN.DataType = typeof(decimal);
            COLUMN.AllowDBNull = true;
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var item in RFQAwardingResponseDatas)
            {
                if (item.AwardedTo && item.MeetSupplierCompliace)
                {
                    DataRow DR = SystemConfigurationTable.NewRow();
                    DR[0] = item.ResponseReceived;
                    DR[1] = item.AwardedTo;
                    DR[2] = item.SupplierNumber;
                    if (item.DateEmailSentOnAwarded == null)
                    {
                        DR[3] = DBNull.Value;
                    }
                    else
                    {
                        DR[3] = item.DateEmailSentOnAwarded;
                    }

                    if (item.PriceQuoted == null)
                    {
                        DR[4] = DBNull.Value;
                    }
                    else
                    {
                        DR[4] = item.PriceQuoted;
                    }

                    SystemConfigurationTable.Rows.Add(DR);
                }
                else
                {
                    DataRow DR = SystemConfigurationTable.NewRow();
                    DR[0] = item.ResponseReceived;
                    DR[1] = false;
                    DR[2] = item.SupplierNumber;
                    if (item.DateEmailSentOnAwarded == null)
                    {
                        DR[3] = DBNull.Value;
                    }
                    else
                    {
                        DR[3] = item.DateEmailSentOnAwarded;
                    }

                    if (item.PriceQuoted == null)
                    {
                        DR[4] = DBNull.Value;
                    }
                    else
                    {
                        DR[4] = item.PriceQuoted;
                    }

                    SystemConfigurationTable.Rows.Add(DR);
                }
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }
        private SqlParameter GenerateTypedParameterRFQQuotation(List<LinkRFQItemDetailsResponseData> MainCommodityDetails)
        {
            DataTable SystemConfigurationTable = new DataTable();

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "Id";
            COLUMN.DataType = typeof(int);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "val";
            COLUMN.DataType = typeof(decimal);
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var item in MainCommodityDetails)
            {
                DataRow DR = SystemConfigurationTable.NewRow();
                DR[0] = item.LinkRFQItemDetailId;

                if (item.RFQItemDetailUnitPrice == null)
                {
                    DR[1] = DBNull.Value;
                }
                else
                {
                    DR[1] = item.RFQItemDetailUnitPrice;
                }

                SystemConfigurationTable.Rows.Add(DR);
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }

        private SqlParameter GenerateBulkImportTypedParameter(List<AddRFQItemDetailRequest> addRFQItemDetailRequestsList)
        {
            DataTable SystemConfigurationTable = new DataTable();

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "ItemCode";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "ItemDescription";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "IsActive";
            COLUMN.DataType = typeof(bool);
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var item in addRFQItemDetailRequestsList)
            {
                DataRow DR = SystemConfigurationTable.NewRow();
                DR[0] = item.ItemCode;
                DR[1] = item.ItemDescription;
                DR[2] = item.IsActice;
                SystemConfigurationTable.Rows.Add(DR);
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }

        public string RFQAwarded { get; set; }

        public List<MaintainItemDetailListResponseData> GetMaintainItemDetailList(string itemCode, string itemDescription, int userID)
        {
            List<MaintainItemDetailListResponseData> list = new List<MaintainItemDetailListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMaintainItemDetailList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("itemCode", SqlDbType.VarChar, itemCode),
                    SQL.SQLParameter("itemDescription", SqlDbType.VarChar, itemDescription),
                    SQL.SQLParameter("userId", SqlDbType.Int, userID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MaintainItemDetailListResponseData
                            {
                                RFQItemDetailId = d.Field<int>("RFQItemDetailId"),
                                ItemCode = d.Field<string>("ItemCode"),
                                ItemDescription = d.Field<string>("ItemDescription"),
                                Status = d.Field<string>("Status"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                CreatedBy = d.Field<string>("CreatedBy"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                EditedBy = d.Field<string>("EditedBy"),
                                LinkedRFQItemDetailId = d.Field<int?>("LinkedRFQItemDetailId")
                            }).ToList<MaintainItemDetailListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public PaginatedResult<MaintainItemDetailListResponseData> GetMaintainItemDetailSearchPaginated(string itemCode, string itemDescription, int userID, int pageNumber, int pageSize)
        {
            List<MaintainItemDetailListResponseData> list = new List<MaintainItemDetailListResponseData>();
            int totalItems = 0;

            try
            {
                DataTable countDt = sqlManager.ExcecuteDataTable("GetMaintainItemDetailListCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("itemCode", SqlDbType.VarChar, itemCode),
                    SQL.SQLParameter("itemDescription", SqlDbType.VarChar, itemDescription),
                    SQL.SQLParameter("userId", SqlDbType.Int, userID)
                });

                if (countDt.Rows.Count > 0)
                {
                    totalItems = Convert.ToInt32(countDt.Rows[0]["TotalCount"]);
                }

                // Then get the paginated data
                DataTable dt = sqlManager.ExcecuteDataTable("GetMaintainItemDetailListPaginated", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("itemCode", SqlDbType.VarChar, itemCode),
                    SQL.SQLParameter("itemDescription", SqlDbType.VarChar, itemDescription),
                    SQL.SQLParameter("userId", SqlDbType.Int, userID),
                    SQL.SQLParameter("PageNumber", SqlDbType.Int, pageNumber),
                    SQL.SQLParameter("PageSize", SqlDbType.Int, pageSize)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MaintainItemDetailListResponseData
                            {
                                RFQItemDetailId = d.Field<int>("RFQItemDetailId"),
                                ItemCode = d.Field<string>("ItemCode"),
                                ItemDescription = d.Field<string>("ItemDescription"),
                                Status = d.Field<string>("Status"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                CreatedBy = d.Field<string>("CreatedBy"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                EditedBy = d.Field<string>("EditedBy"),
                                LinkedRFQItemDetailId = d.Field<int?>("LinkedRFQItemDetailId")
                            }).ToList<MaintainItemDetailListResponseData>();
                }           
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetListSearchPaginated");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            // Calculate pagination properties
            int totalPages = (int)Math.Ceiling(totalItems / (double)pageSize);

            return new PaginatedResult<MaintainItemDetailListResponseData>
            {
                Items = list,
                PageNumber = pageNumber,
                PageSize = pageSize,
                TotalItems = totalItems,
                TotalPages = totalPages,
                HasPreviousPage = pageNumber > 1,
                HasNextPage = pageNumber < totalPages
            };
        }
        public List<LinkRFQItemDetailsResponseData> GetLinkRFQItemDetails(Guid? rfqCode)
        {
            List<LinkRFQItemDetailsResponseData> list = new List<LinkRFQItemDetailsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQItemDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQId", SqlDbType.UniqueIdentifier, rfqCode),
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable()
                        .Select(d =>
                        {
                           
                                var item = new LinkRFQItemDetailsResponseData
                                {
                                    CommodityId = d.Field<int>("CommodityId"),
                                    ItemCode = d.Field<string>("ItemCode"),
                                    ItemDescription = d.Field<string>("ItemDescription"),
                                    ItemStatus = d.Field<bool>("ItemStatus"),
                                    Quantity = d.Field<decimal?>("Quantity") ?? 0, // safer cast
                                    CommodityName = d.Field<string>("CommodityName"),
                                    LinkRFQItemDetailId = d.Field<int>("LinkRFQItemDetailId"),
                                    UnitMeasure = d.Field<string>("UnitMeasure"),
                                    CommoditySearchPhrase = d.Field<string>("CommoditySearchPhrase"),

                                    RFQItemDetailUnitPrice = d.Field<decimal?>("RFQItemDetailUnitPrice") ?? 0,
                                    TotalUnitPrice =
                                        (d.Field<decimal?>("RFQItemDetailUnitPrice") ?? 0) *
                                        (d.Field<decimal?>("Quantity") ?? 0)
                                };

                                return item;
                           
                        }).ToList();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetLinkRFQItemDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        // GetLinkRFQItemDetails : GetLinkRFQEvaluationItemDetails

        public List<LinkRFQItemDetailsResponseData> GetLinkRFQEvaluationItemDetails(Guid? rfqCode)
        {
            List<LinkRFQItemDetailsResponseData> list = new List<LinkRFQItemDetailsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQItemDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQId", SqlDbType.UniqueIdentifier, rfqCode),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQItemDetailsResponseData
                            {
                                CommodityId = d.Field<int>("CommodityId"),
                                ItemCode = d.Field<string>("ItemCode"),
                                ItemDescription = d.Field<string>("ItemDescription"),
                                ItemStatus = d.Field<bool>("ItemStatus"),
                                Quantity = d.Field<decimal?>("Quantity") ?? 0,
                                CommodityName = d.Field<string>("CommodityName"),
                                LinkRFQItemDetailId = d.Field<int>("LinkRFQItemDetailId"),
                                UnitMeasure = d.Field<string>("UnitMeasure"),
                                CommoditySearchPhrase = d.Field<string>("CommoditySearchPhrase"),
                                #region Quotation
                                //RFQItemDetailUnitPrice = d.Field<decimal>("RFQItemDetailUnitPrice") == DBNull.Value ? null : Convert.ToDecimal(d.Field<decimal>("RFQItemDetailUnitPrice"))
                                RFQItemDetailUnitPrice = DBNull.Equals(d.Field<decimal>("RFQItemDetailUnitPrice"), DBNull.Value) ? 0 : d.Field<decimal>("RFQItemDetailUnitPrice"),
                                TotalUnitPrice = DBNull.Equals(d.Field<decimal>("RFQItemDetailUnitPrice"), DBNull.Value) ? 0 : d.Field<decimal>("RFQItemDetailUnitPrice") * d.Field<decimal>("Quantity")
                                #endregion
                            }).ToList<LinkRFQItemDetailsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetLinkRFQItemDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        //ends...


        public List<LinkRFQItemDetailsResponseData> GetLinkRFQSupplierItemDetails(Guid? rfqCode, string SupplierNumber)
        {
            List<LinkRFQItemDetailsResponseData> list = new List<LinkRFQItemDetailsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQSupplierItemDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQId", SqlDbType.UniqueIdentifier, rfqCode),
                    SQL.SQLParameter("@SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });
                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQItemDetailsResponseData
                            {
                                CommodityId = d.Field<int>("CommodityId"),
                                ItemCode = d.Field<string>("ItemCode"),
                                ItemDescription = d.Field<string>("ItemDescription"),
                                ItemStatus = d.Field<bool>("ItemStatus"),
                                Quantity = d.Field<decimal?>("Quantity") ?? 0,
                                CommodityName = d.Field<string>("CommodityName"),
                                LinkRFQItemDetailId = d.Field<int>("LinkRFQItemDetailId"),
                                UnitMeasure = d.Field<string>("UnitMeasure"),
                                CommoditySearchPhrase = d.Field<string>("CommoditySearchPhrase"),
                                #region Quotation
                                //RFQItemDetailUnitPrice = d.Field<decimal>("RFQItemDetailUnitPrice") == DBNull.Value ? null : Convert.ToDecimal(d.Field<decimal>("RFQItemDetailUnitPrice"))
                                RFQItemDetailUnitPrice = DBNull.Equals(d.Field<decimal>("ItemDetailUnitPrice"), DBNull.Value) ? 0 : d.Field<decimal>("ItemDetailUnitPrice"),
                                TotalUnitPrice = DBNull.Equals(d.Field<decimal>("ItemDetailUnitPrice"), DBNull.Value) ? 0 : d.Field<decimal>("ItemDetailUnitPrice") * d.Field<decimal>("Quantity"),
                                MDRFQSupplierQuotationStatusID = (dt.Rows[0]["MDRFQItemDetailQuotationStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID"))
                                #endregion
                            }).ToList<LinkRFQItemDetailsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetLinkRFQSupplierItemDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<RFQFunctionalEvaluationCriteriaResponseData> GetSupplierRFQAttachments(List<CentralSupplierDatabase.Models.Request.CriteriaViewModel> EvaluationCriteria, string SupplierNumber)
        {
            List<RFQFunctionalEvaluationCriteriaResponseData> list = new List<RFQFunctionalEvaluationCriteriaResponseData>();

            try
            {
                for (int i = 0; i < EvaluationCriteria.Count; i++)
                {
                    DataTable attachmentIdTable = new DataTable();
                    attachmentIdTable.Columns.Add("AttachmentID", typeof(int));

                    List<int> attachmentIDs = EvaluationCriteria[i].Attachments.Select(a => a.AttachmentID).Distinct().ToList();

                    foreach (var id in attachmentIDs)
                    {
                        attachmentIdTable.Rows.Add(id);
                    }

                    DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRFQAttachments", CommandType.StoredProcedure, new List<SqlParameter>()
                    {
                            new SqlParameter("@AttachmentIDs", SqlDbType.Structured)
                            {
                                TypeName = "dbo.AttachmentIDTableType", // Ensure this matches your SQL table type
                                Value = attachmentIdTable
                            },
                            SQL.SQLParameter("@SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                     });

                    if (dt.Rows.Count > 0)
                    {
                        list.AddRange((from d in dt.AsEnumerable()
                                       select new RFQFunctionalEvaluationCriteriaResponseData
                                       {
                                           AnswerID = d.Field<Guid>("AnswerID"),
                                           AttachmentID = d.Field<int>("AttachmentID"),
                                           Content = d.Field<string>("Content"),
                                           SupplierNumber = d.Field<string>("SupplierNumber"),
                                       }).ToList());

                    }

                }


            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetSupplierRFQAttachments");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public GetSearchRFQQueryParameterData GetSearchRFQQueryParameter(Guid? rfqCode)
        {
            GetSearchRFQQueryParameterData rFQItemDetailsSearchRFQ = new GetSearchRFQQueryParameterData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchRFQQueryParameter", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQId", SqlDbType.UniqueIdentifier, rfqCode),
                });

                if (dt.Rows.Count > 0)
                {
                    rFQItemDetailsSearchRFQ.SelectedCommodityID = dt.GetDataCellValue(0, "SelectedCommodityID").ToInt32();
                    rFQItemDetailsSearchRFQ.SelectedCommodityType = dt.GetDataCellValue(0, "SelectedCommodityType").ToString();
                    rFQItemDetailsSearchRFQ.SupplierCommodity = dt.GetDataCellValue(0, "SupplierCommodity").ToString();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetSearchRFQQueryParameter");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return rFQItemDetailsSearchRFQ;
        }
        public LinkRFQItemDetailsResponseData GetLinkRFQItemDetail(int rfqItemDetailId)
        {
            LinkRFQItemDetailsResponseData linkRFQItem = new LinkRFQItemDetailsResponseData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@linkedRFQItemDetailId", SqlDbType.Int, rfqItemDetailId),
                });

                if (dt.Rows.Count > 0)
                {
                    linkRFQItem.CommodityId = dt.GetDataCellValue(0, "CommodityId").ToInt32();
                    linkRFQItem.ItemCode = dt.GetDataCellValue(0, "ItemCode").ToString();
                    linkRFQItem.ItemDescription = dt.GetDataCellValue(0, "ItemDescription").ToString();
                    linkRFQItem.ItemStatus = dt.GetDataCellValue(0, "ItemStatus").ToBoolean();
                     linkRFQItem.Quantity = dt.GetDataCellValue(0, "Quantity") != null && decimal.TryParse(dt.GetDataCellValue(0, "Quantity").ToString(), out var result) ? result: 0m;

                    linkRFQItem.CommodityName = dt.GetDataCellValue(0, "CommodityName").ToString();
                    linkRFQItem.LinkRFQItemDetailId = dt.GetDataCellValue(0, "LinkRFQItemDetailId").ToInt32();
                    linkRFQItem.UnitMeasureId = dt.GetDataCellValue(0, "UnitMeasureId").ToInt32();
                    linkRFQItem.RFQCode = new Guid(dt.GetDataCellValue(0, "CSDRFQCODE").ToString());
                    linkRFQItem.CommodityClassCode = dt.GetDataCellValue(0, "CommodityClassCode").ToString();
                    #region Quotation
                    //linkRFQItem.RFQItemDetailUnitPrice = Convert.ToDecimal(dt.GetDataCellValue(0, "RFQItemDetailUnitPrice"));
                    //linkRFQItem.TotalUnitPrice = linkRFQItem.Quantity * linkRFQItem.RFQItemDetailUnitPrice;
                    #endregion
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetLinkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return linkRFQItem;
        }

        public void AddRFQItemDetail(AddRFQItemDetailRequest addRFQItemDetailRequest, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("ItemCode", SqlDbType.VarChar, addRFQItemDetailRequest.ItemCode),
                    SQL.SQLParameter("ItemDescription", SqlDbType.VarChar, addRFQItemDetailRequest.ItemDescription),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AddRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void LinkRFQItemDetail(LinkRFQItemDetailRequest linkRFQItemDetailRequest, int userID)
        {
            try
            {

                var quantityParam = SQL.SQLParameter("Quantity", SqlDbType.Decimal, linkRFQItemDetailRequest.Quantity);
                quantityParam.Precision = 18;
                quantityParam.Scale = 3;
                quantityParam.Value = linkRFQItemDetailRequest.Quantity;

                sqlManager.ExcecuteNonQuery("LinkRFQItemDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, linkRFQItemDetailRequest.CSDRFQCode),
                    SQL.SQLParameter("ItemCode", SqlDbType.VarChar, linkRFQItemDetailRequest.ItemCode),
                    SQL.SQLParameter("ItemDescription", SqlDbType.VarChar, linkRFQItemDetailRequest.ItemDescription),
                    SQL.SQLParameter("CommodityId", SqlDbType.Int, linkRFQItemDetailRequest.CommodityId),
                    SQL.SQLParameter("UnitMeasureId", SqlDbType.Int, linkRFQItemDetailRequest.UnitMeasureId),
                    quantityParam,
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("CommodityClassCode", SqlDbType.VarChar, linkRFQItemDetailRequest.CommodityClassCode)
                    #region Quotation
                   // SQL.SQLParameter("RFQItemDetailUnitPrice", SqlDbType.Decimal, linkRFQItemDetailRequest.RFQItemDetailUnitPrice)
                    #endregion
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.LinkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateLinkRFQItemDetail(LinkRFQItemDetailRequest linkRFQItemDetailRequest, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateLinkRFQItemDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                 {
                    SQL.SQLParameter("ItemCode", SqlDbType.VarChar, linkRFQItemDetailRequest.ItemCode),
                    SQL.SQLParameter("ItemDescription", SqlDbType.VarChar, linkRFQItemDetailRequest.ItemDescription),
                    SQL.SQLParameter("CommodityId", SqlDbType.Int, linkRFQItemDetailRequest.CommodityId),
                    SQL.SQLParameter("UnitMeasureId", SqlDbType.Int, linkRFQItemDetailRequest.UnitMeasureId),
                    SQL.SQLParameter("Quantity", SqlDbType.Int, linkRFQItemDetailRequest.Quantity),
                    SQL.SQLParameter("LinkRFQItemDetailId", SqlDbType.Int, linkRFQItemDetailRequest.RFQItemDetailId),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    #region Quotation
                    //SQL.SQLParameter("RFQItemDetailUnitPrice", SqlDbType.Decimal, linkRFQItemDetailRequest.RFQItemDetailUnitPrice)
                    #endregion
                 });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.UpdateLinkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateLinkRFQItemDetailUnitPrice(UpdateItemDetailUnitPrice u, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRFQItemDetailUnitPrice", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    GenerateTypedParameterRFQQuotation(u.MainCommodityDetails),
                    SQL.SQLParameter("MDRFQQuotationStatusId", SqlDbType.Int, u.MDRFQQuotationStatusId),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, u.RFQID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, u.SupplierNumber),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.UpdateLinkRFQItemDetailUnitPrice");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public static string GenerateRandomString(int length)
        {
            Random random = new Random();
            const string characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
            char[] stringChars = new char[length];

            for (int i = 0; i < stringChars.Length; i++)
            {
                stringChars[i] = characters[random.Next(characters.Length)];
            }

            return new string(stringChars);
        }
        public void AddUpdateEvaluationCriteria(List<CentralSupplierDatabase.Entities.RFQEntity.CriteriaAnswersViewModel> evaluationCriteria, int userID)
        {
            try
            {
                // NB : This section is for the actual approach to accomodate a lot of Users 
                foreach (var criteria in evaluationCriteria)
                {
                    foreach (var attachment in criteria.Attachments)
                    {
                        sqlManager.ExcecuteNonQuery("AddUpdateRFQSupplierCriteriaAttachmentsAnswers", CommandType.StoredProcedure, new List<SqlParameter>(){
                            SQL.SQLParameter("AnswerID",SqlDbType.UniqueIdentifier, attachment.AnswerID),
                            SQL.SQLParameter("AttachmentID", SqlDbType.Int, attachment.AttachmentID == 0 ? (object)DBNull.Value : attachment.AttachmentID),
                            SQL.SQLParameter("Content", SqlDbType.NVarChar, attachment.Content),
                            SQL.SQLParameter("EditedUserID", SqlDbType.Int, userID),
                            SQL.SQLParameter("CreatedUserID", SqlDbType.Int, userID),
                            SQL.SQLParameter("SupplierNumber", SqlDbType.NVarChar, attachment.SupplierNumber)
                        });
                    }
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AddUpdateEvaluationCriteria");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #region Quotation
        public void AddRFQItemDetailQuotationDetails(LinkRFQItemDetailRequest linkRFQItemDetailRequest, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddRFQItemDetailQuotationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    #region Quotation
                    SQL.SQLParameter("RFQItemDetailUnitPrice", SqlDbType.Decimal, linkRFQItemDetailRequest.RFQItemDetailUnitPrice)
                    #endregion
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AddRFQItemDetailQuotationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateRFQItemDetailQuotationDetails(LinkRFQItemDetailRequest linkRFQItemDetailRequest, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRFQItemDetailQuotationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    #region Quotation
                    SQL.SQLParameter("RFQItemDetailUnitPrice", SqlDbType.Decimal, linkRFQItemDetailRequest.RFQItemDetailUnitPrice)
                    #endregion
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.UpdateRFQItemDetailQuotationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
        public void AddRFQComment(AddRFQCommentRequest addRFQCommentRequest, int userID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddRFQComment", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("comment", SqlDbType.VarChar, addRFQCommentRequest.Comment),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, addRFQCommentRequest.CSDRFQCode),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQComment.AddRFQComment");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void AddBulkRFQItemDetail(List<AddRFQItemDetailRequest> addRFQItemDetailRequestsList, int userID, ref int affectedRows, ref int updatedRows)
        {
            affectedRows = 0;
            updatedRows = 0;
            try
            {
                sqlManager.ExcecuteNonQuery("AddBulkRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    GenerateBulkImportTypedParameter(addRFQItemDetailRequestsList),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("CountRows", SqlDbType.Int, 0, ParameterDirection.Output),
                    SQL.SQLParameter("UpdatedRows", SqlDbType.Int, 0, ParameterDirection.Output)

                });

                if (sqlManager.CurrentCommand.Parameters["CountRows"].Value != DBNull.Value)
                {
                    affectedRows = (int)sqlManager.CurrentCommand.Parameters["CountRows"].Value;
                }

                if (sqlManager.CurrentCommand.Parameters["UpdatedRows"].Value != DBNull.Value)
                {
                    updatedRows = (int)sqlManager.CurrentCommand.Parameters["UpdatedRows"].Value;
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AddBulkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteRFQItemDetail(int rfqItemDetailId, int userId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("rfqItemDetailId", SqlDbType.Int, rfqItemDetailId),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQItemDetail.DeleteRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void DelinkSupplierFromRFQ(string supplierNumber, int rfqlId, string unInvitedMotivationReason, int userId, int motivationId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DelinkSupplierFromRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber),
                       SQL.SQLParameter("RFQID", SqlDbType.Int, rfqlId),
                    SQL.SQLParameter("UnInvitedMotivationReason", SqlDbType.VarChar, unInvitedMotivationReason),
                     SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                     SQL.SQLParameter("MotivationId", SqlDbType.Int, motivationId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.DelinkSupplierFromRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void DeleteLinkedRFQItemDetail(int rfqItemDetailId, int userId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkedRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("rfqItemDetailId", SqlDbType.Int, rfqItemDetailId),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQItemDetail.DeleteLinkedRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public string CheckRFQItemCodeExist(out bool RFQItemCodeExist, string itemCode, int userId)
        {
            RFQItemCodeExist = false;
            string strMsg = string.Empty;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckRFQItemCodeExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQItemCode", SqlDbType.VarChar, itemCode),
                    SQL.SQLParameter("UserID", SqlDbType.VarChar, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    RFQItemCodeExist = dt.GetDataCellValue(0, "RFQItemCodeExist").ToBoolean();
                    strMsg = RFQItemCodeExist ? "Item with the same item code already exist. " : string.Empty;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.CheckRFQItemCodeExist");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }

        public string GetRFQItemCodeStatus(out bool RFQItemCodeActive, string itemCode, int userId)
        {
            RFQItemCodeActive = false;
            string strMsg = string.Empty;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQItemCodeStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQItemCode", SqlDbType.VarChar, itemCode),
                    SQL.SQLParameter("UserID", SqlDbType.VarChar, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    RFQItemCodeActive = dt.GetDataCellValue(0, "RFQItemCodeActive").ToBoolean();
                    strMsg = RFQItemCodeActive ? "Active" : "InActive";
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQItemCodeStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }
        public string CheckRFQItemDescriptionExist(out bool RFQItemDescriptionExist, string itemDescription, int userId)
        {
            RFQItemDescriptionExist = false;
            string strMsg = string.Empty;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckRFQItemDescriptionExist", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQItemDescription", SqlDbType.VarChar, itemDescription),
                    SQL.SQLParameter("UserID", SqlDbType.VarChar, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    RFQItemDescriptionExist = dt.GetDataCellValue(0, "RFQItemDescriptionExist").ToBoolean();
                    strMsg = RFQItemDescriptionExist ? "Description with same name already exist. " : string.Empty;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.CheckRFQItemCodeExist");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }

        public void AuthoriseRFQ(AuthoriseRFQRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("AuthoriseRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, request.CSDRFQCode),
                    SQL.SQLParameter("ReasonForRejection", SqlDbType.Int, Convert.ToInt32(request.ReasonForRejection)),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, request.Comment),
                    SQL.SQLParameter("Approved", SqlDbType.Bit, request.Approved),
                    SQL.SQLParameter("Rejected", SqlDbType.Bit, request.Rejected),
                    SQL.SQLParameter("Revise", SqlDbType.Bit, request.Revise),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.AuthoriseRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<CommentHistory> GetRFQCommentHistory(Guid? CSDRFQCode)
        {
            List<CommentHistory> list = new List<CommentHistory>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommentHistory", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommentHistory
                            {
                                Comment = d.Field<string>("Comment"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                fileCount = d.Field<int>("fileCount"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname")
                            }
                            ).ToList<CommentHistory>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQCommentHistory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        // GetRFQCommentHistory: GetRFQFileCount 

        public int GetRFQFileCount(Guid CSDRFQCode)
        {
            int rfqEvaluationDocumentsFileCount = 0;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCFileCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

                if (dt.Rows.Count > 0)
                {
                    rfqEvaluationDocumentsFileCount = dt.GetDataCellValue(0, "fileCount").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQFileCount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return rfqEvaluationDocumentsFileCount;
        }


        //


        //GetRFQCommentHistory : GetRFQEvaluationCommentHistory

        public List<CommentHistory> GetRFQEvaluationCommentHistory(Guid? CSDRFQCode)
        {
            List<CommentHistory> list = new List<CommentHistory>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommentHistory", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommentHistory
                            {
                                Comment = d.Field<string>("Comment"),
                                fileCount = d.Field<int>("fileCount"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname")
                            }
                            ).ToList<CommentHistory>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetRFQCommentHistory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        //ends...


        public int ReSendRFQInvitation(int RFQID, int userID)
        {
            int SentEmailCounter = 0;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("ReSendRFQInvitation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("ReSendRFQInvitationCreatedByUserID", SqlDbType.Int, userID),

                    });

                if (dt.Rows.Count > 0)
                {
                    SentEmailCounter = dt.GetDataCellValue(0, "SentEmailCounter").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.ReSendRFQInvitation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return SentEmailCounter;
        }


        public void AddUpdateFunctionalEvaluationCriteria()
        {

            // Initialize DataTables
            var criteriaTable = CreateCriteriaDataTable();
            var criteriaEntriesTable = CreateCriteriaEntriesDataTable();
            var attachmentsTable = CreateAttachmentsDataTable();
            var rfqID = RFQID;

            RFQEntity rfqDetails = new RFQEntity()
            {
                CSDRFQCode = CSDRFQCode
            };

            rfqDetails.GetDetailsByCode();

            DateTime truncatedNow = DateTime.Now;
            //EvaluationCriteria = rfqDetails.EvaluationCriteria;


            foreach (var criteria in EvaluationCriteria)
            {
                var tempId = criteria.TempID;
                bool shouldDelete = false;
                // Add to Criteria Table
                criteriaTable.Rows.Add(
                criteria.CriteriaID,                    // Maps to "CriteriaID"
                rfqID,                                   // Maps to "RFQID"
                criteria.CriteriaDescription,            // Maps to "CriteriaDescription"
                criteria.Weight,                         // Maps to "Weight"
                CreatedUserID,                           // Maps to "CreatedUserID"
                truncatedNow,                            // Maps to "CreatedDate"
                CreatedUserID,                           // Maps to "EditedUserID"
                truncatedNow,                            // Maps to "EditedDate"
                FunctionalityEvaluationRequired,        // Maps to "FunctionalityEvaluationRequired"
                MinimumThresholdScore,                  // Maps to "MinimumThresholdScore"
                MaximumScore,                          // Maps to "MaximumScore"
                false,                                   // Maps to "Deleted"
                tempId);                                  // Maps to "TempID"

                foreach (var entry in criteria.CriteriaEntries)
                {
                    criteriaEntriesTable.Rows.Add(
                        entry.CriteriaEntryID,  // CriteriaEntryID
                        criteria.CriteriaID,
                        rfqID,                  // RFQID
                        entry.Description,      // Description
                        (int)entry.Value,            // Value
                        CreatedUserID,          // CreatedUserID
                        truncatedNow,           // CreatedDate
                        CreatedUserID,           // EditedUserID
                        truncatedNow,
                        false,                  // Deleted
                        tempId                  // TempID
                    );
                }

                foreach (var attachment in criteria.Attachments)
                {
                    attachmentsTable.Rows.Add(
                        attachment.AttachmentID,  // AttachmentID
                        criteria.CriteriaID,      // CriteriaID (will be updated based on TempID mapping)
                        rfqID,                    // RFQID
                        attachment.Heading,       // Heading
                        attachment.Content,       // Content
                        CreatedUserID,            // CreatedUserID
                        truncatedNow,             // CreatedDate
                        CreatedUserID,            // EditedUserID
                        truncatedNow,             // EditedDate
                        false,                    // Deleted
                        tempId                    // TempID
                    );
                }

            }

            string storedProcedure = "AddUpdateRFQEvaluationCriteria";

            if (FunctionalityEvaluationRequired)
            {
                // Call the stored procedure
                sqlManager.ExcecuteDataTable(storedProcedure, CommandType.StoredProcedure, new List<SqlParameter>
            {
                new SqlParameter("@CriteriaTable", SqlDbType.Structured)
                {
                    Value = criteriaTable,
                    TypeName = "dbo.RFQCriteriaTypeV2" // Ensure this matches the table type name in SQL Server
                },
                new SqlParameter("@CriteriaEntriesTable", SqlDbType.Structured)
                {
                    Value = criteriaEntriesTable,
                    TypeName = "dbo.RFQCriteriaEntriesTypeV2" // Ensure this matches the table type name in SQL Server
                },
                new SqlParameter("@AttachmentsTable", SqlDbType.Structured)
                {
                    Value = attachmentsTable,
                    TypeName = "dbo.RFQCriteriaAttachmentsTypeV2" // Ensure this matches the table type name in SQL Server
                } });

            }
        }

        private DataTable CreateProcumentGoalTable()
        {
            // Prepare DataTables for Goals, Criteria, Entries, and Attachments
            DataTable goalsTable = new DataTable();
            goalsTable.Columns.Add("GoalID", typeof(int));
            goalsTable.Columns.Add("Description", typeof(string));
            goalsTable.Columns.Add("Points", typeof(decimal));
            goalsTable.Columns.Add("CreatedUserID", typeof(int));
            goalsTable.Columns.Add("CreatedDate", typeof(DateTime));
            goalsTable.Columns.Add("EditedUserID", typeof(int));
            goalsTable.Columns.Add("EditedDate", typeof(DateTime));
            goalsTable.Columns.Add("Deleted", typeof(bool));
            return goalsTable;
        }

        private DataTable CreateCriteriaDataTable()
        {
            var dt = new DataTable();
            dt.Columns.Add("CriteriaID", typeof(int));
            dt.Columns.Add("RFQID", typeof(int));
            dt.Columns.Add("CriteriaDescription", typeof(string)).MaxLength = 500;
            dt.Columns.Add("Weight", typeof(int));
            dt.Columns.Add("CreatedUserID", typeof(int));
            dt.Columns.Add("CreatedDate", typeof(DateTime));
            dt.Columns.Add("EditedUserID", typeof(int));
            dt.Columns.Add("EditedDate", typeof(DateTime));
            dt.Columns.Add("FunctionalityEvaluationRequired", typeof(bool));
            dt.Columns.Add("MinimumThresholdScore", typeof(int));
            dt.Columns.Add("MaximumScore", typeof(int));
            dt.Columns.Add("Deleted", typeof(bool));
            dt.Columns.Add("TempID", typeof(Guid)); // Temporary unique identifier for mapping
            return dt;
        }

        private DataTable CreateCriteriaEntriesDataTable()
        {
            var dt = new DataTable();
            dt.Columns.Add("CriteriaEntryID", typeof(int));
            dt.Columns.Add("CriteriaID", typeof(int)); // Will be updated based on TempID mapping
            dt.Columns.Add("RFQID", typeof(int));
            dt.Columns.Add("Description", typeof(string));
            dt.Columns.Add("Value", typeof(int));
            dt.Columns.Add("CreatedUserID", typeof(int));
            dt.Columns.Add("CreatedDate", typeof(DateTime));
            dt.Columns.Add("EditedUserID", typeof(int));
            dt.Columns.Add("EditedDate", typeof(DateTime));
            dt.Columns.Add("Deleted", typeof(bool));
            dt.Columns.Add("TempID", typeof(Guid)); // Temporary unique identifier for mapping
            return dt;
        }

        private DataTable CreateAttachmentsDataTable()
        {
            var dt = new DataTable();
            dt.Columns.Add("AttachmentID", typeof(int));
            dt.Columns.Add("CriteriaID", typeof(int)); // Will be updated based on TempID mapping
            dt.Columns.Add("RFQID", typeof(int));
            dt.Columns.Add("Heading", typeof(string));
            dt.Columns.Add("Content", typeof(string));
            dt.Columns.Add("CreatedUserID", typeof(int));
            dt.Columns.Add("CreatedDate", typeof(DateTime));
            dt.Columns.Add("EditedUserID", typeof(int));
            dt.Columns.Add("EditedDate", typeof(DateTime));
            dt.Columns.Add("Deleted", typeof(bool));
            dt.Columns.Add("TempID", typeof(Guid)); // Temporary unique identifier for mapping
            return dt;
        }


        /// <summary>
        /// Selects the details for the specifiedRFQ
        /// </summary>
        /// <returns></returns>
        public void GetRFQPointsForSupplier(Guid CSDRFQCode, string SupplierNumber)
        {
            var criteriaDictionary = new Dictionary<int, CriteriaViewModel>();
            Goals = new List<GoalViewModel>();
            EvaluationCriteria = new List<CriteriaViewModel>();

            try
            {
                // Fetch the main RFQ details using the existing stored procedure
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQPointsForSupplier", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    // Extract primary details from the first row
                    var firstRow = dt.Rows[0];
                    RFQID = SafeToInt32(firstRow["RFQID"]);
                    OOSPublisherID = SafeToInt32(firstRow["OOSPublisherID"]);
                    OOsRFQCode = SafeToString(firstRow["OOsRFQCode"]);
                    CSDRFQCode = SafeToGuid(firstRow["CSDRFQCode"]);

                    // Point-based fields
                    ProcurementGoal = SafeToString(firstRow["ProcurementGoal"]);

                    RFQPointID = SafeToInt32(firstRow["RFQPointID"]);
                    People = SafeToInt32(firstRow["People"]);
                    BlackPeople = SafeToInt32(firstRow["BlackPeople"]);
                    Youth = SafeToInt32(firstRow["Youth"]);
                    BlackYouth = SafeToInt32(firstRow["BlackYouth"]);
                    Women = SafeToInt32(firstRow["Women"]);
                    BlackWomen = SafeToInt32(firstRow["BlackWomen"]);
                    Disabled = SafeToInt32(firstRow["Disabled"]);
                    BlackDisabled = SafeToInt32(firstRow["BlackDisabled"]);
                    MilitaryVeterans = SafeToInt32(firstRow["MilitaryVeterans"]);
                    BlackMilitaryVeterans = SafeToInt32(firstRow["BlackMilitaryVeterans"]);
                    Cooperatives = SafeToInt32(firstRow["Cooperatives"]);
                    BlackCooperatives = SafeToInt32(firstRow["BlackCooperatives"]);
                    RuralAreasOrTownships = SafeToInt32(firstRow["RuralAreasOrTownships"]);
                    BlackRuralAreasOrTownships = SafeToInt32(firstRow["BlackRuralAreasOrTownships"]);
                    Other = SafeToInt32(firstRow["Other"]);
                    BlackOther = SafeToInt32(firstRow["BlackOther"]);
                    EME = SafeToInt32(firstRow["EME"]);
                    QSE = SafeToInt32(firstRow["QSE"]);
                    GE = SafeToInt32(firstRow["GE"]);
                    TotalPoints = SafeToInt32(firstRow["TotalPoints"]);

                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.GetDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


    }

}