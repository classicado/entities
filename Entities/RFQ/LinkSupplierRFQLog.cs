using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSupplierRFQLog : EntityBase
    {
        #region Properties

        public int LinkSupplierRFQLogID { get; set; }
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
        public bool Awarded { get; set; }
        public Decimal PriceQuoted { get; set; }
        public bool RFQAwarded { get; set; }
        public bool RespondToThisRFQ { get; set; }
        public bool Viewed { get; set; }
        public int ReasonForNoResponseID { get; set; }
        public bool ResponseReceived { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkSupplierRFQLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQLogID", SqlDbType.Int, LinkSupplierRFQLogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LinkSupplierRFQLogID = dt.GetDataCellValue(0, "LinkSupplierRFQLogID").ToInt32();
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
                    Awarded = dt.GetDataCellValue(0, "Awarded").ToBoolean();
                    PriceQuoted = Convert.ToDecimal(dt.GetDataCellValue(0, "PriceQuoted"));
                    RFQAwarded = dt.GetDataCellValue(0, "RFQAwarded").ToBoolean();
                    RespondToThisRFQ = dt.GetDataCellValue(0, "RespondToThisRFQ").ToBoolean();
                    Viewed = dt.GetDataCellValue(0, "Viewed").ToBoolean();
                    ReasonForNoResponseID = dt.GetDataCellValue(0, "ReasonForNoResponseID").ToInt32();
                    ResponseReceived = dt.GetDataCellValue(0, "ResponseReceived").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQLog.SelectLinkSupplierRFQLogDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkSupplierRFQLog for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkSupplierRFQLog> GetListSearch(string searchValue)
        {
            List<LinkSupplierRFQLog> list = new List<LinkSupplierRFQLog>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSupplierRFQLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkSupplierRFQLog
                            {
                                LinkSupplierRFQLogID = d.Field<int>("LinkSupplierRFQLogID"),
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
                                Awarded = d.Field<bool>("Awarded"),
                                PriceQuoted = d.Field<Decimal>("PriceQuoted"),
                                RFQAwarded = d.Field<bool>("RFQAwarded"),
                                RespondToThisRFQ = d.Field<bool>("RespondToThisRFQ"),
                                Viewed = d.Field<bool>("Viewed"),
                                ReasonForNoResponseID = d.Field<int>("ReasonForNoResponseID"),
                                ResponseReceived = d.Field<bool>("ResponseReceived"),
                                
                            }).ToList<LinkSupplierRFQLog>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQLog.SelectLinkSupplierRFQLogListSearch");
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
        /// Inserts or updates the specified LinkSupplierRFQLog
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkSupplierRFQLog", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkSupplierRFQLogID", SqlDbType.Int, LinkSupplierRFQLogID),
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
                    SQL.SQLParameter("Awarded", SqlDbType.Bit, Awarded),
                    SQL.SQLParameter("PriceQuoted", SqlDbType.Decimal, PriceQuoted),
                    SQL.SQLParameter("RFQAwarded", SqlDbType.Bit, RFQAwarded),
                    SQL.SQLParameter("RespondToThisRFQ", SqlDbType.Bit, RespondToThisRFQ),
                    SQL.SQLParameter("Viewed", SqlDbType.Bit, Viewed),
                    SQL.SQLParameter("ReasonForNoResponseID", SqlDbType.Int, ReasonForNoResponseID),
                    SQL.SQLParameter("ResponseReceived", SqlDbType.Bit, ResponseReceived),
                    SQL.SQLParameter("LinkSupplierRFQLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LinkSupplierRFQLogIDOut"].Value != DBNull.Value)
                        {
                            LinkSupplierRFQLogID = (int)sqlManager.CurrentCommand.Parameters["LinkSupplierRFQLogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQLog.InsertUpdateLinkSupplierRFQLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkSupplierRFQLog
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkSupplierRFQLog", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkSupplierRFQLogID", SqlDbType.Int, LinkSupplierRFQLogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkSupplierRFQLog.DeleteLinkSupplierRFQLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}