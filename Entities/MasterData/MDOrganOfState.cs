using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class MDOrganOfState  : EntityBase
    {
        #region Properties

        public int OrganOfStateID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public int? ProvinceID { get; set; }
        public int PFMASchedule { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public int RoleID { get; set; }
        
        #endregion

        #region Select Methods
        
        /// <summary>
        /// Selects a list of all MDOrganOfState for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDOrganOfState> GetList()
        {
            var list = new List<MDOrganOfState>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMDOrganOfStateList", CommandType.StoredProcedure, new List<SqlParameter>{});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                        select new MDOrganOfState
                        {
                            OrganOfStateID = d.Field<int>("OrganOfStateID"),
                            Name = d.Field<string>("Name"),
                            Code = d.Field<string>("Code"),
                            //ProvinceID = d.Field<int?>("ProvinceID"),
                            //PFMASchedule = d.Field<int>("PFMASchedule"),
                            IsActive = d.Field<bool>("IsActive"),
                            EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                        }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOrganOfState.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDOrganOfStateHierarchy> GetListHierarchy()
        {
            var list = new List<MDOrganOfStateHierarchy>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMDOrganOfStateListHierarchy", CommandType.StoredProcedure, new List<SqlParameter> { });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDOrganOfStateHierarchy
                            {
                                OrganOfStateID = d.Field<int>("OrganOfStateID"),
                                OrganOfStateName = d.Field<string>("OrganOfStateName"),
                                SupplierSubClassificationID = d.Field<int>("SupplierSubClassificationID"),
                                SupplierSubClassificationName = d.Field<string>("SupplierSubClassificationName"),
                                SupplierClassificationID = d.Field<int>("SupplierClassificationID"),
                                SupplierClassificationName = d.Field<string>("SupplierClassificationName"),
                                WorkflowGroupName = d.Field<string>("GroupName"),
                                WorkflowGroupId = d.Field<int?>("WorkflowGroupId")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOrganOfState.GetMDOrganOfStateListHierarchy");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOrganOfStateDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OrganOfStateID)
                });

                if (dt.Rows.Count > 0)
                {
                    Name = dt.GetDataCellValue(0, "Name");
                    //ProvinceID = (dt.Rows[0]["ProvinceID"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "ProvinceID"));
                    //PFMASchedule = (dt.Rows[0]["PFMASchedule"] == DBNull.Value) ? 0 : int.Parse(dt.GetDataCellValue(0, "PFMASchedule"));
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDOrganOfState.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}