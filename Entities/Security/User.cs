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
    public class User : EntityBase
    {
        #region Properties
        public int UserID { get; set; }
        public Guid UserIdentity { get; set; }
        public string Password { get; set; }
        public bool LockoutEnabled { get; set; }
        public int LoginRetry { get; set; }
        public DateTime LoginTime { get; set; }
        public bool IsActive { get; set; }
        public DateTime SuspendTime { get; set; }
        public int SuspendCount { get; set; }
        public DateTime CreateDate { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsAccountVerified { get; set; }
        public int? TermsConditionsId { get; set; }
        public DateTime TermsConditionsAcceptedDate { get; set; }
        public bool? IsTermsAndConditionsAccepted { get; set; }
        public bool? IsFraudMsgAccepted { get; set; }
        public DateTime FraudMsgAcceptedDate { get; set; }
        public bool? IsPhishingMsgAccepted { get; set; }
        public DateTime PhishingMsgAcceptedDate { get; set; }
        public bool? IsProcessRegAccepted { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        public DateTime SecurityTipsDate { get; set; }
        public bool? isSecurityTipsAccepted { get; set; }
        public  string Name { get; set; }
        public string Email { get; set; }
        public string CellphoneNumber { get; set; }
        public bool RecordExsists { get; set; }
        public string TFSTaskNumber { get; set; }

        public User()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedUser
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    UserIdentity = Guid.Parse(dt.GetDataCellValue(0, "UserIdentity"));
                    Password = dt.GetDataCellValue(0, "Password");
                    LockoutEnabled = dt.GetDataCellValue(0, "LockoutEnabled").ToBoolean();
                    LoginRetry = dt.GetDataCellValue(0, "LoginRetry").ToInt32();
                    LoginTime = dt.GetDataCellValue(0, "LoginTime").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SuspendTime = dt.GetDataCellValue(0, "SuspendTime").ToDateTime();
                    SuspendCount = dt.GetDataCellValue(0, "SuspendCount").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsAccountVerified = dt.GetDataCellValue(0, "IsAccountVerified").ToBoolean();
                    TermsConditionsId = dt.GetDataCellValue(0, "TermsConditionsId").ToInt32();
                    IsTermsAndConditionsAccepted = dt.GetDataCellValue(0, "IsTermsAndConditionsAccepted").ToBoolean();
                    TermsConditionsAcceptedDate = dt.GetDataCellValue(0, "TermsConditionsAcceptedDate").ToDateTime();
                    IsFraudMsgAccepted = dt.GetDataCellValue(0, "IsFraudMsgAccepted").ToBoolean();
                    FraudMsgAcceptedDate = dt.GetDataCellValue(0, "FraudMsgAcceptedDate").ToDateTime();
                    IsProcessRegAccepted = dt.GetDataCellValue(0, "IsProcessRegAccepted").ToBoolean();
                    PhishingMsgAcceptedDate = dt.GetDataCellValue(0, "PhishingMsgAcceptedDate").ToDateTime();
                    IsPhishingMsgAccepted = dt.GetDataCellValue(0, "IsPhishingMsgAccepted").ToBoolean();
                    SecurityTipsDate = dt.GetDataCellValue(0, "SecurityTipsDate").ToDateTime();
                    isSecurityTipsAccepted = dt.GetDataCellValue(0, "isSecurityTipsAccepted").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.User.GetUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetPrimaryUserMasterSupplier()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPrimaryUserMasterSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationId", SqlDbType.Int, MasterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Email = dt.GetDataCellValue(0, "Email");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    RecordExsists = true;
                }
                else
                {
                    RecordExsists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.User.GetUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        
        /// <summary>
        /// Selects a list of all User for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<User> GetListSearch(string searchValue)
        {
            List<User> list = new List<User>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new User
                            {
                                UserID = d.Field<int>("UserID"),
                                UserIdentity = d.Field<Guid>("UserIdentity"),
                                Password = d.Field<string>("Password"),
                                LockoutEnabled = d.Field<bool>("LockoutEnabled"),
                                LoginRetry = d.Field<int>("LoginRetry"),
                                LoginTime = d.Field<DateTime>("LoginTime"),
                                IsActive = d.Field<bool>("IsActive"),
                                SuspendTime = d.Field<DateTime>("SuspendTime"),
                                SuspendCount = d.Field<int>("SuspendCount"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsAccountVerified = d.Field<bool>("IsAccountVerified"),
                                
                            }).ToList<User>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.User.GetUserListSearch");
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
        /// Inserts or updates the specified User
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("UserIdentity", SqlDbType.UniqueIdentifier, UserIdentity),
                    SQL.SQLParameter("Password", SqlDbType.VarChar, Password),
                    SQL.SQLParameter("LockoutEnabled", SqlDbType.Bit, LockoutEnabled),
                    SQL.SQLParameter("LoginRetry", SqlDbType.Int, LoginRetry),
                    SQL.SQLParameter("LoginTime", SqlDbType.DateTime, LoginTime),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("SuspendTime", SqlDbType.DateTime, SuspendTime),
                    SQL.SQLParameter("SuspendCount", SqlDbType.Int, SuspendCount),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsAccountVerified", SqlDbType.Bit, IsAccountVerified),
                    SQL.SQLParameter("TermsConditionsId", SqlDbType.Int, (TermsConditionsId == 0) ? null : TermsConditionsId),
                    SQL.SQLParameter("IsFraudMsgAccepted", SqlDbType.Bit, IsFraudMsgAccepted == null ? false : IsFraudMsgAccepted),
                    SQL.SQLParameter("IsTermsAndConditionsAccepted ", SqlDbType.Bit, IsTermsAndConditionsAccepted  == null ? false : IsTermsAndConditionsAccepted ),
                    SQL.SQLParameter("TermsConditionsAcceptedDate", SqlDbType.DateTime, TermsConditionsAcceptedDate == null ? Convert.ToDateTime("1900-01-01") : TermsConditionsAcceptedDate),
                    SQL.SQLParameter("FraudMsgAcceptedDate", SqlDbType.DateTime, FraudMsgAcceptedDate == null ? Convert.ToDateTime("1900-01-01") : FraudMsgAcceptedDate),
                    SQL.SQLParameter("IsPhishingMsgAccepted", SqlDbType.Bit, IsPhishingMsgAccepted == null ? false : IsPhishingMsgAccepted),
                    SQL.SQLParameter("PhishingAcceptedDate", SqlDbType.DateTime, PhishingMsgAcceptedDate == null ? Convert.ToDateTime("1900-01-01") : PhishingMsgAcceptedDate),
                    SQL.SQLParameter("IsProcessRegAccepted", SqlDbType.Bit, IsProcessRegAccepted == null ? false: IsProcessRegAccepted),
                    SQL.SQLParameter("UserIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SecurityTipsDate", SqlDbType.DateTime, SecurityTipsDate == null ? Convert.ToDateTime("1900-01-01") : SecurityTipsDate),
                    SQL.SQLParameter("isSecurityTipsAccepted", SqlDbType.Bit, isSecurityTipsAccepted == null ? false : isSecurityTipsAccepted)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["UserIDOut"].Value != DBNull.Value)
                    {
                        UserID = (int)sqlManager.CurrentCommand.Parameters["UserIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.User.AddUpdateUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified User
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.User.DeleteUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}