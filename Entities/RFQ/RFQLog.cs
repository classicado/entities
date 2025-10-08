using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQLog : EntityBase
    {
        #region Properties

        public int RFQLogID { get; set; }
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
        public int InvitedSupplierCount { get; set; }
        public int RFQFilesCount { get; set; }
        public DateTime ValidityDate { get; set; }
        public int MDRFQAuthoriserStatusID { get; set; }
        public int AuthorisedBy { get; set; }
        public DateTime AuthorisedDate { get; set; }
        public int PreferentialPointsID { get; set; }
        public bool IsThereBriefingSession { get; set; }
        public bool IsBriefingSessionCompulsory { get; set; }
        public DateTime BriefingSessionDateTime { get; set; }
        public string BriefingSessionVenueLink { get; set; }
        public int ResendInvitationCounter { get; set; }
        public DateTime ResendInvitationFirstDateTime { get; set; }
        public DateTime ResendInvitationLastDateTime { get; set; }
        public int ResendInvitationCreatedFirstByUserID { get; set; }
        public int ResendInvitationCreatedLastByUserID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQLogID", SqlDbType.Int, RFQLogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQLogID = dt.GetDataCellValue(0, "RFQLogID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    OOSPublisherID = dt.GetDataCellValue(0, "OOSPublisherID").ToInt32();
                    OOsRFQCode = dt.GetDataCellValue(0, "OOsRFQCode");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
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
                    InvitedSupplierCount = dt.GetDataCellValue(0, "InvitedSupplierCount").ToInt32();
                    RFQFilesCount = dt.GetDataCellValue(0, "RFQFilesCount").ToInt32();
                    ValidityDate = dt.GetDataCellValue(0, "ValidityDate").ToDateTime();
                    MDRFQAuthoriserStatusID = dt.GetDataCellValue(0, "MDRFQAuthoriserStatusID").ToInt32();
                    AuthorisedBy = dt.GetDataCellValue(0, "AuthorisedBy").ToInt32();
                    AuthorisedDate = dt.GetDataCellValue(0, "AuthorisedDate").ToDateTime();
                    PreferentialPointsID = dt.GetDataCellValue(0, "PreferentialPointsID").ToInt32();
                    IsThereBriefingSession = dt.GetDataCellValue(0, "IsThereBriefingSession").ToBoolean();
                    IsBriefingSessionCompulsory = dt.GetDataCellValue(0, "IsBriefingSessionCompulsory").ToBoolean();
                    BriefingSessionDateTime = dt.GetDataCellValue(0, "BriefingSessionDateTime").ToDateTime();
                    BriefingSessionVenueLink = dt.GetDataCellValue(0, "BriefingSessionVenueLink");
                    ResendInvitationCounter = dt.GetDataCellValue(0, "ResendInvitationCounter").ToInt32();
                    ResendInvitationFirstDateTime = dt.GetDataCellValue(0, "ResendInvitationFirstDateTime").ToDateTime();
                    ResendInvitationLastDateTime = dt.GetDataCellValue(0, "ResendInvitationLastDateTime").ToDateTime();
                    ResendInvitationCreatedFirstByUserID = dt.GetDataCellValue(0, "ResendInvitationCreatedFirstByUserID").ToInt32();
                    ResendInvitationCreatedLastByUserID = dt.GetDataCellValue(0, "ResendInvitationCreatedLastByUserID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQLog.SelectRFQLogDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQLog for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQLog> GetListSearch(string searchValue)
        {
            List<RFQLog> list = new List<RFQLog>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQLog
                            {
                                RFQLogID = d.Field<int>("RFQLogID"),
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
                                InvitedSupplierCount = d.Field<int>("InvitedSupplierCount"),
                                RFQFilesCount = d.Field<int>("RFQFilesCount"),
                                ValidityDate = d.Field<DateTime>("ValidityDate"),
                                MDRFQAuthoriserStatusID = d.Field<int>("MDRFQAuthoriserStatusID"),
                                AuthorisedBy = d.Field<int>("AuthorisedBy"),
                                AuthorisedDate = d.Field<DateTime>("AuthorisedDate"),
                                PreferentialPointsID = d.Field<int>("PreferentialPointsID"),
                                IsThereBriefingSession = d.Field<bool>("IsThereBriefingSession"),
                                IsBriefingSessionCompulsory = d.Field<bool>("IsBriefingSessionCompulsory"),
                                BriefingSessionDateTime = d.Field<DateTime>("BriefingSessionDateTime"),
                                BriefingSessionVenueLink = d.Field<string>("BriefingSessionVenueLink"),
                                ResendInvitationCounter = d.Field<int>("ResendInvitationCounter"),
                                ResendInvitationFirstDateTime = d.Field<DateTime>("ResendInvitationFirstDateTime"),
                                ResendInvitationLastDateTime = d.Field<DateTime>("ResendInvitationLastDateTime"),
                                ResendInvitationCreatedFirstByUserID = d.Field<int>("ResendInvitationCreatedFirstByUserID"),
                                ResendInvitationCreatedLastByUserID = d.Field<int>("ResendInvitationCreatedLastByUserID"),
                                
                            }).ToList<RFQLog>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQLog.SelectRFQLogListSearch");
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
        /// Inserts or updates the specified RFQLog
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQLog", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQLogID", SqlDbType.Int, RFQLogID),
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
                    SQL.SQLParameter("InvitedSupplierCount", SqlDbType.Int, InvitedSupplierCount),
                    SQL.SQLParameter("RFQFilesCount", SqlDbType.Int, RFQFilesCount),
                    SQL.SQLParameter("ValidityDate", SqlDbType.DateTime, ValidityDate),
                    SQL.SQLParameter("MDRFQAuthoriserStatusID", SqlDbType.Int, MDRFQAuthoriserStatusID),
                    SQL.SQLParameter("AuthorisedBy", SqlDbType.Int, AuthorisedBy),
                    SQL.SQLParameter("AuthorisedDate", SqlDbType.DateTime, AuthorisedDate),
                    SQL.SQLParameter("PreferentialPointsID", SqlDbType.Int, PreferentialPointsID),
                    SQL.SQLParameter("IsThereBriefingSession", SqlDbType.Bit, IsThereBriefingSession),
                    SQL.SQLParameter("IsBriefingSessionCompulsory", SqlDbType.Bit, IsBriefingSessionCompulsory),
                    SQL.SQLParameter("BriefingSessionDateTime", SqlDbType.DateTime, BriefingSessionDateTime),
                    SQL.SQLParameter("BriefingSessionVenueLink", SqlDbType.VarChar, BriefingSessionVenueLink),
                    SQL.SQLParameter("ResendInvitationCounter", SqlDbType.Int, ResendInvitationCounter),
                    SQL.SQLParameter("ResendInvitationFirstDateTime", SqlDbType.DateTime, ResendInvitationFirstDateTime),
                    SQL.SQLParameter("ResendInvitationLastDateTime", SqlDbType.DateTime, ResendInvitationLastDateTime),
                    SQL.SQLParameter("ResendInvitationCreatedFirstByUserID", SqlDbType.Int, ResendInvitationCreatedFirstByUserID),
                    SQL.SQLParameter("ResendInvitationCreatedLastByUserID", SqlDbType.Int, ResendInvitationCreatedLastByUserID),
                    SQL.SQLParameter("RFQLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQLogIDOut"].Value != DBNull.Value)
                        {
                            RFQLogID = (int)sqlManager.CurrentCommand.Parameters["RFQLogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQLog.InsertUpdateRFQLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQLog
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQLog", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQLogID", SqlDbType.Int, RFQLogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQLog.DeleteRFQLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}