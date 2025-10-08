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
    public class SystemStatisticsLogging : EntityBase
    {
        #region Properties

        public DateTime DateStatisticsLogged { get; set; }
        public int Users { get; set; }
        public int UsersActive { get; set; }
        public int UsersLoggedIn { get; set; }
        public int RequestRecords { get; set; }
        public int RequestRecordsClosed { get; set; }
        public int RequestRecordsActive { get; set; }
        public int MasterRecords { get; set; }
        public int NonMasterRequests { get; set; }
        public int LogEntries { get; set; }
        public int SupportRequests { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemStatisticsLogging
        /// </summary>
        /// <returns></returns>
        public SystemStatsResponse SelectSystemStatisticsLoggingDetails()
        {

            SystemStatsResponse SystemStats = new SystemStatsResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemStatisticsLoggingDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    SystemStats.DateStatisticsLogged = dt.GetDataCellValue(0, "DateStatisticsLogged").ToDateTime();
                    SystemStats.Users = dt.GetDataCellValue(0, "Users").ToInt32();
                    SystemStats.UsersActive = dt.GetDataCellValue(0, "UsersActive").ToInt32();
                    SystemStats.UsersLoggedIn = dt.GetDataCellValue(0, "UsersLoggedIn").ToInt32();
                    SystemStats.RequestRecords = dt.GetDataCellValue(0, "RequestRecords").ToInt32();
                    SystemStats.RequestRecordsClosed = dt.GetDataCellValue(0, "RequestRecordsClosed").ToInt32();
                    SystemStats.RequestRecordsActive = dt.GetDataCellValue(0, "RequestRecordsActive").ToInt32();
                    SystemStats.MasterRecords = dt.GetDataCellValue(0, "MasterRecords").ToInt32();
                    SystemStats.NonMasterRequests = dt.GetDataCellValue(0, "NonMasterRequests").ToInt32();
                    SystemStats.LogEntries = dt.GetDataCellValue(0, "LogEntries").ToInt32();
                    SystemStats.SupportRequests = dt.GetDataCellValue(0, "SupportRequests").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemStatisticsLogging.SelectSystemStatisticsLoggingDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return SystemStats;
        }

        /// <summary>
        /// Selects a list of all SystemStatisticsLogging for the search criteria
        /// </summary>
        /// <returns></returns>
        public SystemStatisticsLogging GetSystemStatisticsLoggingListSearch(string searchValue)
        {
            SystemStatisticsLogging stats = new SystemStatisticsLogging();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemStatisticsLoggingListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    DateStatisticsLogged = dt.GetDataCellValue(0, "DateStatisticsLogged").ToDateTime();
                    Users = dt.GetDataCellValue(0, "Users").ToInt32();
                    UsersActive = dt.GetDataCellValue(0, "UsersActive").ToInt32();
                    UsersLoggedIn = dt.GetDataCellValue(0, "UsersLoggedIn").ToInt32();
                    RequestRecords = dt.GetDataCellValue(0, "RequestRecords").ToInt32();
                    RequestRecordsClosed = dt.GetDataCellValue(0, "RequestRecordsClosed").ToInt32();
                    RequestRecordsActive = dt.GetDataCellValue(0, "RequestRecordsActive").ToInt32();
                    MasterRecords = dt.GetDataCellValue(0, "MasterRecords").ToInt32();
                    NonMasterRequests = dt.GetDataCellValue(0, "NonMasterRequests").ToInt32();
                    LogEntries = dt.GetDataCellValue(0, "LogEntries").ToInt32();
                    SupportRequests = dt.GetDataCellValue(0, "SupportRequests").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemStatisticsLogging.SelectSystemStatisticsLoggingListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return stats;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified SystemStatisticsLogging
        /// </summary>
        public void AddUpdateSystemStatisticsLogging()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSystemStatisticsLogging", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("DateStatisticsLogged", SqlDbType.DateTime, DateStatisticsLogged),
                    SQL.SQLParameter("Users", SqlDbType.Int, Users),
                    SQL.SQLParameter("UsersActive", SqlDbType.Int, UsersActive),
                    SQL.SQLParameter("UsersLoggedIn", SqlDbType.Int, UsersLoggedIn),
                    SQL.SQLParameter("RequestRecords", SqlDbType.Int, RequestRecords),
                    SQL.SQLParameter("RequestRecordsClosed", SqlDbType.Int, RequestRecordsClosed),
                    SQL.SQLParameter("RequestRecordsActive", SqlDbType.Int, RequestRecordsActive),
                    SQL.SQLParameter("MasterRecords", SqlDbType.Int, MasterRecords),
                    SQL.SQLParameter("NonMasterRequests", SqlDbType.Int, NonMasterRequests),
                    SQL.SQLParameter("LogEntries", SqlDbType.Int, LogEntries),
                    SQL.SQLParameter("SupportRequests", SqlDbType.Int, SupportRequests),
                    SQL.SQLParameter("DateStatisticsLoggedOut", SqlDbType.DateTime, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["DateStatisticsLoggedOut"].Value != DBNull.Value)
                    {
                        DateStatisticsLogged = (DateTime)sqlManager.CurrentCommand.Parameters["DateStatisticsLoggedOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemStatisticsLogging.InsertUpdateSystemStatisticsLogging");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemStatisticsLogging
        /// </summary>
        public void DeleteSystemStatisticsLogging()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSystemStatisticsLogging", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("DateStatisticsLogged", SqlDbType.DateTime, DateStatisticsLogged)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemStatisticsLogging.DeleteSystemStatisticsLogging");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}