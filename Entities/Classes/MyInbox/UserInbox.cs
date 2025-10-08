using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class UserInbox : EntityBase
    {
        #region Properties

        public Guid UserInboxID { get; set; }
        public int UserID { get; set; }
        public int CommunicationTypeID { get; set; }
        public string Email { get; set; }
        public string CellphoneNumber { get; set; }
        public string Body { get; set; }
        public bool IsRead { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public string CommunicationTypeDescription { get; set; }
        public string Subject { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCommunicationType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserInboxDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserInboxID", SqlDbType.UniqueIdentifier, UserInboxID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    UserInboxID = Guid.Parse(dt.GetDataCellValue(0, "UserInboxID"));
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    CommunicationTypeID = dt.GetDataCellValue(0, "CommunicationTypeID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    Body = dt.GetDataCellValue(0, "Body");
                    IsRead = dt.GetDataCellValue(0, "IsRead").ToBoolean();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    Subject = dt.GetDataCellValue(0, "Subject");
                    CommunicationTypeDescription = dt.GetDataCellValue(0, "CommunicationTypeDescription");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserInbox.GetUserInboxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDCommunicationType
        /// </summary>
        /// <returns></returns>
        public void GetInboxCounts(out int read, out int unread)
        {
            read = 0;
            unread = 0;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserInboxCounts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    read = dt.GetDataCellValue(0, "Read").ToInt32();
                    unread = dt.GetDataCellValue(0, "Unread").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserInbox.GetUserInboxCounts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all UserInbox for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<UserInbox> GetListSearch(string searchValue)
        {
            List<UserInbox> list = new List<UserInbox>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserInboxListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("IsRead", SqlDbType.Bit, IsRead)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UserInbox
                            {
                                CommunicationTypeID = d.Field<int>("CommunicationTypeID"),
                                Body = d.Field<string>("Body"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                Email = d.Field<string>("Email"),
                                IsRead = d.Field<bool>("IsRead"),
                                UserID = d.Field<int>("UserID"),
                                UserInboxID = d.Field<Guid>("UserInboxID"),
                                CommunicationTypeDescription = d.Field<string>("CommunicationTypeDescription"),
                                Subject = d.Field<string>("Subject"),
                            }).ToList<UserInbox>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserInbox.GetUserInboxListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Add Update Methods

        /// <summary>
        /// Inserts or updates the specified UserInbox
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUserInbox", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserInboxID", SqlDbType.UniqueIdentifier, UserInboxID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("CommunicationTypeID", SqlDbType.Int, CommunicationTypeID),
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Body", SqlDbType.VarChar, Body),
                    SQL.SQLParameter("IsRead", SqlDbType.Bit, IsRead),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("UserInboxIDOut", SqlDbType.UniqueIdentifier, 32, ParameterDirection.Output),
                    SQL.SQLParameter("Subject", SqlDbType.VarChar, Subject),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["UserInboxIDOut"].Value != DBNull.Value)
                    {
                        UserInboxID = (Guid)sqlManager.CurrentCommand.Parameters["UserInboxIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserInbox.AddUpdateUserInbox");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified UserInbox
        /// </summary>
        public void AddUpdateRead()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateUserInboxRead", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserInboxID", SqlDbType.UniqueIdentifier, UserInboxID),
                    SQL.SQLParameter("IsRead", SqlDbType.Bit, IsRead)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserInbox.AddUpdateUserInboxRead");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
