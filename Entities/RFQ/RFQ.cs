using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
/*
namespace CentralSupplierDatabase.Entities
{
    public class RFQ : EntityBase
    {
        #region Properties

        public int RFQID { get; set; }
        public int OOSPublisherID { get; set; }
        public string OOsRFQCode { get; set; }
        public Guid CSDRFQCode { get; set; }
        public string Title { get; set; }
        public int RFQDistributorUserID { get; set; }
        public string GeneralInformation { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime ClosingDate { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public int CreatedUserID { get; set; }
        public string EnquiryEmail { get; set; }
        public int MDRFQStatusID { get; set; }
        public int MDRFQCancellationReasonID { get; set; }
        public DateTime ValidityDate { get; set; }
        public bool SendNotification { get; set; }
        public DateTime AwardDate { get; set; }
        public int MDRFQAuthoriserStatusID { get; set; }
        public int AuthorisedBy { get; set; }
        public DateTime AuthorisedDate { get; set; }
        public int MDRFQItemDetailQuotationStatusID { get; set; }
        public int PreferentialPointsID { get; set; }
        public bool IndirectPossibleCollusionChecked { get; set; }
        public DateTime IndirectPossibleCollusionLastCheckedDate { get; set; }
        public bool IsThereBriefingSession { get; set; }
        public bool IsBriefingSessionCompulsory { get; set; }
        public DateTime BriefingSessionDateTime { get; set; }
        public string BriefingSessionVenueLink { get; set; }
        public int ResendInvitationCounter { get; set; }
        public DateTime ResendInvitationFirstDateTime { get; set; }
        public DateTime ResendInvitationLastDateTime { get; set; }
        public int ResendInvitationCreatedFirstByUserID { get; set; }
        public int ResendInvitationCreatedLastByUserID { get; set; }
        public DateTime DateForClarification { get; set; }
        public bool IsOpen { get; set; }
        public string Comment { get; set; }
        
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
                    CSDRFQCode = dt.GetDataCellValue(0, "CSDRFQCode");
                    Title = dt.GetDataCellValue(0, "Title");
                    RFQDistributorUserID = dt.GetDataCellValue(0, "RFQDistributorUserID").ToInt32();
                    GeneralInformation = dt.GetDataCellValue(0, "GeneralInformation");
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    ClosingDate = dt.GetDataCellValue(0, "ClosingDate").ToDateTime();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EnquiryEmail = dt.GetDataCellValue(0, "EnquiryEmail");
                    MDRFQStatusID = dt.GetDataCellValue(0, "MDRFQStatusID").ToInt32();
                    MDRFQCancellationReasonID = dt.GetDataCellValue(0, "MDRFQCancellationReasonID").ToInt32();
                    ValidityDate = dt.GetDataCellValue(0, "ValidityDate").ToDateTime();
                    SendNotification = dt.GetDataCellValue(0, "SendNotification").ToBoolean();
                    AwardDate = dt.GetDataCellValue(0, "AwardDate").ToDateTime();
                    MDRFQAuthoriserStatusID = dt.GetDataCellValue(0, "MDRFQAuthoriserStatusID").ToInt32();
                    AuthorisedBy = dt.GetDataCellValue(0, "AuthorisedBy").ToInt32();
                    AuthorisedDate = dt.GetDataCellValue(0, "AuthorisedDate").ToDateTime();
                    MDRFQItemDetailQuotationStatusID = dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID").ToInt32();
                    PreferentialPointsID = dt.GetDataCellValue(0, "PreferentialPointsID").ToInt32();
                    IndirectPossibleCollusionChecked = dt.GetDataCellValue(0, "IndirectPossibleCollusionChecked").ToBoolean();
                    IndirectPossibleCollusionLastCheckedDate = dt.GetDataCellValue(0, "IndirectPossibleCollusionLastCheckedDate").ToDateTime();
                    IsThereBriefingSession = dt.GetDataCellValue(0, "IsThereBriefingSession").ToBoolean();
                    IsBriefingSessionCompulsory = dt.GetDataCellValue(0, "IsBriefingSessionCompulsory").ToBoolean();
                    BriefingSessionDateTime = dt.GetDataCellValue(0, "BriefingSessionDateTime").ToDateTime();
                    BriefingSessionVenueLink = dt.GetDataCellValue(0, "BriefingSessionVenueLink");
                    ResendInvitationCounter = dt.GetDataCellValue(0, "ResendInvitationCounter").ToInt32();
                    ResendInvitationFirstDateTime = dt.GetDataCellValue(0, "ResendInvitationFirstDateTime").ToDateTime();
                    ResendInvitationLastDateTime = dt.GetDataCellValue(0, "ResendInvitationLastDateTime").ToDateTime();
                    ResendInvitationCreatedFirstByUserID = dt.GetDataCellValue(0, "ResendInvitationCreatedFirstByUserID").ToInt32();
                    ResendInvitationCreatedLastByUserID = dt.GetDataCellValue(0, "ResendInvitationCreatedLastByUserID").ToInt32();
                    DateForClarification = dt.GetDataCellValue(0, "DateForClarification").ToDateTime();
                    IsOpen = dt.GetDataCellValue(0, "IsOpen").ToBoolean();
                    Comment = dt.GetDataCellValue(0, "Comment");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQ.SelectRFQDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQ for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQ> GetListSearch(string searchValue)
        {
            List<RFQ> list = new List<RFQ>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQ
                            {
                                RFQID = d.Field<int>("RFQID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EnquiryEmail = d.Field<string>("EnquiryEmail"),
                                MDRFQStatusID = d.Field<int>("MDRFQStatusID"),
                                MDRFQCancellationReasonID = d.Field<int>("MDRFQCancellationReasonID"),
                                ValidityDate = d.Field<DateTime>("ValidityDate"),
                                SendNotification = d.Field<bool>("SendNotification"),
                                AwardDate = d.Field<DateTime>("AwardDate"),
                                MDRFQAuthoriserStatusID = d.Field<int>("MDRFQAuthoriserStatusID"),
                                AuthorisedBy = d.Field<int>("AuthorisedBy"),
                                AuthorisedDate = d.Field<DateTime>("AuthorisedDate"),
                                MDRFQItemDetailQuotationStatusID = d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                PreferentialPointsID = d.Field<int>("PreferentialPointsID"),
                                IndirectPossibleCollusionChecked = d.Field<bool>("IndirectPossibleCollusionChecked"),
                                IndirectPossibleCollusionLastCheckedDate = d.Field<DateTime>("IndirectPossibleCollusionLastCheckedDate"),
                                IsThereBriefingSession = d.Field<bool>("IsThereBriefingSession"),
                                IsBriefingSessionCompulsory = d.Field<bool>("IsBriefingSessionCompulsory"),
                                BriefingSessionDateTime = d.Field<DateTime>("BriefingSessionDateTime"),
                                BriefingSessionVenueLink = d.Field<string>("BriefingSessionVenueLink"),
                                ResendInvitationCounter = d.Field<int>("ResendInvitationCounter"),
                                ResendInvitationFirstDateTime = d.Field<DateTime>("ResendInvitationFirstDateTime"),
                                ResendInvitationLastDateTime = d.Field<DateTime>("ResendInvitationLastDateTime"),
                                ResendInvitationCreatedFirstByUserID = d.Field<int>("ResendInvitationCreatedFirstByUserID"),
                                ResendInvitationCreatedLastByUserID = d.Field<int>("ResendInvitationCreatedLastByUserID"),
                                DateForClarification = d.Field<DateTime>("DateForClarification"),
                                IsOpen = d.Field<bool>("IsOpen"),
                                Comment = d.Field<string>("Comment"),
                                
                            }).ToList<RFQ>();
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

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RFQ
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQ", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("OOSPublisherID", SqlDbType.Int, OOSPublisherID),
                    SQL.SQLParameter("OOsRFQCode", SqlDbType.VarChar, OOsRFQCode),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("RFQDistributorUserID", SqlDbType.Int, RFQDistributorUserID),
                    SQL.SQLParameter("GeneralInformation", SqlDbType.VarChar, GeneralInformation),
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, StartDate),
                    SQL.SQLParameter("ClosingDate", SqlDbType.DateTime, ClosingDate),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EnquiryEmail", SqlDbType.VarChar, EnquiryEmail),
                    SQL.SQLParameter("MDRFQStatusID", SqlDbType.Int, MDRFQStatusID),
                    SQL.SQLParameter("MDRFQCancellationReasonID", SqlDbType.Int, MDRFQCancellationReasonID),
                    SQL.SQLParameter("ValidityDate", SqlDbType.DateTime, ValidityDate),
                    SQL.SQLParameter("SendNotification", SqlDbType.Bit, SendNotification),
                    SQL.SQLParameter("AwardDate", SqlDbType.DateTime, AwardDate),
                    SQL.SQLParameter("MDRFQAuthoriserStatusID", SqlDbType.Int, MDRFQAuthoriserStatusID),
                    SQL.SQLParameter("AuthorisedBy", SqlDbType.Int, AuthorisedBy),
                    SQL.SQLParameter("AuthorisedDate", SqlDbType.DateTime, AuthorisedDate),
                    SQL.SQLParameter("MDRFQItemDetailQuotationStatusID", SqlDbType.Int, MDRFQItemDetailQuotationStatusID),
                    SQL.SQLParameter("PreferentialPointsID", SqlDbType.Int, PreferentialPointsID),
                    SQL.SQLParameter("IndirectPossibleCollusionChecked", SqlDbType.Bit, IndirectPossibleCollusionChecked),
                    SQL.SQLParameter("IndirectPossibleCollusionLastCheckedDate", SqlDbType.DateTime, IndirectPossibleCollusionLastCheckedDate),
                    SQL.SQLParameter("IsThereBriefingSession", SqlDbType.Bit, IsThereBriefingSession),
                    SQL.SQLParameter("IsBriefingSessionCompulsory", SqlDbType.Bit, IsBriefingSessionCompulsory),
                    SQL.SQLParameter("BriefingSessionDateTime", SqlDbType.DateTime, BriefingSessionDateTime),
                    SQL.SQLParameter("BriefingSessionVenueLink", SqlDbType.VarChar, BriefingSessionVenueLink),
                    SQL.SQLParameter("ResendInvitationCounter", SqlDbType.Int, ResendInvitationCounter),
                    SQL.SQLParameter("ResendInvitationFirstDateTime", SqlDbType.DateTime, ResendInvitationFirstDateTime),
                    SQL.SQLParameter("ResendInvitationLastDateTime", SqlDbType.DateTime, ResendInvitationLastDateTime),
                    SQL.SQLParameter("ResendInvitationCreatedFirstByUserID", SqlDbType.Int, ResendInvitationCreatedFirstByUserID),
                    SQL.SQLParameter("ResendInvitationCreatedLastByUserID", SqlDbType.Int, ResendInvitationCreatedLastByUserID),
                    SQL.SQLParameter("DateForClarification", SqlDbType.DateTime, DateForClarification),
                    SQL.SQLParameter("IsOpen", SqlDbType.Bit, IsOpen),
                    SQL.SQLParameter("Comment", SqlDbType.Text, Comment),
                    SQL.SQLParameter("RFQIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQIDOut"].Value != DBNull.Value)
                        {
                            RFQID = (int)sqlManager.CurrentCommand.Parameters["RFQIDOut"].Value;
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
    }
}

*/