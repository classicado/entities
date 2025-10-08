using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQEvaluation : EntityBase
    {
        #region Properties

        public int RFQAwardingFileID { get; set; }
        public int OOSPublisherID { get; set; }
        public int RFQID { get; set; }
        public string OOsRFQCode { get; set; }
        public Guid CSDRFQCode { get; set; }
        public string Title { get; set; }
        public int RFQDistributorUserID { get; set; }
        public string GeneralInformation { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime ClosingDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        public string EnquiryEmail { get; set; }
        public int MDRFQStatusID { get; set; }
        public int MDRFQCancellationReasonID { get; set; }
        public DateTime ValidityDate { get; set; }
        public DateTime AwardDate { get; set; }
        public bool SendNotification { get; set; }
        public int AuthorisedBy { get; set; }
        public DateTime AuthorisedDate { get; set; }
        public int MDRFQItemDetailQuotationStatusID { get; set; }
        public int PreferentialPointsID { get; set; }
        public bool IndirectPossibleCollusionChecked { get; set; }
        public DateTime IndirectPossibleCollusionLastCheckedDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQEvaluation
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQAwardingFileID = dt.GetDataCellValue(0, "RFQAwardingFileID").ToInt32();
                    OOSPublisherID = dt.GetDataCellValue(0, "OOSPublisherID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    OOsRFQCode = dt.GetDataCellValue(0, "OOsRFQCode");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    Title = dt.GetDataCellValue(0, "Title");
                    RFQDistributorUserID = dt.GetDataCellValue(0, "RFQDistributorUserID").ToInt32();
                    GeneralInformation = dt.GetDataCellValue(0, "GeneralInformation");
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    ClosingDate = dt.GetDataCellValue(0, "ClosingDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    EnquiryEmail = dt.GetDataCellValue(0, "EnquiryEmail");
                    MDRFQStatusID = dt.GetDataCellValue(0, "MDRFQStatusID").ToInt32();
                    MDRFQCancellationReasonID = dt.GetDataCellValue(0, "MDRFQCancellationReasonID").ToInt32();
                    ValidityDate = dt.GetDataCellValue(0, "ValidityDate").ToDateTime();
                    AwardDate = dt.GetDataCellValue(0, "AwardDate").ToDateTime();
                    SendNotification = dt.GetDataCellValue(0, "SendNotification").ToBoolean();
                    AuthorisedBy = dt.GetDataCellValue(0, "AuthorisedBy").ToInt32();
                    AuthorisedDate = dt.GetDataCellValue(0, "AuthorisedDate").ToDateTime();
                    MDRFQItemDetailQuotationStatusID = dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID").ToInt32();
                    PreferentialPointsID = dt.GetDataCellValue(0, "PreferentialPointsID").ToInt32();
                    IndirectPossibleCollusionChecked = dt.GetDataCellValue(0, "IndirectPossibleCollusionChecked").ToBoolean();
                    IndirectPossibleCollusionLastCheckedDate = dt.GetDataCellValue(0, "IndirectPossibleCollusionLastCheckedDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluation.SelectRFQEvaluationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQEvaluation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQEvaluation> GetListSearch(string searchValue)
        {
            List<RFQEvaluation> list = new List<RFQEvaluation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQEvaluationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQEvaluation
                            {
                                RFQAwardingFileID = d.Field<int>("RFQAwardingFileID"),
                                OOSPublisherID = d.Field<int>("OOSPublisherID"),
                                RFQID = d.Field<int>("RFQID"),
                                OOsRFQCode = d.Field<string>("OOsRFQCode"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                Title = d.Field<string>("Title"),
                                RFQDistributorUserID = d.Field<int>("RFQDistributorUserID"),
                                GeneralInformation = d.Field<string>("GeneralInformation"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                ClosingDate = d.Field<DateTime>("ClosingDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                EnquiryEmail = d.Field<string>("EnquiryEmail"),
                                MDRFQStatusID = d.Field<int>("MDRFQStatusID"),
                                MDRFQCancellationReasonID = d.Field<int>("MDRFQCancellationReasonID"),
                                ValidityDate = d.Field<DateTime>("ValidityDate"),
                                AwardDate = d.Field<DateTime>("AwardDate"),
                                SendNotification = d.Field<bool>("SendNotification"),
                                AuthorisedBy = d.Field<int>("AuthorisedBy"),
                                AuthorisedDate = d.Field<DateTime>("AuthorisedDate"),
                                MDRFQItemDetailQuotationStatusID = d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                PreferentialPointsID = d.Field<int>("PreferentialPointsID"),
                                IndirectPossibleCollusionChecked = d.Field<bool>("IndirectPossibleCollusionChecked"),
                                IndirectPossibleCollusionLastCheckedDate = d.Field<DateTime>("IndirectPossibleCollusionLastCheckedDate"),
                                
                            }).ToList<RFQEvaluation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluation.SelectRFQEvaluationListSearch");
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
        /// Inserts or updates the specified RFQEvaluation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQEvaluation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID),
                    SQL.SQLParameter("OOSPublisherID", SqlDbType.Int, OOSPublisherID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("OOsRFQCode", SqlDbType.VarChar, OOsRFQCode),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("Title", SqlDbType.VarChar, Title),
                    SQL.SQLParameter("RFQDistributorUserID", SqlDbType.Int, RFQDistributorUserID),
                    SQL.SQLParameter("GeneralInformation", SqlDbType.VarChar, GeneralInformation),
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, StartDate),
                    SQL.SQLParameter("ClosingDate", SqlDbType.DateTime, ClosingDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("EnquiryEmail", SqlDbType.VarChar, EnquiryEmail),
                    SQL.SQLParameter("MDRFQStatusID", SqlDbType.Int, MDRFQStatusID),
                    SQL.SQLParameter("MDRFQCancellationReasonID", SqlDbType.Int, MDRFQCancellationReasonID),
                    SQL.SQLParameter("ValidityDate", SqlDbType.DateTime, ValidityDate),
                    SQL.SQLParameter("AwardDate", SqlDbType.DateTime, AwardDate),
                    SQL.SQLParameter("SendNotification", SqlDbType.Bit, SendNotification),
                    SQL.SQLParameter("AuthorisedBy", SqlDbType.Int, AuthorisedBy),
                    SQL.SQLParameter("AuthorisedDate", SqlDbType.DateTime, AuthorisedDate),
                    SQL.SQLParameter("MDRFQItemDetailQuotationStatusID", SqlDbType.Int, MDRFQItemDetailQuotationStatusID),
                    SQL.SQLParameter("PreferentialPointsID", SqlDbType.Int, PreferentialPointsID),
                    SQL.SQLParameter("IndirectPossibleCollusionChecked", SqlDbType.Bit, IndirectPossibleCollusionChecked),
                    SQL.SQLParameter("IndirectPossibleCollusionLastCheckedDate", SqlDbType.DateTime, IndirectPossibleCollusionLastCheckedDate),
                    SQL.SQLParameter("RFQAwardingFileIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQAwardingFileIDOut"].Value != DBNull.Value)
                        {
                            RFQAwardingFileID = (int)sqlManager.CurrentCommand.Parameters["RFQAwardingFileIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluation.InsertUpdateRFQEvaluation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQEvaluation
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQEvaluation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQAwardingFileID", SqlDbType.Int, RFQAwardingFileID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQEvaluation.DeleteRFQEvaluation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}