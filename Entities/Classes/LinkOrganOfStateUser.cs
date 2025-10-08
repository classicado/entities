using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Request;

namespace CentralSupplierDatabase.Entities
{
    public class LinkOrganOfStateUser : EntityBase
    {
        #region Properties

        public int OrganOfStateID { get; set; }
        public int UserID { get; set; }
        public int RoleID { get; set; }         

        public int? OoSEmailMismatchReasonID { get; set; }
        public string OoSEmailMismatchReason { get; set; }
        public string OoSWorkflowGroupIds { get; set; }
        public string RoleEventCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkOrganOfStateUser
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkOrganOfStateUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OrganOfStateID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    OrganOfStateID = dt.GetDataCellValue(0, "OrganOfStateID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.SelectLinkOrganOfStateUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        
        public bool CheckUnlinkOosUser(int userID)
        {
            bool AllowUnlink = false;             
            try
            {     
                sqlManager.ExcecuteNonQuery("CheckUnlinkOosUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OrganOfStateID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("AllowUnlink", SqlDbType.Bit, 1, ParameterDirection.Output) 
                });

                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["AllowUnlink"].Value != DBNull.Value)
                    {
                        AllowUnlink = bool.Parse(sqlManager.CurrentCommand.Parameters["AllowUnlink"].Value.ToString()); 
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.SelectLinkOrganOfStateUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
             return AllowUnlink;
        }


        public void LogDetailsRemoveOosUserRoleLink(int RemoverUserID,int UserID)
        {
            bool AllowUnlink = false;
            try
            {
                sqlManager.ExcecuteNonQuery("RemoveUserRoleLinkManageOos", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("@RemoverUserID", SqlDbType.Int, RemoverUserID),
                    SQL.SQLParameter("@UserID", SqlDbType.Int, UserID)         
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.LogDetailsRemoveOosUserRoleLink");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkOrganOfStateUser
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkOrganOfStateUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OrganOfStateID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("OoSEmailMismatchReasonID", SqlDbType.Int, OoSEmailMismatchReasonID),
                    SQL.SQLParameter("OoSEmailMismatchReason", SqlDbType.VarChar, OoSEmailMismatchReason),

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void AddUpdateFromSupport()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkOrganOfStateUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OrganOfStateID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("OoSEmailMismatchReasonID", SqlDbType.Int, OoSEmailMismatchReasonID),
                    SQL.SQLParameter("OoSEmailMismatchReason", SqlDbType.VarChar, OoSEmailMismatchReason),
                    SQL.SQLParameter("OoSWorkflowGroupIds", SqlDbType.VarChar, OoSWorkflowGroupIds),
                    SQL.SQLParameter("RoleEventCode", SqlDbType.VarChar, RoleEventCode)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddMultiOoS(string organOfStateIDs)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddMultiLinkOrganOfStateUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("OrganOfStateIDs", SqlDbType.VarChar, organOfStateIDs),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("OoSEmailMismatchReasonID", SqlDbType.Int, OoSEmailMismatchReasonID),
                    SQL.SQLParameter("OoSEmailMismatchReason", SqlDbType.VarChar, OoSEmailMismatchReason)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.AddMultiOoS");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AssingWorkflowGroupsToOoS(UserRoleRequest request)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AssingWorkflowGroupsToOoS", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    ComputeParameters(request.OosWorkflowGroups),
                    SQL.SQLParameter("UserID", SqlDbType.Int, request.UserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.AssingWorkflowGroupsToOoS");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        public void GetDetailsByUserID()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkOrganOfStateUserDetailsByUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    OrganOfStateID = dt.GetDataCellValue(0, "OrganOfStateID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.SelectLinkOrganOfStateUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }         
        #region Delete

        /// <summary>
        /// Delete all Link to OoS for User ID specified.
        /// </summary>
        public void DeleteLinkOrganOfStateUser()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkOrganOfStateUser", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.DeleteLinkOrganOfStateUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<int> GetMultiLinkOrganOfStateUser(int userId)
        {
            List<int> list = new List<int>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetReportingUserOoSIdsByID", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(r =>
                        r.Field<int>("OrganOfStateID")
                    ).ToList();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.OrganOfStateUser.GetMultiLinkOrganOfStateUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<WorkflowGroupData> GetUserSelectWorkflowGroup(int userId, string roleEC)
        {
            List<WorkflowGroupData> list = new List<WorkflowGroupData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserSelectWorkflowGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId),
                    SQL.SQLParameter("RoleEventCode", SqlDbType.VarChar, roleEC)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new WorkflowGroupData
                            {
                                OrganOfStateID = d.Field<int?>("OrganOfStateID")  == null ? 0 : d.Field<int>("OrganOfStateID"),
                                WorkflowGroupIds = d.Field<string>("WorkflowGroupIds")
                            }
                            ).ToList<WorkflowGroupData>();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.OrganOfStateUser.GetUserSelectWorkflowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<MDOrganOfStateWorkflowGroupsRequestData> GetMDOrganOfStateWorkflowGroups(int userId)
        {
            List<MDOrganOfStateWorkflowGroupsRequestData> list = new List<MDOrganOfStateWorkflowGroupsRequestData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDOrganOfStateWorkflowGroups", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDOrganOfStateWorkflowGroupsRequestData
                            {
                                OrganOfStateID = d.Field<int>("OrganOfStateID"),
                                OrganOfStateName = d.Field<string>("OrganOfStateName"),
                                GroupName = d.Field<string>("GroupName"),
                                WorkflowGroupId = d.Field<int>("WorkflowGroupId")
                            }
                            ).ToList<MDOrganOfStateWorkflowGroupsRequestData>();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.OrganOfStateUser.GetUserSelectWorkflowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        private SqlParameter ComputeParameters(List<OosWorkflowGroup> workflowGroups)
        {
            DataTable SystemConfigurationTable = new DataTable();

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "ItemCode";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "ItemDescription";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "IsActive";
            COLUMN.DataType = typeof(bool);
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var item in workflowGroups)
            {
                DataRow DR = SystemConfigurationTable.NewRow();
                DR[0] = item.OoSId;
                DR[1] = item.WorkflowGroups;
                DR[2] = true;
                SystemConfigurationTable.Rows.Add(DR);
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }
    }
}