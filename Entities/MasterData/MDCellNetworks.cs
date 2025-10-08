using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDCellNetworks : EntityBase
    {
        #region Properties
        public int NetworkID { get; set; }
        public string Description { get; set; }
        public string NetworkCode { get; set; }
        public string EventCode { get; set; }
        public int CountryID { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCellNetworks
        /// </summary>
        /// <returns></returns>
        public void SelectMDCellNetworksDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCellNetworksDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("NetworkID", SqlDbType.Int, NetworkID)
                });

                if (dt.Rows.Count > 0)
                {
                    NetworkID = dt.GetDataCellValue(0, "NetworkID").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    NetworkCode = dt.GetDataCellValue(0, "NetworkCode");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworks.SelectMDCellNetworksDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDCellNetworks for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDCellNetworks> GetMDCellNetworksListSearch(string searchValue)
        {
            List<MDCellNetworks> list = new List<MDCellNetworks>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCellNetworksListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCellNetworks
                            {
                                NetworkID = d.Field<int>("NetworkID"),
                                Description = d.Field<string>("Description"),
                                NetworkCode = d.Field<string>("NetworkCode"),
                                EventCode = d.Field<string>("EventCode"),
                                CountryID = d.Field<int>("CountryID"),

                            }).ToList<MDCellNetworks>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworks.SelectMDCellNetworksListSearch");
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
        /// Inserts or updates the specified MDCellNetworks
        /// </summary>
        public void AddUpdateMDCellNetworks()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDCellNetworks", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("NetworkID", SqlDbType.Int, NetworkID),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("NetworkCode", SqlDbType.VarChar, NetworkCode),
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("NetworkIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["NetworkIDOut"].Value != DBNull.Value)
                    {
                        NetworkID = (int)sqlManager.CurrentCommand.Parameters["NetworkIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworks.InsertUpdateMDCellNetworks");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDCellNetworks
        /// </summary>
        public void DeleteMDCellNetworks()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDCellNetworks", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("NetworkID", SqlDbType.Int, NetworkID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworks.DeleteMDCellNetworks");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
