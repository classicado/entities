using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.WorkflowGroup
{
    public class WorkflowGroupEntity : EntityBase
    {
        public int WorkflowGroupId { get; set; }
        public string GroupName { get; set; }
        public string RolesIds { get; set; }
        public int UserId { get; set; }
        public int OoSId { get; set; }
        public string RoleSource { get; set; }
        public int? UserOoSId { get; set; }

        public void CreatWorkFlowGroup()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("CreatWorkFlowGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("RolesIds", SqlDbType.VarChar, RolesIds),
                    SQL.SQLParameter("RoleSource", SqlDbType.VarChar, RoleSource),
                    SQL.SQLParameter("UserOoSId", SqlDbType.VarChar, UserOoSId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroupEntity.CreatWorkFlowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void EditWorkFlowGroup()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("EditWorkFlowGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("RolesIds", SqlDbType.VarChar, RolesIds),
                    SQL.SQLParameter("UserOoSId", SqlDbType.VarChar, UserOoSId),
                    SQL.SQLParameter("WorkflowGroupId", SqlDbType.Int, WorkflowGroupId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroupEntity.EditWorkFlowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UnlinkWorkflowGroup()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UnlinkWorkflowGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("WorkflowGroupId", SqlDbType.Int, WorkflowGroupId),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroupEntity.UnlinkWorkflowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public List<WorkflowExistingGroupsResponseData> GetOosExistingGroups()
        {
            List<WorkflowExistingGroupsResponseData> list = new List<WorkflowExistingGroupsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOosExistingGroups", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchGroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("userId", SqlDbType.Int, UserId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new WorkflowExistingGroupsResponseData
                            {
                                GroupName = d.Field<string>("GroupName"),
                                Description = d.Field<string>("Description")
                            }).ToList<WorkflowExistingGroupsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroup.GetOosExistingGroups");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<WorkflowGroupListResponseData> GetWorkflowgGroupList()
        {
            List<WorkflowGroupListResponseData> list = new List<WorkflowGroupListResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetWorkflowgGroupList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchGroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("SearchRolesIds", SqlDbType.VarChar, RolesIds)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new WorkflowGroupListResponseData
                            {
                                GroupName = d.Field<string>("GroupName"),
                                CreatedBy = d.Field<string>("CreatedBy"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                EditedBy = d.Field<string>("EditedBy"),
                                Roles = d.Field<string>("Roles"),
                                WorkflowGroupId = d.Field<int>("WorkflowGroupId")
                            }).ToList<WorkflowGroupListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroup.GetWorkflowgGroupList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<WorkflowGroupListResponseData> FindWorkflowgGroupList()
        {
            List<WorkflowGroupListResponseData> list = new List<WorkflowGroupListResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FindWorkflowgGroupList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchGroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("SearchRolesIds", SqlDbType.VarChar, RolesIds)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new WorkflowGroupListResponseData
                            {
                                GroupName = d.Field<string>("GroupName"),
                                CreatedBy = d.Field<string>("CreatedBy"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                EditedBy = d.Field<string>("EditedBy"),
                                Roles = d.Field<string>("Roles"),
                                WorkflowGroupId = d.Field<int>("WorkflowGroupId")
                            }).ToList<WorkflowGroupListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroup.GetWorkflowgGroupList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<WorkflowGroupListResponseData> GetSupportWorkflowgGroupList()
        {
            List<WorkflowGroupListResponseData> list = new List<WorkflowGroupListResponseData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupportWorkflowgGroupList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchGroupName", SqlDbType.VarChar, GroupName),
                    SQL.SQLParameter("OoSIds", SqlDbType.Int, OoSId),
                    SQL.SQLParameter("@SearchRolesIds", SqlDbType.VarChar, RolesIds)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new WorkflowGroupListResponseData
                            {
                                GroupName = d.Field<string>("GroupName"),
                                CreatedBy = d.Field<string>("CreatedBy"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditDate = d.Field<DateTime?>("EditDate"),
                                EditedBy = d.Field<string>("EditedBy"),
                                Roles = d.Field<string>("Roles"),
                                WorkflowGroupId = d.Field<int>("WorkflowGroupId"),
                                OrganOfState = d.Field<string>("organOfState")
                            }).ToList<WorkflowGroupListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroup.GetSupportWorkflowgGroupList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public WorkflowGroupResponse GetWorkflowgGroup(int workgroupId)
        {
            WorkflowGroupResponse response = new WorkflowGroupResponse();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetWorkflowgGroup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("WorkflowGroupId", SqlDbType.Int, workgroupId)
                });

                if (dt.Rows.Count > 0)
                {
                    response.GroupName = dt.GetDataCellValue(0, "GroupName").ToString();
                    response.OrganOfStateId = (dt.Rows[0]["OrganOfStateId"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "OrganOfStateId"));
                    response.RolesIds = dt.GetDataCellValue(0, "RolesIds");
                    response.CreatedBy = dt.GetDataCellValue(0, "CreatedBy").ToString();
                    response.EditedBy = (dt.Rows[0]["EditedBy"] == DBNull.Value) ? null : (string)dt.Rows[0]["EditedBy"];
                    response.CreatedDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    response.EditedDate = (dt.Rows[0]["EditDate"] == DBNull.Value) ? null : (DateTime?)dt.Rows[0]["EditDate"];
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.WorkflowGroup.GetSupportWorkflowgGroupList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }
    }
}
