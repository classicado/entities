using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class ContactDetails : EntityBase
    {
        #region Properties
        public int ContactDetailsID { get; set; }
        public int UserID { get; set; }
        public int RequestContactID { get; set; }
        public string Email { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string TelephoneNumber { get; set; }
        public string CellphoneNumber { get; set; }
        public string FaxNumber { get; set; }
        public string TollFreeNumber { get; set; }
        public string WebsiteAddress { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreateDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int IDTypeID { get; set; }
        public string IDType { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermit { get; set; }
        public User UserObj { get; set; }
        public bool UserExists { get; set; }
        public bool DupEmail { get; set; }
        public bool DupSAID { get; set; }
        public bool DupFID { get; set; }
        public bool DupFPass { get; set; }
        public bool DupCell { get; set; }
        public bool IsActive { get; set; }
        public string UserRoles { get; set; }
        public bool RecordExsists { get; set; }
        public int UIOosUserRolesCount { get; set; }
        public bool UserHasRole { get; set; }
        public bool IsUserSupplerLink { get; set; }
        public string WorkflowGroupNames { get; set; }

        public ContactDetails()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);

            UserObj = new User();
        }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedContactDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByUser()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetContactDetailsDetailsByUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    ContactDetailsID = dt.GetDataCellValue(0, "ContactDetailsID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                    TollFreeNumber = dt.GetDataCellValue(0, "TollFreeNumber");
                    WebsiteAddress = dt.GetDataCellValue(0, "WebsiteAddress");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermit = dt.GetDataCellValue(0, "WorkPermit");
                    UIOosUserRolesCount = dt.GetDataCellValue(0, "UIOosUserRolesCount").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetContactDetailsDetailsByUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedContactDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEmail()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserDetailsByEmail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    ContactDetailsID = dt.GetDataCellValue(0, "ContactDetailsID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                    TollFreeNumber = dt.GetDataCellValue(0, "TollFreeNumber");
                    WebsiteAddress = dt.GetDataCellValue(0, "WebsiteAddress");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermit = dt.GetDataCellValue(0, "WorkPermit");
                    UserObj.UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    UserObj.UserIdentity = Guid.Parse(dt.GetDataCellValue(0, "UserIdentity"));
                    UserObj.Password = dt.GetDataCellValue(0, "Password");
                    UserObj.LockoutEnabled = dt.GetDataCellValue(0, "LockoutEnabled").ToBoolean();
                    UserObj.LoginRetry = dt.GetDataCellValue(0, "LoginRetry").ToInt32();
                    UserObj.LoginTime = dt.GetDataCellValue(0, "LoginTime").ToDateTime();
                    UserObj.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    UserObj.SuspendTime = dt.GetDataCellValue(0, "SuspendTime").ToDateTime();
                    UserObj.SuspendCount = dt.GetDataCellValue(0, "SuspendCount").ToInt32();
                    UserObj.CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    UserObj.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    UserObj.IsAccountVerified = dt.GetDataCellValue(0, "IsAccountVerified").ToBoolean();
                    UserObj.TermsConditionsId = dt.GetDataCellValue(0, "TermsConditionsId").ToInt32();
                    UserObj.IsTermsAndConditionsAccepted = dt.GetDataCellValue(0, "IsTermsAndConditionsAccepted").ToBoolean();
                    UserObj.TermsConditionsAcceptedDate = dt.GetDataCellValue(0, "TermsConditionsAcceptedDate").ToDateTime();
                    UserObj.IsFraudMsgAccepted = dt.GetDataCellValue(0, "IsFraudMsgAccepted").ToBoolean();
                    UserObj.FraudMsgAcceptedDate = dt.GetDataCellValue(0, "FraudMsgAcceptedDate").ToDateTime();
                    UserObj.IsProcessRegAccepted = dt.GetDataCellValue(0, "IsProcessRegAccepted").ToBoolean();
                    UserObj.IsPhishingMsgAccepted = dt.GetDataCellValue(0, "IsPhishingMsgAccepted").ToBoolean();
                    UserObj.PhishingMsgAcceptedDate = dt.GetDataCellValue(0, "PhishingMsgAcceptedDate").ToDateTime();
                    UserObj.isSecurityTipsAccepted = dt.GetDataCellValue(0, "isSecurityTipsAccepted").ToBoolean();
                    UserObj.SecurityTipsDate = dt.GetDataCellValue(0, "SecurityTipsDate").ToDateTime();
                    UIOosUserRolesCount = dt.GetDataCellValue(0, "UIOosUserRolesCount").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetDetailsByEmail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedContactDetails
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByIdentity()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserDetailsByIdentity", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserIdentity", SqlDbType.UniqueIdentifier, UserObj.UserIdentity)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    ContactDetailsID = dt.GetDataCellValue(0, "ContactDetailsID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                    TollFreeNumber = dt.GetDataCellValue(0, "TollFreeNumber");
                    WebsiteAddress = dt.GetDataCellValue(0, "WebsiteAddress");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermit = dt.GetDataCellValue(0, "WorkPermit");

                    UserObj.UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    UserObj.UserIdentity = Guid.Parse(dt.GetDataCellValue(0, "UserIdentity"));
                    UserObj.Password = dt.GetDataCellValue(0, "Password");
                    UserObj.LockoutEnabled = dt.GetDataCellValue(0, "LockoutEnabled").ToBoolean();
                    UserObj.LoginRetry = dt.GetDataCellValue(0, "LoginRetry").ToInt32();
                    UserObj.LoginTime = dt.GetDataCellValue(0, "LoginTime").ToDateTime();
                    UserObj.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    UserObj.SuspendTime = dt.GetDataCellValue(0, "SuspendTime").ToDateTime();
                    UserObj.SuspendCount = dt.GetDataCellValue(0, "SuspendCount").ToInt32();
                    UserObj.CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    UserObj.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    UserObj.IsAccountVerified = dt.GetDataCellValue(0, "IsAccountVerified").ToBoolean();
                    UserObj.TermsConditionsId = dt.GetDataCellValue(0, "TermsConditionsId").ToInt32();
                    UserObj.IsTermsAndConditionsAccepted = dt.GetDataCellValue(0, "IsTermsAndConditionsAccepted").ToBoolean();
                    UserObj.TermsConditionsAcceptedDate = dt.GetDataCellValue(0, "TermsConditionsAcceptedDate").ToDateTime();
                    UserObj.IsFraudMsgAccepted = dt.GetDataCellValue(0, "IsFraudMsgAccepted").ToBoolean();
                    UserObj.FraudMsgAcceptedDate = dt.GetDataCellValue(0, "FraudMsgAcceptedDate").ToDateTime();
                    UserObj.IsProcessRegAccepted = dt.GetDataCellValue(0, "IsProcessRegAccepted").ToBoolean();
                    UserObj.PhishingMsgAcceptedDate = dt.GetDataCellValue(0, "PhishingMsgAcceptedDate").ToDateTime();
                    UserObj.IsPhishingMsgAccepted = dt.GetDataCellValue(0, "IsPhishingMsgAccepted").ToBoolean();
                    UserObj.isSecurityTipsAccepted = dt.GetDataCellValue(0, "isSecurityTipsAccepted").ToBoolean();
                    UserObj.SecurityTipsDate = dt.GetDataCellValue(0, "SecurityTipsDate").ToDateTime();
                    UIOosUserRolesCount = dt.GetDataCellValue(0, "UIOosUserRolesCount").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetDetailsByIdentity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Gets the user details using the ID number
        /// </summary>
        public void GetDetailsByIDNo()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserDetailsByIDNo", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermit", SqlDbType.VarChar, WorkPermit),
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    ContactDetailsID = dt.GetDataCellValue(0, "ContactDetailsID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                    TollFreeNumber = dt.GetDataCellValue(0, "TollFreeNumber");
                    WebsiteAddress = dt.GetDataCellValue(0, "WebsiteAddress");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermit = dt.GetDataCellValue(0, "WorkPermit");

                    UserObj.UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    UserObj.UserIdentity = Guid.Parse(dt.GetDataCellValue(0, "UserIdentity"));
                    UserObj.Password = dt.GetDataCellValue(0, "Password");
                    UserObj.LockoutEnabled = dt.GetDataCellValue(0, "LockoutEnabled").ToBoolean();
                    UserObj.LoginRetry = dt.GetDataCellValue(0, "LoginRetry").ToInt32();
                    UserObj.LoginTime = dt.GetDataCellValue(0, "LoginTime").ToDateTime();
                    UserObj.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    UserObj.SuspendTime = dt.GetDataCellValue(0, "SuspendTime").ToDateTime();
                    UserObj.SuspendCount = dt.GetDataCellValue(0, "SuspendCount").ToInt32();
                    UserObj.CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    UserObj.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    UserObj.IsAccountVerified = dt.GetDataCellValue(0, "IsAccountVerified").ToBoolean();
                    UserObj.TermsConditionsId = dt.GetDataCellValue(0, "TermsConditionsId").ToInt32();
                    UserObj.IsTermsAndConditionsAccepted = dt.GetDataCellValue(0, "IsTermsAndConditionsAccepted").ToBoolean();
                    UserObj.TermsConditionsAcceptedDate = dt.GetDataCellValue(0, "TermsConditionsAcceptedDate").ToDateTime();
                    UserObj.IsFraudMsgAccepted = dt.GetDataCellValue(0, "IsFraudMsgAccepted").ToBoolean();
                    UserObj.FraudMsgAcceptedDate = dt.GetDataCellValue(0, "FraudMsgAcceptedDate").ToDateTime();
                    UserObj.IsProcessRegAccepted = dt.GetDataCellValue(0, "IsProcessRegAccepted").ToBoolean();
                    UserObj.PhishingMsgAcceptedDate = dt.GetDataCellValue(0, "PhishingMsgAcceptedDate").ToDateTime();
                    UserObj.IsPhishingMsgAccepted = dt.GetDataCellValue(0, "IsPhishingMsgAccepted").ToBoolean();
                    UserObj.isSecurityTipsAccepted = dt.GetDataCellValue(0, "isSecurityTipsAccepted").ToBoolean();
                    UserObj.SecurityTipsDate = dt.GetDataCellValue(0, "SecurityTipsDate").ToDateTime();
                    UIOosUserRolesCount = dt.GetDataCellValue(0, "UIOosUserRolesCount").ToInt32();
     
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetDetailsByIDNo");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all ContactDetails for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<ContactDetails> GetListByOrganOfState(int organOfStateId)
        {
            List<ContactDetails> list = new List<ContactDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetContactDetailsByOrganOfState", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.VarChar, organOfStateId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new ContactDetails
                            {
                                ContactDetailsID = d.Field<int>("ContactDetailsID"),
                                UserID = d.Field<int>("UserID"),
                                Email = d.Field<string>("Email"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                IDType = d.Field<string>("IDType"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermit = d.Field<string>("WorkPermit"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                UserRoles = d.Field<string>("UserRoles"),
                                WorkflowGroupNames = d.Field<string>("WorkflowGroups") 
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetListByOrganOfState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void CheckUserExists()
        {
            try
            {
                UserExists = false;

                DataTable dt = sqlManager.ExcecuteDataTable("CheckUserExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("UserExists", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DupEmail", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DupSAID", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DupFID", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DupFPass", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DupCell", SqlDbType.Bit, 4, ParameterDirection.Output)
                });


                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["UserExists"].Value != DBNull.Value)
                    {
                        UserExists = (bool)sqlManager.CurrentCommand.Parameters["UserExists"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["DupEmail"].Value != DBNull.Value)
                    {
                        DupEmail = (bool)sqlManager.CurrentCommand.Parameters["DupEmail"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["DupSAID"].Value != DBNull.Value)
                    {
                        DupSAID = (bool)sqlManager.CurrentCommand.Parameters["DupSAID"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["DupFID"].Value != DBNull.Value)
                    {
                        DupFID = (bool)sqlManager.CurrentCommand.Parameters["DupFID"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["DupFPass"].Value != DBNull.Value)
                    {
                        DupFPass = (bool)sqlManager.CurrentCommand.Parameters["DupFPass"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["DupCell"].Value != DBNull.Value)
                    {
                        DupCell = (bool)sqlManager.CurrentCommand.Parameters["DupCell"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.GetDetailsByEmail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void CheckUserHasRoleByIdAndEventCode(int userId, string roleEventCode)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckUserHasRoleByIdAndEventCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                    SQL.SQLParameter("RoleEventCode", SqlDbType.VarChar, roleEventCode),
                    SQL.SQLParameter("UserHasRole", SqlDbType.Bit, 4, ParameterDirection.Output),
                });


                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["UserHasRole"].Value != DBNull.Value)
                    {
                        UserHasRole = (bool)sqlManager.CurrentCommand.Parameters["UserHasRole"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.CheckUserHasRoleByIdAndEventCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void IsUserSupplierLinkedToEmail(int userId, string email, string supplierNo)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("IsUserSupplierLinkedToEmail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                    SQL.SQLParameter("UserEmail", SqlDbType.VarChar, email),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNo),
                    SQL.SQLParameter("IsUserSupplerLink", SqlDbType.Bit, 4, ParameterDirection.Output),
                });


                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["IsUserSupplerLink"].Value != DBNull.Value)
                    {
                        IsUserSupplerLink = (bool)sqlManager.CurrentCommand.Parameters["IsUserSupplerLink"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.IsUserSupplierLinkedToEmail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods
        /// <summary>
        /// Inserts or updates the specified ContactDetails
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateContactDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("ContactDetailsID", SqlDbType.Int, ContactDetailsID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email.ToLower()),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("TelephoneNumber", SqlDbType.VarChar, TelephoneNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("FaxNumber", SqlDbType.VarChar, FaxNumber),
                    SQL.SQLParameter("TollFreeNumber", SqlDbType.VarChar, TollFreeNumber),
                    SQL.SQLParameter("WebsiteAddress", SqlDbType.VarChar, WebsiteAddress),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, ForeignIDNumber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermit", SqlDbType.VarChar, WorkPermit),
                    SQL.SQLParameter("ContactDetailsIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["ContactDetailsIDOut"].Value != DBNull.Value)
                    {
                        ContactDetailsID = (int)sqlManager.CurrentCommand.Parameters["ContactDetailsIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.AddUpdateContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods
        /// <summary>
        /// Deletes the specified ContactDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("ContactDetailsID", SqlDbType.Int, ContactDetailsID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.ContactDetails.DeleteContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}