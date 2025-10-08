using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using System.Configuration;
using static CentralSupplierDatabase.Models.Base.PublicEnums;
using static CentralSupplierDatabase.Entities.RFQEntity;
using iTextSharp.text;
using CentralSupplierDatabase.Models.Response.BulkFile;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSupplierRFQEntity : EntityBase
    {
        #region Properties

        public int LinkSupplierRFQID { get; set; }
        public int RFQID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int MDSupplierRFQStatusID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }

        public int OOSPublisherID { get; set; }
        public string OOsRFQCode { get; set; }
        public Guid CSDRFQCode { get; set; }
        public string Title { get; set; }
        public int RFQDistributorUserID { get; set; }
        public string GeneralInformation { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime ClosingDate { get; set; }

        public string OOSname { get; set; }
        public string DistributorName { get; set; }
        public string DistributorSurname { get; set; }
        public string DistributorCellphoneNumber { get; set; }
        public string DistributorEmail { get; set; }

        public int SearchUserID { get; set; }
        public Int64 RowNumber { get; set; }
        public DateTime SearchDateTime { get; set; }
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string EmailAddress { get; set; }
        public string CellphoneNumber { get; set; }

        public int LoggedInUserID { get; set; }
        public string StatusName { get; set; }
        public string QuotationStatusName { get; set; }
        public string SelectedRFQStatus { get; set; }
        public bool? Handpicked { get; set; }
        public int? MDRFQRemoveSupplierMotivationID { get; set; }
        public string SupplierMotivation { get; set; }
        public int? MDRFQIncludeSupplierMotivationID { get; set; }
        public int SupplierNotificationCount { get; set; }
        public int SupplierOosNotificationCount { get; set; }
        #endregion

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

        public bool RespondToThisRFQ { get; set; }
        public string ReasonForNotResponding { get; set; }

        public int ReasonID { set; get; }

        public string RFQStatus { get; set; }
        public DateTime? ValidityDate { get; set; }
        public bool? Hand_picked { get; set; }

        public bool TaxStatus { get; set; }
        public bool IsGovEmp { get; set; }
        public bool IsSupplierRestricted { get; set; }
        public bool IsAnyDirectorRestricted { get; set; }
        public string TaxValidationResponseMsg { get; set; }
        public int MDRFQQuotationStatusID { get; set; }
        public int PossibleCollusionCount { get; set; }
        public int MasterBBBEEDetailsID { get; set; }
        public int BBBEEStatusID { get; set; }
        public int BBBEEStatusLevelOfContributorID { get; set; }

        public LinkSupplierRFQEntity()
        {
            // sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkSupplierRFQ
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID)

                });

                if (dt.Rows.Count > 0)
                {
                    LinkSupplierRFQID = dt.GetDataCellValue(0, "LinkSupplierRFQID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MDSupplierRFQStatusID = dt.GetDataCellValue(0, "MDSupplierRFQStatusID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();

                    OOSPublisherID = dt.GetDataCellValue(0, "OOSPublisherID").ToInt32();
                    OOsRFQCode = dt.GetDataCellValue(0, "OOsRFQCode");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    Title = dt.GetDataCellValue(0, "Title");
                    RFQDistributorUserID = dt.GetDataCellValue(0, "RFQDistributorUserID").ToInt32();
                    GeneralInformation = dt.GetDataCellValue(0, "GeneralInformation");
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    ClosingDate = dt.GetDataCellValue(0, "ClosingDate").ToDateTime();

                    OOSname = dt.GetDataCellValue(0, "OOSname");
                    DistributorName = dt.GetDataCellValue(0, "DistributorName");
                    DistributorSurname = dt.GetDataCellValue(0, "DistributorSurname");
                    DistributorCellphoneNumber = dt.GetDataCellValue(0, "DistributorCellphoneNumber");
                    DistributorEmail = dt.GetDataCellValue(0, "DistributorEmail");
                    MDRFQQuotationStatusID = (dt.Rows[0]["MDRFQItemDetailQuotationStatusID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID"));
                    //   SearchUserID = dt.GetDataCellValue(0, "SearchUserID").ToInt32();
                    RowNumber = Convert.ToInt64(dt.GetDataCellValue(0, "RowNumber"));
                    //   SearchDateTime = dt.GetDataCellValue(0, "SearchDateTime").ToDateTime();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    RespondToThisRFQ = Convert.ToBoolean(dt.GetDataCellValue(0, "RespondToThisRFQ")) == Convert.ToBoolean(null) ? false : dt.GetDataCellValue(0, "RespondToThisRFQ").ToBoolean();
                    ReasonForNotResponding = dt.GetDataCellValue(0, "ReasonForNotResponding");
                    ReasonID = int.Parse(dt.GetDataCellValue(0, "ReasonID"));
                    RFQStatus = dt.GetDataCellValue(0, "RFQStatus");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SelectLinkSupplierRFQDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        /// <summary>
        /// Selects the details for the specifiedLinkSupplierRFQ
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID)

                });

                if (dt.Rows.Count > 0)
                {
                    LinkSupplierRFQID = dt.GetDataCellValue(0, "LinkSupplierRFQID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MDSupplierRFQStatusID = dt.GetDataCellValue(0, "MDSupplierRFQStatusID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();

                    OOSPublisherID = dt.GetDataCellValue(0, "OOSPublisherID").ToInt32();
                    OOsRFQCode = dt.GetDataCellValue(0, "OOsRFQCode");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    Title = dt.GetDataCellValue(0, "Title");
                    RFQDistributorUserID = dt.GetDataCellValue(0, "RFQDistributorUserID").ToInt32();
                    GeneralInformation = dt.GetDataCellValue(0, "GeneralInformation");
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    ClosingDate = dt.GetDataCellValue(0, "ClosingDate").ToDateTime();


                    SearchUserID = dt.GetDataCellValue(0, "SearchUserID").ToInt32();
                    RowNumber = Convert.ToInt64(dt.GetDataCellValue(0, "RowNumber"));
                    SearchDateTime = dt.GetDataCellValue(0, "SearchDateTime").ToDateTime();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SelectLinkSupplierRFQDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        /// <summary>
        /// Selects a list of all LinkSupplierRFQ for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkSupplierRFQEntity> GetListSearch(string searchValue, string OoSName, string selectedValue, string SelectedQuotationStatus)
        {
            List<LinkSupplierRFQEntity> list = new List<LinkSupplierRFQEntity>();

            int? statusID = null;
            int? quotationStatusId = null;

            if (searchValue == null) searchValue = "";
            if (OoSName == null) OoSName = "";

            if (selectedValue == "default")
            {
                statusID = null;
            }
            else
            if (selectedValue != "0" && selectedValue != null)
            {
                statusID = Int32.Parse(selectedValue);
            }

            if (SelectedQuotationStatus == "default")
            {
                quotationStatusId = null;
            }
            else if (SelectedQuotationStatus != "0" && SelectedQuotationStatus != null)
            {
                quotationStatusId = Int32.Parse(SelectedQuotationStatus);
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue == null ? DBNull.Value : (object)searchValue),
                    SQL.SQLParameter("OoSName", SqlDbType.VarChar, OoSName == null ? DBNull.Value : (object)OoSName),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("QuotationStatusId", SqlDbType.Int, quotationStatusId == null ? DBNull.Value : (object)quotationStatusId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQEntity
                            {
                                LinkSupplierRFQID = d.Field<int>("LinkSupplierRFQID"),
                                RFQID = d.Field<int>("RFQID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                MDSupplierRFQStatusID = d.Field<int>("MDSupplierRFQStatusID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),

                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),

                                OOSname = d.Field<string>("OOSname"),
                                DistributorName = d.Field<string>("DistributorName"),
                                DistributorSurname = d.Field<string>("DistributorSurname"),
                                DistributorCellphoneNumber = d.Field<string>("DistributorCellphoneNumber"),
                                DistributorEmail = d.Field<string>("DistributorEmail"),

                                SearchUserID = d.Field<int>("SearchUserID"),
                                RowNumber = d.Field<Int64>("RowNumber"),
                                SearchDateTime = d.Field<DateTime>("SearchDateTime"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),

                                StatusName = d.Field<string>("Status"),
                                ValidityDate = d.Field<DateTime?>("ValidityDate"),
                                QuotationStatusName = d.Field<string>("QuotationStatusName"),
                                SupplierNotificationCount = d.Field<int>("SupplierNotificationCount"),
                                SupplierOosNotificationCount = d.Field<int>("SupplierOosNotificationCount")
                            }).ToList<LinkSupplierRFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SelectLinkSupplierRFQListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public PaginatedResult<LinkSupplierRFQEntity> GetListSearchPaginated(string searchValue, string OoSName, string selectedValue, string SelectedQuotationStatus, int pageNumber, int pageSize)
        {
            List<LinkSupplierRFQEntity> list = new List<LinkSupplierRFQEntity>();
            int totalItems = 0;

            int? statusID = null;
            int? quotationStatusId = null;

            if (searchValue == null) searchValue = "";
            if (OoSName == null) OoSName = "";

            if (selectedValue == "default")
            {
                statusID = null;
            }
            else
            if (selectedValue != "0" && selectedValue != null)
            {
                statusID = Int32.Parse(selectedValue);
            }

            if (SelectedQuotationStatus == "default")
            {
                quotationStatusId = null;
            }
            else if (SelectedQuotationStatus != "0" && SelectedQuotationStatus != null)
            {
                quotationStatusId = Int32.Parse(SelectedQuotationStatus);
            }
            try
            {
                // First, get the total count of items
                DataTable countDt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQListSearchCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue == null ? DBNull.Value : (object)searchValue),
                    SQL.SQLParameter("OoSName", SqlDbType.VarChar, OoSName == null ? DBNull.Value : (object)OoSName),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("QuotationStatusId", SqlDbType.Int, quotationStatusId == null ? DBNull.Value : (object)quotationStatusId)
                   
                });
                if (countDt.Rows.Count > 0)
                {
                    totalItems = Convert.ToInt32(countDt.Rows[0]["TotalCount"]);
                }


                // Then get the paginated data
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQListSearchPaginated", CommandType.StoredProcedure, new List<SqlParameter>() {
                     SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue == null ? DBNull.Value : (object)searchValue),
                    SQL.SQLParameter("OoSName", SqlDbType.VarChar, OoSName == null ? DBNull.Value : (object)OoSName),
                    SQL.SQLParameter("LoggedInUserID", SqlDbType.Int, LoggedInUserID),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, statusID == null ? DBNull.Value : (object)statusID),
                    SQL.SQLParameter("QuotationStatusId", SqlDbType.Int, quotationStatusId == null ? DBNull.Value : (object)quotationStatusId),
                    SQL.SQLParameter("PageNumber", SqlDbType.Int, pageNumber),
                    SQL.SQLParameter("PageSize", SqlDbType.Int, pageSize)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQEntity
                            {
                                LinkSupplierRFQID = d.Field<int>("LinkSupplierRFQID"),
                                RFQID = d.Field<int>("RFQID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                MDSupplierRFQStatusID = d.Field<int>("MDSupplierRFQStatusID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),

                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),

                                OOSname = d.Field<string>("OOSname"),
                                DistributorName = d.Field<string>("DistributorName"),
                                DistributorSurname = d.Field<string>("DistributorSurname"),
                                DistributorCellphoneNumber = d.Field<string>("DistributorCellphoneNumber"),
                                DistributorEmail = d.Field<string>("DistributorEmail"),

                                SearchUserID = d.Field<int>("SearchUserID"),
                                RowNumber = d.Field<Int64>("RowNumber"),
                                SearchDateTime = d.Field<DateTime>("SearchDateTime"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),

                                StatusName = d.Field<string>("Status"),
                                ValidityDate = d.Field<DateTime?>("ValidityDate"),
                                QuotationStatusName = d.Field<string>("QuotationStatusName"),
                                SupplierNotificationCount = d.Field<int>("SupplierNotificationCount"),
                                SupplierOosNotificationCount = d.Field<int>("SupplierOosNotificationCount")
                            }).ToList<LinkSupplierRFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SelectLinkSupplierRFQListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            // Calculate pagination properties
            int totalPages = (int)Math.Ceiling(totalItems / (double)pageSize);

            return new PaginatedResult<LinkSupplierRFQEntity>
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

        public List<LinkSupplierRFQEntity> GetDetailsByRFQID(int RFQID)
        {
            List<LinkSupplierRFQEntity> list = new List<LinkSupplierRFQEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQListByRFQID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQEntity
                            {
                                LinkSupplierRFQID = d.Field<int>("LinkSupplierRFQID"),
                                RFQID = d.Field<int>("RFQID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                MDSupplierRFQStatusID = d.Field<int>("MDSupplierRFQStatusID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),

                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),

                                OOSname = d.Field<string>("OOSname"),
                                DistributorName = d.Field<string>("DistributorName"),
                                DistributorSurname = d.Field<string>("DistributorSurname"),
                                DistributorCellphoneNumber = d.Field<string>("DistributorCellphoneNumber"),
                                DistributorEmail = d.Field<string>("DistributorEmail"),

                                SearchUserID = d.Field<int>("SearchUserID"),
                                RowNumber = d.Field<Int64>("RowNumber"),
                                SearchDateTime = d.Field<DateTime>("SearchDateTime"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                Hand_picked = d.Field<bool?>("Handpicked"),
                                SupplierMotivation = d.Field<string>("SupplierMotivation"),
                                TaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                IsGovEmp = (d["IsGovEmp"]) != DBNull.Value ? d.Field<bool>("IsGovEmp") : false,
                                IsSupplierRestricted = (d["IsSupplierRestricted"]) != DBNull.Value ? d.Field<bool>("IsSupplierRestricted") : false,
                                IsAnyDirectorRestricted = (d["IsAnyDirectorRestricted"]) != DBNull.Value ? d.Field<bool>("IsAnyDirectorRestricted") : false,
                                TaxValidationResponseMsg = d.Field<string>("TaxValidationResponseMsg"),
                                MDRFQQuotationStatusID = (d["MDRFQItemDetailQuotationStatusID"]) == DBNull.Value ? 0 : d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                PossibleCollusionCount = d.Field<int>("PossibleCollusion"),
                                MasterBBBEEDetailsID = (d["MasterBBBEEDetailsID"]) != DBNull.Value ? d.Field<int>("MasterBBBEEDetailsID") : 0,
                                BBBEEStatusID = (d["BBBEEStatusID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusID") : 0,
                                BBBEEStatusLevelOfContributorID = (d["BBBEEStatusLevelOfContributorID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusLevelOfContributorID") : 0
                            }).ToList<LinkSupplierRFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SelectLinkSupplierRFQListSearch");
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
        /// Inserts or updates the specified LinkSupplierRFQ
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkSupplierRFQ", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MDSupplierRFQStatusID", SqlDbType.Int, MDSupplierRFQStatusID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),

                    SQL.SQLParameter("SearchUserID", SqlDbType.Int, SearchUserID),
                    SQL.SQLParameter("RowNumber", SqlDbType.Int, RowNumber),
                    SQL.SQLParameter("SearchDateTime", SqlDbType.DateTime, SearchDateTime),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Handpicked", SqlDbType.Bit, 4, Handpicked),
                    SQL.SQLParameter("MDRFQRemoveSupplierMotivationID", SqlDbType.Int, MDRFQRemoveSupplierMotivationID),
                    SQL.SQLParameter("MDRFQIncludeSupplierMotivationID", SqlDbType.Int, MDRFQIncludeSupplierMotivationID),

                    SQL.SQLParameter("LinkSupplierRFQIDOut", SqlDbType.Int, 4, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["LinkSupplierRFQIDOut"].Value != DBNull.Value)
                    {
                        LinkSupplierRFQID = (int)sqlManager.CurrentCommand.Parameters["LinkSupplierRFQIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.InsertUpdateLinkSupplierRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkSupplierRFQ
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkSupplierRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.DeleteLinkSupplierRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion


        public bool EditMyRFQStatus()
        {
            try
            {
                //reserve the new Status to be inserted NB: This might not be the best approach
                var MDSupplierRFQStatusIDHolder = MDSupplierRFQStatusID;
                GetDetailsByCode();
                MDSupplierRFQStatusID = MDSupplierRFQStatusIDHolder;
                AddUpdate();
                return true;
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.EditMyRFQStatus");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public string EditMyRFQ()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("EditLinkSupplierRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID),
                    SQL.SQLParameter("RespondToThisRFQ ", SqlDbType.Bit, RespondToThisRFQ),
                    SQL.SQLParameter("ReasonID", SqlDbType.Int, ReasonID)
                });

                return "";
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.EditMyRFQ");
                return ex.Message;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return "";
        }


        public string SetMyRFQToViewed()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("SetLinkSupplierRFQ_ToViewed", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID)
                });

                return "";
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.SetMyRFQToViewed");
                return ex.Message;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return "";
        }


        public List<LinkSupplierRFQEntity> GetMDMyRFQNoResponseReasons()
        {
            List<LinkSupplierRFQEntity> list = new List<LinkSupplierRFQEntity>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMyRFQNoResponseReasonsList", CommandType.StoredProcedure, null);
                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQEntity
                            {
                                ReasonForNotResponding = d.Field<string>("Reason"),
                                ReasonID = d.Field<int>("ReasonID")
                            }).ToList<LinkSupplierRFQEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQ.GetMDMyRFQNoResponseReasons");
                //return ex.Message;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }



    }
}