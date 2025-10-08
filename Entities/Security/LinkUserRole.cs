using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkUserRole : EntityBase
    {
        #region Properties

        public int LinkUserRoleID { get; set; }
        public int UserID { get; set; }
        public int RoleID { get; set; }

        #endregion

        #region Select Methods
        public List<LinkUserRole> GetListUser()
        {
            List<LinkUserRole> list = new List<LinkUserRole>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserRoleUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkUserRole
                            {
                                LinkUserRoleID = d.Field<int>("LinkUserRoleID"),
                                UserID = d.Field<int>("UserID"),
                                RoleID = d.Field<int>("RoleID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.GetListUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        /// <summary>
        /// Selects the details for the specifiedLinkUserRole
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserRoleDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkUserRoleID", SqlDbType.Int, LinkUserRoleID)
                });

                if (dt.Rows.Count > 0)
                {
                    LinkUserRoleID = dt.GetDataCellValue(0, "LinkUserRoleID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.GetLinkUserRoleDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkUserRole for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkUserRole> GetListSearch(string searchValue)
        {
            List<LinkUserRole> list = new List<LinkUserRole>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkUserRoleListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkUserRole
                            {
                                LinkUserRoleID = d.Field<int>("LinkUserRoleID"),
                                UserID = d.Field<int>("UserID"),
                                RoleID = d.Field<int>("RoleID"),

                            }).ToList<LinkUserRole>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.GetLinkUserRoleListSearch");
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
        /// Inserts or updates the specified LinkUserRole
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkUserRole", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkUserRoleID", SqlDbType.Int, LinkUserRoleID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("LinkUserRoleIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["LinkUserRoleIDOut"].Value != DBNull.Value)
                    {
                        LinkUserRoleID = (int)sqlManager.CurrentCommand.Parameters["LinkUserRoleIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.AddUpdateLinkUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void LogUpdatedUserRoles(int primaryUserId, int targetUserID, int OosID, string assingedRoles, string action)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("LogUpdatedUserRoles", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("TargetUserId", SqlDbType.Int, targetUserID),
                    SQL.SQLParameter("PrimaryUserID", SqlDbType.Int, primaryUserId),
                    SQL.SQLParameter("OosID", SqlDbType.Int, OosID),
                    SQL.SQLParameter("assingedRoles", SqlDbType.VarChar, assingedRoles),
                    SQL.SQLParameter("Action", SqlDbType.VarChar, action)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.LogUpdatedUserRoles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddLinkUserRole()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddLinkUserRole", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportUserRoleDetails.DeleteAllUserAssignedRoles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void LogUpdatedUserRolesFromSupport(int primaryUserId, int targetUserID, int? OosID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("LogUpdatedUserRolesFromSupport", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("TargetUserId", SqlDbType.Int, targetUserID),
                    SQL.SQLParameter("PrimaryUserID", SqlDbType.Int, primaryUserId),
                    SQL.SQLParameter("OosID", SqlDbType.Int, OosID == null ? 0 : OosID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.LogUpdatedUserRolesFromSupport");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkUserRole
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkUserRole", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.DeleteLinkUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteLinkUserRoleByUserID()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkUserRoleByUserID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.DeleteLinkUserRoleByUserID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteOoSLinkUserRole()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteOoSLinkUserRole", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.DeleteOoSLinkUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void LinkOoSWorkflowGroup(int userid, string workflowGroupIds, int roleId, int organOfStateId)
        {
            //
            //    contactDetails.WorkflowGroupIds = request.WorkflowGroupIds != null ? String.Join(",", request.WorkflowGroupIds.ToArray()) : "";
            try
            {
                sqlManager.ExcecuteNonQuery("LinkOoSWorkflowGroup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userid),
                    SQL.SQLParameter("WorkflowGroupIds", SqlDbType.VarChar, workflowGroupIds),
                    SQL.SQLParameter("RoleId", SqlDbType.Int, roleId),
                    SQL.SQLParameter("OrganOfStateId", SqlDbType.Int, organOfStateId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.DeleteOoSLinkUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteOosOnboardingLinkUserRoles()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteOosOnboardingLinkUserRoles", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkUserRole.DeleteOosOnboardingLinkUserRoles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        #endregion
    }
}