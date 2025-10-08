using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierContact : EntityBase
    {
        #region Properties

        public int RequestID;
        public int ContactID { get; set; }
        public int SupplierIdentificationID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int MasterContactID { get; set; }
        public int RequestContactID { get; set; }
        public bool IsPreferred { get; set; }
        public bool IsPrivate { get; set; }
        public bool IsActive { get; set; }
        public string RequestState { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string Department { get; set; }
        public string EmailAddress { get; set; }
        public string TelephoneNumber { get; set; }
        public string CellphoneNumber { get; set; }
        public string FaxNumber { get; set; }
        public bool PreferEmail { get; set; }
        public bool PreferCellphone { get; set; }
        public bool PreferTelephone { get; set; }
        public bool PreferFax { get; set; }
        public bool PreferSMS { get; set; }
        public bool PreferPostal { get; set; }
        public string TollFreeNumber { get; set; }
        public string WebsiteAddress { get; set; }
        public int ContactTypeId { get; set; }
        public List<int> ContactTypeIds { get; set; }
        public string ContactType { get; set; }
        public string commaSeparatedContactTypeId { get; set; }
        public bool CSDUser { get; set; }
        public bool IsContactActive { get; set; }
        public int IDTypeID { get; set; }
        public string IDType { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public string CreatedBy { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int UserID { get; set; }
        public bool CanDelete { get; set; }
        public bool RequestRemoved { get; set; }
        public string EditUser { get; set; }
        public bool RecordExists { get; set; }
        public bool HasGenericType { get; set; }
        public string FundingPartnerLegalName { get; set; }
        public List<ContactTypes> ContactTypesList { get; set; }
        public DateTime SubmitDate { get; set; }
        public bool IsLinkedFundingBankAccount { get; set; }
        public string FundingPartnerOTP { get; set; }

        #endregion

        public SupplierContact()
        {

        }

        public SupplierContact(int requestContactID, int masterContactID)
        {
            RequestContactID = requestContactID;
            MasterContactID = masterContactID;
            GetDetails();
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestContact
        /// </summary>
        /// <returns></returns>
        public void GetDetails(string type = null)
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID)
                });


                if (dt.Rows.Count <= 0) return;

                var recordToUse = 0;

                if (dt.Rows.Count > 1)
                {
                    recordToUse = RequestContactID > 0 ? 0 : 1;
                }

                RecordExists = true;

                ContactID = dt.GetDataCellValue(recordToUse, "ContactID").ToInt32();
                MasterContactID = dt.GetDataCellValue(recordToUse, "MasterContactID").ToInt32();
                RequestContactID = dt.GetDataCellValue(recordToUse, "RequestContactID").ToInt32();
                IsPreferred = dt.GetDataCellValue(recordToUse, "IsPreferred").ToBoolean();
                IsPrivate = dt.GetDataCellValue(recordToUse, "IsPrivate").ToBoolean();
                Name = dt.GetDataCellValue(recordToUse, "Name");
                Surname = dt.GetDataCellValue(recordToUse, "Surname");               
                EmailAddress = dt.GetDataCellValue(recordToUse, "EmailAddress");
                TelephoneNumber = dt.GetDataCellValue(recordToUse, "TelephoneNumber");
                CellphoneNumber = dt.GetDataCellValue(recordToUse, "CellphoneNumber");
                FaxNumber = dt.GetDataCellValue(recordToUse, "FaxNumber");
                ContactType = dt.GetDataCellValue(recordToUse, "ContactType");
                IDTypeID = dt.GetDataCellValue(recordToUse, "IDTypeID").ToInt32();
                IDType = dt.GetDataCellValue(recordToUse, "IDType");
                SAIDNumber = dt.GetDataCellValue(recordToUse, "SAIDNumber");
                ForeignIDNumber = dt.GetDataCellValue(recordToUse, "ForeignIDNumber");
                ForeignPassportNumber = dt.GetDataCellValue(recordToUse, "ForeignPassportNumber");
                WorkPermitNumber = dt.GetDataCellValue(recordToUse, "WorkPermit");
                PreferEmail = dt.GetDataCellValue(recordToUse, "PreferEmail").ToBoolean();
                PreferCellphone = dt.GetDataCellValue(recordToUse, "PreferCellphone").ToBoolean();
                PreferTelephone = dt.GetDataCellValue(recordToUse, "PreferTelephone").ToBoolean();
                PreferFax = dt.GetDataCellValue(recordToUse, "PreferFax").ToBoolean();
                PreferSMS = dt.GetDataCellValue(recordToUse, "PreferSMS").ToBoolean();
                PreferPostal = dt.GetDataCellValue(recordToUse, "PreferPostal").ToBoolean();
                IsActive = dt.GetDataCellValue(recordToUse, "IsActive").ToBoolean();
                TollFreeNumber = dt.GetDataCellValue(recordToUse, "TollFreeNumber");
                WebsiteAddress = dt.GetDataCellValue(recordToUse, "WebsiteAddress");
                CreatedUserID = dt.GetDataCellValue(recordToUse, "CreatedUserID").ToInt32();
                CreatedDate = dt.GetDataCellValue(recordToUse, "CreatedDate").ToDateTime();
                CreatedBy = dt.GetDataCellValue(recordToUse, "CreatedBy");
                EditUserID = dt.GetDataCellValue(recordToUse, "EditUserID").ToInt32();
                EditUser = dt.GetDataCellValue(recordToUse, "EditUser");
                EditDate = dt.GetDataCellValue(recordToUse, "EditDate").ToDateTime();
                RequestState = dt.GetDataCellValue(recordToUse, "RequestState");
                RequestID = dt.GetDataCellValue(recordToUse, "RequestID").ToInt32();
                CSDUser = dt.GetDataCellValue(recordToUse, "CSDUser").ToBoolean();
                UserID = dt.GetDataCellValue(recordToUse, "UserID").ToInt32();
                FundingPartnerLegalName = dt.GetDataCellValue(recordToUse, "FundingPartnerLegalName");
                FundingPartnerOTP = dt.GetDataCellValue(recordToUse, "FundingPartnerOTP");
                SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetRequestContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetPreferredContact(int supplierIdentifcationID, string recordType = "Request")
        {
            RecordExists = false;
            try
            {
                var storedProc = (recordType == "Master") ? "GetPreferredMasterContact" : "GetPreferredRequestContact";

                DataTable dt = sqlManager.ExcecuteDataTable(storedProc, CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierIdentificationID", SqlDbType.Int, supplierIdentifcationID)
                });

                if (dt.Rows.Count <= 0) return;

                RecordExists = true;
                ContactID = dt.GetDataCellValue(0, "ContactID").ToInt32();
                MasterContactID = dt.GetDataCellValue(0, "MasterContactID").ToInt32();
                RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
                IsPreferred = dt.GetDataCellValue(0, "IsPreferred").ToBoolean();
                Name = dt.GetDataCellValue(0, "Name");
                Surname = dt.GetDataCellValue(0, "Surname");
                EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                IDType = dt.GetDataCellValue(0, "IDType");
                SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermit");
                PreferEmail = dt.GetDataCellValue(0, "PreferEmail").ToBoolean();
                PreferCellphone = dt.GetDataCellValue(0, "PreferCellphone").ToBoolean();
                PreferTelephone = dt.GetDataCellValue(0, "PreferTelephone").ToBoolean();
                PreferFax = dt.GetDataCellValue(0, "PreferFax").ToBoolean();
                PreferSMS = dt.GetDataCellValue(0, "PreferSMS").ToBoolean();
                PreferPostal = dt.GetDataCellValue(0, "PreferPostal").ToBoolean();
                TollFreeNumber = dt.GetDataCellValue(0, "TollFreeNumber");
                WebsiteAddress = dt.GetDataCellValue(0, "WebsiteAddress");
                CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                CreatedBy = dt.GetDataCellValue(0, "CreatedBy");
                EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                RequestState = dt.GetDataCellValue(0, "RequestState");
                RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                CSDUser = dt.GetDataCellValue(0, "CSDUser").ToBoolean();
                UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                FundingPartnerLegalName = dt.GetDataCellValue(0, "FundingPartnerLegalName");
                commaSeparatedContactTypeId = dt.GetDataCellValue(0, "commaSeparatedContactTypeId");
                SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetPreferredContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierContact for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierContact> GetListSearch(string searchValue)
        {
            List<SupplierContact> list = new List<SupplierContact>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetContactListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierContact
                            {
                                ContactID = d.Field<int>("ContactID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                TelephoneNumber = d.Field<string>("TelephoneNumber"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                FaxNumber = d.Field<string>("FaxNumber"),
                                PreferEmail = d.Field<bool>("PreferEmail"),
                                PreferCellphone = d.Field<bool>("PreferCellphone"),
                                PreferTelephone = d.Field<bool>("PreferTelephone"),
                                PreferFax = d.Field<bool>("PreferFax"),
                                PreferSMS = d.Field<bool>("PreferSMS"),
                                PreferPostal = d.Field<bool>("PreferPostal"),
                                TollFreeNumber = d.Field<string>("TollFreeNumber"),
                                WebsiteAddress = d.Field<string>("WebsiteAddress"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermit"),
                                UserID = d.Field<int>("UserID"),
                                CSDUser = d.Field<bool>("CSDUser"),
                                commaSeparatedContactTypeId = d.Field<string>("commaSeparatedContactTypeId"),
                            }).ToList<SupplierContact>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all Contacts linked to a supplier
        /// </summary>
        /// <param name="searchValue">The Supplier ID</param>
        /// <returns>A list of SupplierContact objects are returned</returns>
        public List<SupplierContact> GetSupplierContactList(int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            var list = new List<SupplierContact>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetContactList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID)
                });
            
                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierContact
                            {
                                ContactID = d.Field<int>("ContactID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                RequestContactID = d.Field<int>("RequestContactID"),
                                SupplierIdentificationID = d.Field<int>("SupplierIdentificationID"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                IsActive = d.Field<bool>("IsActive"),
                                RequestState = d.Field<string>("RequestState"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                ContactType = d.Field<string>("ContactType"),
                                commaSeparatedContactTypeId = d.Field<string>("commaSeparatedContactTypeId"),
                                RequestSupplierIdentificationID = requestSupplierIdentificationID,
                                MasterSupplierIdentificationID = masterSupplierIdentificationID,
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                IDType = d.Field<string>("IDType"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermit"),
                                UserID = d.Field<int>("LinkedUserID"),
                                EditUserID = d.Field<int>("EditUserID"),
                                CanDelete = d.Field<bool>("CanDelete"),
                                RequestID = d.Field<int>("RequestID"),
                                CSDUser = d.Field<bool>("CSDUser"),
                                //result.Add((sqlreader.IsDBNull(0) ? "" : dr.GetValue(0).ToString())
                                FundingPartnerOTP =  (String.IsNullOrEmpty(d.Field<int?>("FundingPartnerOTP").ToString())) ? "" : d.Field<int?>("FundingPartnerOTP").ToString(),
                                EditDate = d.Field<DateTime>("EditDate"),                                
                            }).ToList<SupplierContact>();
                    for(int i = 0; i < list.Count; i++)
                    {
                        FundingPartnerOTP = list[0].FundingPartnerOTP;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Get a list of all a contact types associated with a Contact
        /// </summary>
        /// <param name="searchValue"></param>
        /// <returns>A list of ContactTypes objects are returned</returns>
        public List<ContactTypes> GetContactLinkedContactTypes()
        {
            var list = new List<ContactTypes>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetLinkedContactType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID)

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ContactTypes
                            {
                                ContactTypeId = d.Field<int>("ContactTypeId"),
                                ContactType = d.Field<string>("ContactType"),
                            }).ToList<ContactTypes>();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactLinkedContactTypes");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MasterSupplierContactDetail> GetMasterSupplierDetailsContact(string supplierNumber)
        {
            var list = new List<MasterSupplierContactDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetMasterContactDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierContactDetail
                            {
                                ContactID = d.Field<int>("MasterContactID"),
                                ContactTypeCode = d.Field<string>("ContactTypeCode"),
                                ContactTypeName = d.Field<string>("ContactTypeName"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                IdentificationTypeCode = d.Field<string>("IdentificationTypeCode"),
                                IdentificationTypeName = d.Field<string>("IdentificationTypeName"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermit = d.Field<string>("WorkPermit"),
                                PreferCellphone = d.Field<bool>("PreferCellphone"),
                                PreferEmail = d.Field<bool>("PreferEmail"),
                                PreferFax = d.Field<bool>("PreferFax"),
                                PreferPostal = d.Field<bool>("PreferPostal"),
                                PreferSMS = d.Field<bool>("PreferSMS"),
                                PreferTelephone = d.Field<bool>("PreferTelephone"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                FaxNumber = d.Field<string>("FaxNumber"),
                                TelephoneNumber = d.Field<string>("TelephoneNumber"),
                                CSDUser = d.Field<bool>("CSDUser"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MasterSupplierContactDetailV2> GetMasterSupplierDetailsContactV2(string supplierNumber)
        {
            var list = new List<MasterSupplierContactDetailV2>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("OOSGetMasterContactDetailsBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierContactDetailV2
                            {
                                ContactID = d.Field<int>("ContactID"),
                                //ContactTypeCode = d.Field<string>("ContactTypeCode"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                IdentificationTypeCode = d.Field<string>("IdentificationTypeCode"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermit"),
                                PreferCellphone = d.Field<bool>("PreferCellphone"),
                                PreferEmail = d.Field<bool>("PreferEmail"),
                                PreferFax = d.Field<bool>("PreferFax"),
                                PreferPostal = d.Field<bool>("PreferPostal"),
                                PreferSMS = d.Field<bool>("PreferSMS"),
                                PreferTelephone = d.Field<bool>("PreferTelephone"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                FaxNumber = d.Field<string>("FaxNumber"),
                                TelephoneNumber = d.Field<string>("TelephoneNumber"),
                                TollFreeNumber = d.Field<string>("TollFreeNumber"),
                                WebsiteAddress = d.Field<string>("WebsiteAddress"),
                                FundingPartnerLegalName = d.Field<string>("FundingPartnerLegalName"),
                                CSDUser = d.Field<bool>("CSDUser"),
                                IsActive = d.Field<bool>("IsActive"),
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<ContactRequestDetail> GetContactRequestDetailRecords()
        {
            var list = new List<ContactRequestDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetContactRequestDetailRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ContactRequestDetail
                            {
                                RequestID = RequestID,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestContactID = d.Field<int>("RequestContactID"),
                                SubsetState = d.Field<int>("SubsetState")
                            }).ToList<ContactRequestDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public bool DuplicateCheck()
        {
            var result = false;

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("SupplierContactDuplicateSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("HasGenericType", SqlDbType.VarChar, HasGenericType),
                     
                });

                if (dt.Rows.Count > 0)
                {
                    result = true;
                }
               
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return result;
        }
        public bool DuplicateEmailFundingCheck()
        {
            var result = false;

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("SupplierEmailFundingContactDuplicateSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("IsLinkedFundingBankAccount", SqlDbType.VarChar, IsLinkedFundingBankAccount),

                });

                if (dt.Rows.Count > 0)
                {
                    result = true;
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return result;
        }
        public bool DuplicateCellFundingCheck()
        {
            var result = false;

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("SupplierCellFundingContactDuplicateSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("IsLinkedFundingBankAccount", SqlDbType.VarChar, IsLinkedFundingBankAccount),

                });

                if (dt.Rows.Count > 0)
                {
                    result = true;
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetContactRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return result;
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SupplierContact
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestContact", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("IsPrivate", SqlDbType.Bit, IsPrivate),
                    SQL.SQLParameter("CSDUser", SqlDbType.Bit, CSDUser),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("ContactTypeID", SqlDbType.VarChar, ContactTypeId),
                    SQL.SQLParameter("IDTypeID", SqlDbType.VarChar, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermit", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress.ToLower()),
                    SQL.SQLParameter("TelephoneNumber", SqlDbType.VarChar, TelephoneNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("FaxNumber", SqlDbType.VarChar, FaxNumber),
                    SQL.SQLParameter("PreferEmail", SqlDbType.Int, PreferEmail),
                    SQL.SQLParameter("PreferCellphone", SqlDbType.Int, PreferCellphone),
                    SQL.SQLParameter("PreferTelephone", SqlDbType.Int, PreferTelephone),
                    SQL.SQLParameter("PreferSMS", SqlDbType.Int, PreferSMS),
                    SQL.SQLParameter("PreferFax", SqlDbType.Int, PreferFax),
                    SQL.SQLParameter("PreferPostal", SqlDbType.Int, PreferPostal),
                    SQL.SQLParameter("TollFreeNumber", SqlDbType.VarChar, TollFreeNumber),
                    SQL.SQLParameter("WebsiteAddress", SqlDbType.VarChar, WebsiteAddress),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("FundingPartnerLegalName", SqlDbType.VarChar, FundingPartnerLegalName),
                   // SQL.SQLParameter("FundingPartnerOTP", SqlDbType.VarChar, FundingPartnerOTP),
                    SQL.SQLParameter("RequestContactIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestContactIDOut"].Value != DBNull.Value)
                    {
                        ContactID = (int)sqlManager.CurrentCommand.Parameters["RequestContactIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.AddUpdateRequestContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddMasterContact()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterContact", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("IsPrivate", SqlDbType.Bit, IsPrivate),
                    SQL.SQLParameter("CSDUser", SqlDbType.Bit, CSDUser),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("ContactTypeID", SqlDbType.VarChar, ContactTypeId),
                    SQL.SQLParameter("IDTypeID", SqlDbType.VarChar, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermit", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("TelephoneNumber", SqlDbType.VarChar, TelephoneNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("FaxNumber", SqlDbType.VarChar, FaxNumber),
                    SQL.SQLParameter("PreferEmail", SqlDbType.Int, PreferEmail),
                    SQL.SQLParameter("PreferCellphone", SqlDbType.Int, PreferCellphone),
                    SQL.SQLParameter("PreferTelephone", SqlDbType.Int, PreferTelephone),
                    SQL.SQLParameter("PreferSMS", SqlDbType.Int, PreferSMS),
                    SQL.SQLParameter("PreferFax", SqlDbType.Int, PreferFax),
                    SQL.SQLParameter("PreferPostal", SqlDbType.Int, PreferPostal),
                    SQL.SQLParameter("TollFreeNumber", SqlDbType.VarChar, TollFreeNumber),
                    SQL.SQLParameter("WebsiteAddress", SqlDbType.VarChar, WebsiteAddress),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("FundingPartnerLegalName", SqlDbType.VarChar, FundingPartnerLegalName),
                    SQL.SQLParameter("MasterContactIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value != DBNull.Value)
                    {
                        ContactID = (int)sqlManager.CurrentCommand.Parameters["MasterContactIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.AddUpdateRequestContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SupplierContact
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestContact", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("RequestRemoved", SqlDbType.Bit, 1, ParameterDirection.Output)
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.DeleteRequestContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
