using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterCommodityGroup : EntityBase
    {
        #region Properties

        public int MasterCommodityGroupID { get; set; }
        public int MasterCommodityID { get; set; }
        public string CommodityFamilyCode { get; set; }
        public string CommodityCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterCommodityGroup
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityGroupDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    MasterCommodityGroupID = dt.GetDataCellValue(0, "MasterCommodityGroupID").ToInt32();
                    MasterCommodityID = dt.GetDataCellValue(0, "MasterCommodityID").ToInt32();
                    CommodityFamilyCode = dt.GetDataCellValue(0, "CommodityFamilyCode");
                    CommodityCode = dt.GetDataCellValue(0, "CommodityCode");

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityGroup.SelectMasterCommodityGroupDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterCommodityGroup for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterCommodityGroup> GetListSearch(string searchValue)
        {
            List<MasterCommodityGroup> list = new List<MasterCommodityGroup>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityGroupListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterCommodityGroup
                            {
                                MasterCommodityGroupID = d.Field<int>("MasterCommodityGroupID"),
                                MasterCommodityID = d.Field<int>("MasterCommodityID"),
                                CommodityFamilyCode = d.Field<string>("CommodityFamilyCode"),
                                CommodityCode = d.Field<string>("CommodityCode"),

                            }).ToList<MasterCommodityGroup>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityGroup.SelectMasterCommodityGroupListSearch");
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
        /// Inserts or updates the specified MasterCommodityGroup
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityGroupID", SqlDbType.Int, MasterCommodityGroupID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("CommodityFamilyCode", SqlDbType.VarChar, CommodityFamilyCode),
                    SQL.SQLParameter("CommodityCode", SqlDbType.VarChar, CommodityCode),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityGroup.InsertUpdateMasterCommodityGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterCommodityGroup
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterCommodityGroup", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityGroup.DeleteMasterCommodityGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}