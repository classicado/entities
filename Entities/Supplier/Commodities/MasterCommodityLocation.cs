using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterCommodityLocation : EntityBase
    {
        #region Properties

        public Int64 MasterCommodityLocationID { get; set; }
        public int MasterCommodityID { get; set; }
        public int DistrictID { get; set; }
        public int WardID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterCommodityLocation
        /// </summary>
        /// <returns></returns>
        public void SelectMasterCommodityLocationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityLocationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityLocationID", SqlDbType.BigInt, MasterCommodityLocationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterCommodityLocationID = Int64.Parse(dt.GetDataCellValue(0, "MasterCommodityLocationID"));
                    MasterCommodityID = dt.GetDataCellValue(0, "MasterCommodityID").ToInt32();
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();
                    WardID = dt.GetDataCellValue(0, "WardID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityLocation.SelectMasterCommodityLocationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterCommodityLocation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterCommodityLocation> GetMasterCommodityLocationList(string searchValue)
        {
            List<MasterCommodityLocation> list = new List<MasterCommodityLocation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityLocationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterCommodityLocation
                            {
                                MasterCommodityLocationID = d.Field<Int64>("MasterCommodityLocationID"),
                                MasterCommodityID = d.Field<int>("MasterCommodityID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID"),

                            }).ToList<MasterCommodityLocation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityLocation.SelectMasterCommodityLocationListSearch");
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
        /// Inserts or updates the specified MasterCommodityLocation
        /// </summary>
        public void AddUpdateMasterCommodityLocation()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodityLocation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityLocationID", SqlDbType.BigInt, MasterCommodityLocationID),
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("MasterCommodityLocationIDOUT", SqlDbType.BigInt, 8, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterCommodityLocationIDOUT"].Value != DBNull.Value)
                    {
                        MasterCommodityLocationID = (Int64)sqlManager.CurrentCommand.Parameters["MasterCommodityLocationIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityLocation.InsertUpdateMasterCommodityLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterCommodityLocation
        /// </summary>
        public void DeleteMasterCommodityLocation()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterCommodityLocation", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityLocation.DeleteMasterCommodityLocation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}