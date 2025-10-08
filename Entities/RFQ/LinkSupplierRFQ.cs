using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSupplierRFQ : EntityBase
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
        public bool Viewed { get; set; }
        public DateTime DateEmailSentOnOpen { get; set; }
        public DateTime DateEmailSentOnClose { get; set; }
        public DateTime DateEmailSentOnCancel { get; set; }
        public int ReasonForNoResponseID { get; set; }
        public bool RespondToThisRFQ { get; set; }
        public string ReasonForNotResponding { get; set; }
        public bool Awarded { get; set; }
        public DateTime DateEmailSentOnAwarded { get; set; }
        public DateTime DateEmailSentOnNotAwarded { get; set; }
        public bool ResponseReceived { get; set; }
        public Decimal PriceQuoted { get; set; }
        public bool UnInvited { get; set; }
        public string UnInvitedMotivationReason { get; set; }
        public int MDRFQRemoveSupplierMotivationID { get; set; }
        public bool Handpicked { get; set; }
        public int MDRFQIncludeSupplierMotivationID { get; set; }
        public int MDRFQItemDetailQuotationStatusID { get; set; }
        
        #endregion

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
                    Viewed = dt.GetDataCellValue(0, "Viewed").ToBoolean();
                    DateEmailSentOnOpen = dt.GetDataCellValue(0, "DateEmailSentOnOpen").ToDateTime();
                    DateEmailSentOnClose = dt.GetDataCellValue(0, "DateEmailSentOnClose").ToDateTime();
                    DateEmailSentOnCancel = dt.GetDataCellValue(0, "DateEmailSentOnCancel").ToDateTime();
                    ReasonForNoResponseID = dt.GetDataCellValue(0, "ReasonForNoResponseID").ToInt32();
                    RespondToThisRFQ = dt.GetDataCellValue(0, "RespondToThisRFQ").ToBoolean();
                    ReasonForNotResponding = dt.GetDataCellValue(0, "ReasonForNotResponding");
                    Awarded = dt.GetDataCellValue(0, "Awarded").ToBoolean();
                    DateEmailSentOnAwarded = dt.GetDataCellValue(0, "DateEmailSentOnAwarded").ToDateTime();
                    DateEmailSentOnNotAwarded = dt.GetDataCellValue(0, "DateEmailSentOnNotAwarded").ToDateTime();
                    ResponseReceived = dt.GetDataCellValue(0, "ResponseReceived").ToBoolean();
                    PriceQuoted = Convert.ToDecimal(dt.GetDataCellValue(0, "PriceQuoted"));
                    UnInvited = dt.GetDataCellValue(0, "UnInvited").ToBoolean();
                    UnInvitedMotivationReason = dt.GetDataCellValue(0, "UnInvitedMotivationReason");
                    MDRFQRemoveSupplierMotivationID = dt.GetDataCellValue(0, "MDRFQRemoveSupplierMotivationID").ToInt32();
                    Handpicked = dt.GetDataCellValue(0, "Handpicked").ToBoolean();
                    MDRFQIncludeSupplierMotivationID = dt.GetDataCellValue(0, "MDRFQIncludeSupplierMotivationID").ToInt32();
                    MDRFQItemDetailQuotationStatusID = dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID").ToInt32();
                    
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
        public List<LinkSupplierRFQ> GetListSearch(string searchValue)
        {
            List<LinkSupplierRFQ> list = new List<LinkSupplierRFQ>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQ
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
                                Viewed = d.Field<bool>("Viewed"),
                                DateEmailSentOnOpen = d.Field<DateTime>("DateEmailSentOnOpen"),
                                DateEmailSentOnClose = d.Field<DateTime>("DateEmailSentOnClose"),
                                DateEmailSentOnCancel = d.Field<DateTime>("DateEmailSentOnCancel"),
                                ReasonForNoResponseID = d.Field<int>("ReasonForNoResponseID"),
                                RespondToThisRFQ = d.Field<bool>("RespondToThisRFQ"),
                                ReasonForNotResponding = d.Field<string>("ReasonForNotResponding"),
                                Awarded = d.Field<bool>("Awarded"),
                                DateEmailSentOnAwarded = d.Field<DateTime>("DateEmailSentOnAwarded"),
                                DateEmailSentOnNotAwarded = d.Field<DateTime>("DateEmailSentOnNotAwarded"),
                                ResponseReceived = d.Field<bool>("ResponseReceived"),
                                PriceQuoted = d.Field<Decimal>("PriceQuoted"),
                                UnInvited = d.Field<bool>("UnInvited"),
                                UnInvitedMotivationReason = d.Field<string>("UnInvitedMotivationReason"),
                                MDRFQRemoveSupplierMotivationID = d.Field<int>("MDRFQRemoveSupplierMotivationID"),
                                Handpicked = d.Field<bool>("Handpicked"),
                                MDRFQIncludeSupplierMotivationID = d.Field<int>("MDRFQIncludeSupplierMotivationID"),
                                MDRFQItemDetailQuotationStatusID = d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                
                            }).ToList<LinkSupplierRFQ>();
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
                    SQL.SQLParameter("RowNumber", SqlDbType.BigInt, RowNumber),
                    SQL.SQLParameter("SearchDateTime", SqlDbType.DateTime, SearchDateTime),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Viewed", SqlDbType.Bit, Viewed),
                    SQL.SQLParameter("DateEmailSentOnOpen", SqlDbType.DateTime, DateEmailSentOnOpen),
                    SQL.SQLParameter("DateEmailSentOnClose", SqlDbType.DateTime, DateEmailSentOnClose),
                    SQL.SQLParameter("DateEmailSentOnCancel", SqlDbType.DateTime, DateEmailSentOnCancel),
                    SQL.SQLParameter("ReasonForNoResponseID", SqlDbType.Int, ReasonForNoResponseID),
                    SQL.SQLParameter("RespondToThisRFQ", SqlDbType.Bit, RespondToThisRFQ),
                    SQL.SQLParameter("ReasonForNotResponding", SqlDbType.VarChar, ReasonForNotResponding),
                    SQL.SQLParameter("Awarded", SqlDbType.Bit, Awarded),
                    SQL.SQLParameter("DateEmailSentOnAwarded", SqlDbType.DateTime, DateEmailSentOnAwarded),
                    SQL.SQLParameter("DateEmailSentOnNotAwarded", SqlDbType.DateTime, DateEmailSentOnNotAwarded),
                    SQL.SQLParameter("ResponseReceived", SqlDbType.Bit, ResponseReceived),
                    SQL.SQLParameter("PriceQuoted", SqlDbType.Decimal, PriceQuoted),
                    SQL.SQLParameter("UnInvited", SqlDbType.Bit, UnInvited),
                    SQL.SQLParameter("UnInvitedMotivationReason", SqlDbType.Text, UnInvitedMotivationReason),
                    SQL.SQLParameter("MDRFQRemoveSupplierMotivationID", SqlDbType.Int, MDRFQRemoveSupplierMotivationID),
                    SQL.SQLParameter("Handpicked", SqlDbType.Bit, Handpicked),
                    SQL.SQLParameter("MDRFQIncludeSupplierMotivationID", SqlDbType.Int, MDRFQIncludeSupplierMotivationID),
                    SQL.SQLParameter("MDRFQItemDetailQuotationStatusID", SqlDbType.Int, MDRFQItemDetailQuotationStatusID),
                    SQL.SQLParameter("LinkSupplierRFQIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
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
    }
}