using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class GovernmentEmployeeFileStatus : EntityBase
    {
        #region Properties

        public int GovernmentEmployeeFileStatusID { get; set; }
        public Guid GovernmentEmployeeFileID { get; set; }
        public int MDGovernmentEmployeeFileStatusID { get; set; }
        public DateTime ActionDate { get; set; }
        public string StatusName { get; set; }
        public string FileName { get; set; }

        #endregion

        public GovernmentEmployeeFileStatus()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployeeFileStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFileStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileStatusID", SqlDbType.Int, GovernmentEmployeeFileStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    GovernmentEmployeeFileStatusID = dt.GetDataCellValue(0, "GovernmentEmployeeFileStatusID").ToInt32();
                    GovernmentEmployeeFileID = Guid.Parse(dt.GetDataCellValue(0, "GovernmentEmployeeFileID"));
                    MDGovernmentEmployeeFileStatusID = dt.GetDataCellValue(0, "MDGovernmentEmployeeFileStatusID").ToInt32();
                    ActionDate = dt.GetDataCellValue(0, "ActionDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileStatus.SelectGovernmentEmployeeFileStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployeeFileStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployeeFileStatus> GetListSearch(string searchValue, int governmentTypeID)
        {
            List<GovernmentEmployeeFileStatus> list = new List<GovernmentEmployeeFileStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFileStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployeeFileStatus
                            {
                                GovernmentEmployeeFileStatusID = d.Field<int>("GovernmentEmployeeFileStatusID"),
                                GovernmentEmployeeFileID = d.Field<Guid>("GovernmentEmployeeFileID"),
                                MDGovernmentEmployeeFileStatusID = d.Field<int>("MDGovernmentEmployeeFileStatusID"),
                                ActionDate = d.Field<DateTime>("ActionDate"),
                                StatusName = d.Field<string>("StatusName"),
                                FileName = d.Field<string>("FileName"),
                            }).ToList<GovernmentEmployeeFileStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileStatus.SelectGovernmentEmployeeFileStatusListSearch");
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
        /// Inserts or updates the specified GovernmentEmployeeFileStatus
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateGovernmentEmployeeFileStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployeeFileStatusID", SqlDbType.Int, GovernmentEmployeeFileStatusID),
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("MDGovernmentEmployeeFileStatusID", SqlDbType.Int, MDGovernmentEmployeeFileStatusID),
                    SQL.SQLParameter("ActionDate", SqlDbType.DateTime, ActionDate),
                    SQL.SQLParameter("GovernmentEmployeeFileStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileStatusIDOut"].Value != DBNull.Value)
                        {
                            GovernmentEmployeeFileStatusID = (int)sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileStatusIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileStatus.InsertUpdateGovernmentEmployeeFileStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified GovernmentEmployeeFileStatus
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteGovernmentEmployeeFileStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileStatusID", SqlDbType.Int, GovernmentEmployeeFileStatusID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileStatus.DeleteGovernmentEmployeeFileStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}