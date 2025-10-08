using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class Log : EntityBase
    {
        #region Properties
        public Int64 LogId { get; set; }
        public DateTime Date { get; set; }
        public string IPAddress { get; set; }
        public string OperatingSystem { get; set; }
        public string BrowserType { get; set; }
        public string BrowserVersion { get; set; }
        public string ScreenResulotion { get; set; }
        public string Thread { get; set; }
        public string Level { get; set; }
        public string Logger { get; set; }
        public string Message { get; set; }
        public string Exception { get; set; }
        public string ViewAction { get; set; }
        public string ServiceAction { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierRequestNumber { get; set; }
        public string Email { get; set; }
        public string CellphoneNumber { get; set; }
        public int RequestSupplierIdentificationId { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LogId", SqlDbType.BigInt, LogId)
				});

				if (dt.Rows.Count > 0)
				{
					LogId = Int64.Parse(dt.GetDataCellValue(0, "LogId"));
					Date = dt.GetDataCellValue(0, "Date").ToDateTime();
					IPAddress = dt.GetDataCellValue(0, "IPAddress");
					OperatingSystem = dt.GetDataCellValue(0, "OperatingSystem");
					BrowserType = dt.GetDataCellValue(0, "BrowserType");
					BrowserVersion = dt.GetDataCellValue(0, "BrowserVersion");
					ScreenResulotion = dt.GetDataCellValue(0, "ScreenResulotion");
					Thread = dt.GetDataCellValue(0, "Thread");
					Level = dt.GetDataCellValue(0, "Level");
					Logger = dt.GetDataCellValue(0, "Logger");
					Message = dt.GetDataCellValue(0, "Message");
					Exception = dt.GetDataCellValue(0, "Exception");
					ViewAction = dt.GetDataCellValue(0, "ViewAction");
					ServiceAction = dt.GetDataCellValue(0, "ServiceAction");
					SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
					SupplierRequestNumber = dt.GetDataCellValue(0, "SupplierRequestNumber");
					Email = dt.GetDataCellValue(0, "Email");
					CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
				}
			}
            catch (Exception ex)
            {
                //Only the log is allowed to throw in order to trigger event log - logging
                throw ex;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all Log for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<Log> GetListSearch(string searchValue)
        {
            List<Log> list = new List<Log>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new Log
							{
								LogId = d.Field<Int64>("LogId"),
								Date = d.Field<DateTime>("Date"),
								IPAddress = d.Field<string>("IPAddress"),
								OperatingSystem = d.Field<string>("OperatingSystem"),
								BrowserType = d.Field<string>("BrowserType"),
								BrowserVersion = d.Field<string>("BrowserVersion"),
								ScreenResulotion = d.Field<string>("ScreenResulotion"),
								Thread = d.Field<string>("Thread"),
								Level = d.Field<string>("Level"),
								Logger = d.Field<string>("Logger"),
								Message = d.Field<string>("Message"),
								Exception = d.Field<string>("Exception"),
								ViewAction = d.Field<string>("ViewAction"),
								ServiceAction = d.Field<string>("ServiceAction"),
								SupplierNumber = d.Field<string>("SupplierNumber"),
								SupplierRequestNumber = d.Field<string>("SupplierRequestNumber"),
								Email = d.Field<string>("Email"),
								CellphoneNumber = d.Field<string>("CellphoneNumber"),
								
							}).ToList<Log>();
				}
			}
            catch (Exception ex)
            {
                //Only the log is allowed to throw in order to trigger event log - logging
                throw ex;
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
        /// Inserts or updates the specified Log
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLog", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("LogId", SqlDbType.BigInt, LogId),
					SQL.SQLParameter("Date", SqlDbType.DateTime, Date),
					SQL.SQLParameter("IPAddress", SqlDbType.VarChar, IPAddress),
					SQL.SQLParameter("OperatingSystem", SqlDbType.VarChar, OperatingSystem),
					SQL.SQLParameter("BrowserType", SqlDbType.VarChar, BrowserType),
					SQL.SQLParameter("BrowserVersion", SqlDbType.VarChar, BrowserVersion),
					SQL.SQLParameter("ScreenResulotion", SqlDbType.VarChar, ScreenResulotion),
					SQL.SQLParameter("Thread", SqlDbType.VarChar, Thread),
					SQL.SQLParameter("Level", SqlDbType.VarChar, Level),
					SQL.SQLParameter("Logger", SqlDbType.VarChar, Logger),
					SQL.SQLParameter("Message", SqlDbType.VarChar, Message),
					SQL.SQLParameter("Exception", SqlDbType.VarChar, Exception),
					SQL.SQLParameter("ViewAction", SqlDbType.VarChar, ViewAction),
					SQL.SQLParameter("ServiceAction", SqlDbType.VarChar, ServiceAction),
					SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
					SQL.SQLParameter("SupplierRequestNumber", SqlDbType.VarChar, SupplierRequestNumber),
					SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
					SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
					SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId),
					SQL.SQLParameter("LogIdOut", SqlDbType.BigInt, 8, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["LogIdOut"].Value != DBNull.Value)
					{
						LogId = (Int64)sqlManager.CurrentCommand.Parameters["LogIdOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                //Only the log is allowed to throw in order to trigger event log - logging
                throw ex;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified Log
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLog", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("LogId", SqlDbType.BigInt, LogId)
				});
			}
            catch (Exception ex)
            {
                //Only the log is allowed to throw in order to trigger event log - logging
                throw ex;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}