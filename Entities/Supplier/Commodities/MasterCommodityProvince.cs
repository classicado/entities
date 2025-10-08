using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterCommodityProvince : EntityBase
    {
        #region Properties

        public int MasterCommodityProvinceID { get; set; }
        public int MasterCommodityID { get; set; }
        public int ProvinceID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterCommodityProvince
        /// </summary>
        /// <returns></returns>
        public void SelectMasterCommodityProvinceDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityProvinceDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityProvinceID", SqlDbType.Int, MasterCommodityProvinceID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterCommodityProvinceID = dt.GetDataCellValue(0, "MasterCommodityProvinceID").ToInt32();
                    MasterCommodityID = dt.GetDataCellValue(0, "MasterCommodityID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityProvince.SelectMasterCommodityProvinceDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterCommodityProvince for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterCommodityProvince> GetMasterCommodityProvinceList(string searchValue)
        {
            List<MasterCommodityProvince> list = new List<MasterCommodityProvince>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityProvinceList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterCommodityProvince
                            {
                                MasterCommodityProvinceID = d.Field<int>("MasterCommodityProvinceID"),
                                MasterCommodityID = d.Field<int>("MasterCommodityID"),
                                ProvinceID = d.Field<int>("ProvinceID"),

                            }).ToList<MasterCommodityProvince>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityProvince.SelectMasterCommodityProvinceListSearch");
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
        /// Inserts or updates the specified MasterCommodityProvince
        /// </summary>
        public void AddUpdateMasterCommodityProvince()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodityProvince", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityProvinceID", SqlDbType.Int, MasterCommodityProvinceID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("MasterCommodityProvinceIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterCommodityProvinceIDOUT"].Value != DBNull.Value)
                    {
                        MasterCommodityProvinceID = (int)sqlManager.CurrentCommand.Parameters["MasterCommodityProvinceIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityProvince.InsertUpdateMasterCommodityProvince");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterCommodityProvince
        /// </summary>
        public void DeleteMasterCommodityProvince()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterCommodityProvince", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityProvince.DeleteMasterCommodityProvince");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}