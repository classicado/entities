using System;
using System.Collections;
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
    public class CommodityEntity : EntityBase
    {
        #region Properties

        public int CommodityID { get; set; }
        public int RequestCommodityID { get; set; }
        public int MasterCommodityID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public bool NationWide { get; set; }
        public bool ProvinceWide { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsActive { get; set; }

        public string RequestState { get; set; }

        public bool CanDelete { get; set; }
        public int FamilyCount { get; set; }

        public bool CommodityRemoved { get; set; }
        public bool RequestRemoved { get; set; }
        public bool CommodityGroupRemoved { get; set; }
        public bool CommodityLocationRemoved { get; set; }
        public int RequestID { get; set; }
        public int ProvinceCount { get; set; }
        public int LocationCount { get; set; }
        public int CommoditySearchCount { get; set; }
        public int CommoditySearchCountMax { get; set; }
        public string CommoditySearchSimilarPhrase { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestCommodity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestCommodityID = dt.GetDataCellValue(0, "RequestCommodityID").ToInt32();
                    MasterCommodityID = dt.GetDataCellValue(0, "MasterCommodityID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    NationWide = dt.GetDataCellValue(0, "NationWide").ToBoolean();
                    ProvinceWide = dt.GetDataCellValue(0, "ProvinceWide").ToBoolean();
                    ProvinceCount = dt.GetDataCellValue(0, "ProvinceCount").ToInt32();
                    LocationCount = dt.GetDataCellValue(0, "LocationCount").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.SelectRequestCommodityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        
        /// <summary>
        /// Selects a list of all RequestCommodity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<CommodityEntity> GetListSearch(string searchValue)
        {
            List<CommodityEntity> list = new List<CommodityEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCommodityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityEntity
                            {
                                RequestCommodityID = d.Field<int>("RequestCommodityID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),

                            }).ToList<CommodityEntity>();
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

        public void GetUsedFamiliesCount(int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            try
            {
                sqlManager.ExcecuteDataTable("GetCommodityFamilyCount", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                    SQL.SQLParameter("FamilyCount", SqlDbType.Int, 4, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["FamilyCount"].Value != DBNull.Value)
                    {
                        FamilyCount = (int)sqlManager.CurrentCommand.Parameters["FamilyCount"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.SelectRequestCommodityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public IEnumerable<CommodityEntity> GetCommodityList(int requestSupplierIdentificationId, int masterSupplierIdentificationId)
        {
            var list = new List<CommodityEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommodityList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                        select new CommodityEntity
                        {
                            CommodityID = d.Field<int>("CommodityID"),
                            RequestCommodityID = d.Field<int>("RequestCommodityID"),
                            MasterCommodityID = d.Field<int>("MasterCommodityID"),
                            Name = d.Field<string>("Name"),
                            Description = d.Field<string>("Description"),
                            CreatedUserID = d.Field<int>("CreatedUserID"),
                            CreatedDate = d.Field<DateTime>("CreatedDate"),
                            EditUserID = d.Field<int>("EditUserID"),
                            EditDate = d.Field<DateTime>("EditDate"),
                            IsActive = d.Field<bool>("IsActive"),
                            CanDelete = d.Field<bool>("CanDelete"),
                            RequestState = d.Field<string>("RequestState"),
                            NationWide = d.Field<bool>("NationWide"),
                            ProvinceWide = d.Field<bool>("ProvinceWide"),
                            ProvinceCount = d.Field<int>("ProvinceCount"),
                            LocationCount = d.Field<int>("LocationCount")
                            
                        }).ToList<CommodityEntity>();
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

        public List<CommodityLocation> GetCommodityLocations()
        {
            throw new NotImplementedException();
        }

        public List<CommodityBreakdown> GetCommoditySearchBreakdown(string searchValue)
        {
            List<CommodityBreakdown> list = new List<CommodityBreakdown>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCommoditySearchBreakdown", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CommoditySearchPhrase", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("CommoditySearchCountOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("CommoditySearchCountMaxOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("CommoditySearchSimilarPhraseOUT", SqlDbType.VarChar, 100,ParameterDirection.Output)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityBreakdown
                            {
                                SegmentId = d.Field<int?>("SegmentID"),
                                SegmentCode = d.Field<string>("SegmentCode"),
                                SegmentName = d.Field<string>("SegmentName"),
                                FamilyId = d.Field<int?>("FamilyID"),
                                FamilyCode = d.Field<string>("FamilyCode"),
                                FamilyName = d.Field<string>("FamilyName"),
                                ClassId = d.Field<int?>("ClassID"),
                                ClassCode = d.Field<string>("ClassCode"),
                                ClassName = d.Field<string>("ClassName"),
                                CommodityId = d.Field<int?>("CommodityID"),
                                CommodityCode = d.Field<string>("CommodityCode"),
                                CommodityName = d.Field<string>("CommodityName"),
                                Type = d.Field<string>("CommodityType"),

                            }).ToList<CommodityBreakdown>();
                }

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["CommoditySearchCountOUT"].Value != DBNull.Value)
                    {
                        CommoditySearchCount = (int)sqlManager.CurrentCommand.Parameters["CommoditySearchCountOUT"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["CommoditySearchCountMaxOUT"].Value != DBNull.Value)
                    {
                        CommoditySearchCountMax = (int)sqlManager.CurrentCommand.Parameters["CommoditySearchCountMaxOUT"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["CommoditySearchSimilarPhraseOUT"].Value != DBNull.Value)
                    {
                        CommoditySearchSimilarPhrase = sqlManager.CurrentCommand.Parameters["CommoditySearchSimilarPhraseOUT"].Value.ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.GetCommoditySearchBreakdown");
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
        /// Inserts or updates the specified RequestCommodity
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.Text, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("NationWide", SqlDbType.Bit, NationWide),
                    SQL.SQLParameter("ProvinceWide", SqlDbType.Bit, ProvinceWide),
                    SQL.SQLParameter("RequestCommodityIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityIDOut"].Value != DBNull.Value)
                    {
                        RequestCommodityID = (int)sqlManager.CurrentCommand.Parameters["RequestCommodityIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.InsertUpdateRequestCommodity");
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
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.Text, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("NationWide", SqlDbType.Bit, NationWide),
                    SQL.SQLParameter("ProvinceWide", SqlDbType.Bit, ProvinceWide),
                    SQL.SQLParameter("MasterCommodityIDOut", SqlDbType.Int, 4, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterCommodityIDOut"].Value != DBNull.Value)
                    {
                        MasterCommodityID = (int)sqlManager.CurrentCommand.Parameters["MasterCommodityIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCommodity.InsertUpdateRequestCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestCommodity
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, RequestCommodityID),
                    SQL.SQLParameter("RequestCommodityRemoved", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("RequestRemoved", SqlDbType.Bit, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityRemoved"].Value != DBNull.Value && sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value != DBNull.Value)
                    {
                        RequestRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value;
                        CommodityRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestCommodityRemoved"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityEntity.Delete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteGroup(int requestCommodityGroupID, int requestCommodityID = 0)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityGroupID", SqlDbType.Int, requestCommodityGroupID),
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, requestCommodityID),
                    SQL.SQLParameter("RequestCommodityGroupRemoved", SqlDbType.Bit, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityGroupRemoved"].Value != DBNull.Value)
                    {
                        CommodityGroupRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestCommodityGroupRemoved"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityEntity.DeleteGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteLocation(int requestCommodityID, int districtID)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCommodityLocation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCommodityID", SqlDbType.Int, requestCommodityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, districtID),
                    SQL.SQLParameter("RequestCommodityLocationRemoved", SqlDbType.Bit, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestCommodityLocationRemoved"].Value != DBNull.Value)
                    {
                        CommodityLocationRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestCommodityLocationRemoved"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityEntity.DeleteLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        
        public bool ClearMasterDetailRecords()
        {
            var result = false;

            try
            {
                sqlManager.ExcecuteNonQuery("ClearMasterCommoditySubRecords", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("RecordsCleared", SqlDbType.Bit, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RecordsCleared"].Value != DBNull.Value)
                    {
                        result = (bool)sqlManager.CurrentCommand.Parameters["RecordsCleared"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.CommodityEntity.ClearMasterDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return result;
        }

        #endregion

    }
}