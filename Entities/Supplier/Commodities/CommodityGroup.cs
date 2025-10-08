using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class CommodityGroupEntity : EntityBase
    {
        #region Properties

        public int RequestCommodityGroupID { get; set; }
        public int MasterCommodityGroupID { get; set; }
        public int RequestCommodityID { get; set; }
        public int MasterCommodityID { get; set; }
        public int SegmentID { get; set; }
        public string SegmentName { get; set; }
        public Int64 CommodityCount { get; set; }
        public int ClassCount { get; set; }
        public int FamilyCount { get; set; }
        public string SegmentCode { get; set; }
        public bool CanDelete { get; set; }
        public int MasterRecordToSkip { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestCommodityGroup
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityGroupDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    RequestCommodityGroupID = dt.GetDataCellValue(0, "RequestCommodityGroupID").ToInt32();
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();
                    SegmentID = dt.GetDataCellValue(0, "SegmentID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityGroup.SelectRequestCommodityGroupDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestCommodityGroup for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<CommodityGroupEntity> GetListSearch(string searchValue)
        {
            List<CommodityGroupEntity> list = new List<CommodityGroupEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityGroupListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityGroupEntity
                            {
                                RequestCommodityGroupID = d.Field<int>("RequestCommodityGroupID"),
                                RequestCommodityID = d.Field<int>("RequestCommodityID"),
                                SegmentID = d.Field<int>("SegmentID"),
                                SegmentName = d.Field<string>("SegmentName"),
                                FamilyCount = d.Field<int>("SegmentID"),
                                ClassCount = d.Field<int>("SegmentID"),
                                CommodityCount = d.Field<Int64>("SegmentID"),
                                CanDelete = d.Field<bool>("SegmentID")
                            }).ToList<CommodityGroupEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityGroupEntity.SelectRequestCommodityGroupListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<CommodityGroupEntity> GetCommodityGroups()
        {
            var list = new List<CommodityGroupEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityGroups", CommandType.StoredProcedure,
                    new List<SqlParameter>()
                    {
                        SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                        SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                        SQL.SQLParameter("MasterRecordToSkip", SqlDbType.Int, MasterRecordToSkip)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                        select new CommodityGroupEntity
                        {
                            RequestCommodityGroupID = d.Field<int>("RequestCommodityGroupID"),
                            MasterCommodityGroupID = d.Field<int>("MasterCommodityGroupID"),
                            SegmentID = d.Field<int>("SegmentID"),
                            SegmentName = d.Field<string>("SegmentName"),
                            SegmentCode = d.Field<string>("SegmentCode"),
                            FamilyCount = d.Field<int>("FamilyCount"),
                            ClassCount = d.Field<int>("ClassCount"),
                            CommodityCount = d.Field<Int64>("CommodityCount"),
                            CanDelete = d.Field<bool>("CanDelete")
                        }).ToList<CommodityGroupEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.SelectRequestCommodityListSearch");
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
        /// Inserts or updates the specified RequestCommodityGroup
        /// </summary>
        public void AddUpdateRequest()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, RequestCommodityGroupID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("SegmentID", SqlDbType.Int, SegmentID),
                    SQL.SQLParameter("RequestCommodityGroupIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityGroupIDOUT"].Value != DBNull.Value)
                    {
                        RequestCommodityGroupID = (int)sqlManager.CurrentCommand.Parameters["RequestCommodityGroupIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityGroupEntity.AddUpdateRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateMaster()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityGroupID", SqlDbType.Int, MasterCommodityGroupID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("SegmentID", SqlDbType.Int, SegmentID),
                    SQL.SQLParameter("MasterCommodityGroupIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterCommodityGroupIDOUT"].Value != DBNull.Value)
                    {
                        MasterCommodityGroupID = (int)sqlManager.CurrentCommand.Parameters["MasterCommodityGroupIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityGroup.AddUpdateMaster");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestCommodityGroup
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, RequestCommodityGroupID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("RequestCommodityGroupRemoved", SqlDbType.Bit, 4, ParameterDirection.Output),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodityGroup.DeleteRequestCommodityGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}