using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class BulkFileJob : EntityBase 
    {
        #region Properties

        public int BulkFileJobID { get; set; }
        public DateTime StartTime { get; set; }
        public DateTime EndTime { get; set; }
        public string Trigger { get; set; }
        public int TotalSuppliersCount { get; set; }
        public int TotalBulkFileCount { get; set; }
        public string Status { get; set; }
        public string ErrorMessage { get; set; }
        public DateTime CreatedDate { get; set; }

        public int BatchSize { get; set; }
        public int BulkFileLimit { get; set; }
        public string BulkType { get; set; }
        public string BulkFileVersion { get; set; }
        public DateTime BulkFileDate { get; set; }
        #endregion



        #region Start the Job
        /// <summary>
        /// Setups data into all the tables need for bulk
        /// </summary>
        /// <returns></returns>
        public void StartBulkFileJob()
        {
            try
            {
                sqlManager.CommandTimeout = 5000;
                sqlManager.ExcecuteNonQuery("StartBulkFileJob", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID), 
                    SQL.SQLParameter("Trigger", SqlDbType.VarChar, Trigger),
                    SQL.SQLParameter("BatchSize", SqlDbType.Int, BatchSize),
                    SQL.SQLParameter("BulkFileLimit", SqlDbType.Int, BulkFileLimit),
                    SQL.SQLParameter("BulkType", SqlDbType.VarChar, BulkType),
                    SQL.SQLParameter("Version", SqlDbType.VarChar, BulkFileVersion),
                    SQL.SQLParameter("Date", SqlDbType.DateTime, BulkFileDate),
                    SQL.SQLParameter("BulkFileJobIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("TotalBulkFileCountOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["BulkFileJobIDOut"].Value != DBNull.Value)
                    {
                        BulkFileJobID = (int)sqlManager.CurrentCommand.Parameters["BulkFileJobIDOut"].Value; 
                        TotalBulkFileCount = (int)sqlManager.CurrentCommand.Parameters["TotalBulkFileCountOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileJob.InsertUpdateBulkFileJob");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

        }
        #endregion

        


        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedBulkFileJob
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileJobDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BulkFileJobID = dt.GetDataCellValue(0, "BulkFileJobID").ToInt32();
                    StartTime = dt.GetDataCellValue(0, "StartTime").ToDateTime();
                    EndTime = dt.GetDataCellValue(0, "EndTime").ToDateTime();
                    Trigger = dt.GetDataCellValue(0, "Trigger");
                    TotalSuppliersCount = dt.GetDataCellValue(0, "TotalSuppliersCount").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    ErrorMessage = dt.GetDataCellValue(0, "ErrorMessage");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileJob.SelectBulkFileJobDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all BulkFileJob for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<BulkFileJob> GetListSearch(string searchValue)
        {
            List<BulkFileJob> list = new List<BulkFileJob>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileJobListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BulkFileJob
                            {
                                BulkFileJobID = d.Field<int>("BulkFileJobID"),
                                StartTime = d.Field<DateTime>("StartTime"),
                                EndTime = d.Field<DateTime>("EndTime"),
                                Trigger = d.Field<string>("Trigger"),
                                TotalSuppliersCount = d.Field<int>("TotalSuppliersCount"),
                                Status = d.Field<string>("Status"),
                                ErrorMessage = d.Field<string>("ErrorMessage"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                
                            }).ToList<BulkFileJob>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileJob.SelectBulkFileJobListSearch");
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
        /// Inserts or updates the specified BulkFileJob
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateBulkFileJob", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID),
                    SQL.SQLParameter("StartTime", SqlDbType.DateTime, StartTime),
                    SQL.SQLParameter("EndTime", SqlDbType.DateTime, EndTime),
                    SQL.SQLParameter("Trigger", SqlDbType.VarChar, Trigger),
                    SQL.SQLParameter("TotalSuppliersCount", SqlDbType.Int, TotalSuppliersCount),
                    SQL.SQLParameter("Status", SqlDbType.VarChar, Status),
                    SQL.SQLParameter("ErrorMessage", SqlDbType.VarChar, ErrorMessage),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("BulkFileJobIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BulkFileJobIDOut"].Value != DBNull.Value)
                        {
                            BulkFileJobID = (int)sqlManager.CurrentCommand.Parameters["BulkFileJobIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileJob.InsertUpdateBulkFileJob");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified BulkFileJob
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteBulkFileJob", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileJobID", SqlDbType.Int, BulkFileJobID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileJob.DeleteBulkFileJob");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}