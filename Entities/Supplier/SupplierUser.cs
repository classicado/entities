using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierUser: EntityBase
    {
        #region Properties

        public int RequestUserID { get; set; }
        public int MasterUserID { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string Email { get; set; }
        public bool IsSupplierMain { get; set; }
        public string RequestStatus { get; set; }

        public bool UserHasActiveRequests { get; set; }
        public bool UserHasMasterRecords { get; set; }
        public int ActiveRequestCount { get; set; }
        public int ActiveMasterCount { get; set; }

#endregion

#region Select Methods

public List<SupplierUser> GetMainAssEmailList(int MasterSupplierIdentificationID, int RequestSupplierIdentificationID = 0)
        {
            List<SupplierUser> list = new List<SupplierUser>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierMainAssEmail", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierUser
                            {
                                Email = d.Field<string>("EmailAddress"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                            }).ToList<SupplierUser>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierUser.GetMainAssEmailList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all users associated to a supplier
        /// </summary>
        /// <param name="SupplierIdentificationID"></param>
        /// <returns></returns>
        public List<SupplierUser> GetSupplierUserList(int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            List<SupplierUser> list = new List<SupplierUser>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierUsersList", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierUser
                            {
                                Email = d.Field<string>("Email"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                IsSupplierMain = d.Field<bool>("IsSupplierMain"),
                                RequestUserID = d.Field<int>("RequestUserID"),
                                MasterUserID = d.Field<int>("MasterUserID"),
                                RequestStatus = d.Field<string>("RequestStatus"),
                            }).ToList<SupplierUser>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierUser.GetSupplierUserList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void DisassociateUserFromSupplier(int requestSupplierIdentificationID, int masterSupplierIdentificationID, int editUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("DisassociateUserFromSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                    SQL.SQLParameter("RequestUserID", SqlDbType.Int, RequestUserID),
                    SQL.SQLParameter("MasterUserID", SqlDbType.Int, MasterUserID),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, editUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierUser.DisassociateUserFromSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void CheckUserHasSuppliers(int userId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckUserHasSuppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                    SQL.SQLParameter("UserHasActiveRequests", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("UserHasMasterRecords", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("ActiveRequestCount", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("ActiveMasterCount", SqlDbType.Int, 4, ParameterDirection.Output)
                });


                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["UserHasActiveRequests"].Value != DBNull.Value)
                    {
                        UserHasActiveRequests = (bool)sqlManager.CurrentCommand.Parameters["UserHasActiveRequests"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["UserHasMasterRecords"].Value != DBNull.Value)
                    {
                        UserHasMasterRecords = (bool)sqlManager.CurrentCommand.Parameters["UserHasMasterRecords"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["ActiveRequestCount"].Value != DBNull.Value)
                    {
                        ActiveRequestCount = (int)sqlManager.CurrentCommand.Parameters["ActiveRequestCount"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["ActiveMasterCount"].Value != DBNull.Value)
                    {
                        ActiveMasterCount = (int)sqlManager.CurrentCommand.Parameters["ActiveMasterCount"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierUser.CheckUserHasSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void CheckUserHasRole(int userId, int roleId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckUserHasRole", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, roleId),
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierUser.CheckUserHasRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public bool UserHasRole { get; set; }

        #endregion
    }
}
