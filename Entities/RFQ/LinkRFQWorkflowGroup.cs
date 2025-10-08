using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRFQWorkflowGroup : EntityBase
    {
        #region Properties

        public int LinkRFQWorkflowGroupId { get; set; }
        public int RFQID { get; set; }
        public int WorkflowGroupId { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRFQWorkflowGroup
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQWorkflowGroupDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQWorkflowGroupId", SqlDbType.Int, LinkRFQWorkflowGroupId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LinkRFQWorkflowGroupId = dt.GetDataCellValue(0, "LinkRFQWorkflowGroupId").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    WorkflowGroupId = dt.GetDataCellValue(0, "WorkflowGroupId").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQWorkflowGroup.SelectLinkRFQWorkflowGroupDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRFQWorkflowGroup for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRFQWorkflowGroup> GetListSearch(string searchValue)
        {
            List<LinkRFQWorkflowGroup> list = new List<LinkRFQWorkflowGroup>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQWorkflowGroupListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQWorkflowGroup
                            {
                                LinkRFQWorkflowGroupId = d.Field<int>("LinkRFQWorkflowGroupId"),
                                RFQID = d.Field<int>("RFQID"),
                                WorkflowGroupId = d.Field<int>("WorkflowGroupId"),
                                
                            }).ToList<LinkRFQWorkflowGroup>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQWorkflowGroup.SelectLinkRFQWorkflowGroupListSearch");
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
        /// Inserts or updates the specified LinkRFQWorkflowGroup
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRFQWorkflowGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRFQWorkflowGroupId", SqlDbType.Int, LinkRFQWorkflowGroupId),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("WorkflowGroupId", SqlDbType.Int, WorkflowGroupId),
                    SQL.SQLParameter("LinkRFQWorkflowGroupIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LinkRFQWorkflowGroupIdOut"].Value != DBNull.Value)
                        {
                            LinkRFQWorkflowGroupId = (int)sqlManager.CurrentCommand.Parameters["LinkRFQWorkflowGroupIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQWorkflowGroup.InsertUpdateLinkRFQWorkflowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRFQWorkflowGroup
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRFQWorkflowGroup", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQWorkflowGroupId", SqlDbType.Int, LinkRFQWorkflowGroupId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQWorkflowGroup.DeleteLinkRFQWorkflowGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}