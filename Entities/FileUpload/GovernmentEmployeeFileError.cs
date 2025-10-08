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
    public class GovernmentEmployeeFileError : EntityBase
    {
        #region Properties

        public int GovernmentEmployeeFileErrorID { get; set; }
        public Guid GovernmentEmployeeFileID { get; set; }
        public int MDGovernmentEmployeeErrorTypeID { get; set; }
        public int MDGovernmentEmployeeErrorID { get; set; }
        public int RowNumber { get; set; }
        public DateTime ErrorDate { get; set; }
        public string ErrorName { get; set; }
        public string ErrorTypeName { get; set; }
        public string FileName { get; set; }

        #endregion

        public GovernmentEmployeeFileError()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployeeFileError
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFileErrorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileErrorID", SqlDbType.Int, GovernmentEmployeeFileErrorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    GovernmentEmployeeFileErrorID = dt.GetDataCellValue(0, "GovernmentEmployeeFileErrorID").ToInt32();
                    GovernmentEmployeeFileID = Guid.Parse(dt.GetDataCellValue(0, "GovernmentEmployeeFileID"));
                    MDGovernmentEmployeeErrorTypeID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorTypeID").ToInt32();
                    MDGovernmentEmployeeErrorID = dt.GetDataCellValue(0, "MDGovernmentEmployeeErrorID").ToInt32();
                    RowNumber = dt.GetDataCellValue(0, "RowNumber").ToInt32();
                    ErrorDate = dt.GetDataCellValue(0, "ErrorDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileError.SelectGovernmentEmployeeFileErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployeeFileError for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployeeFileError> GetListSearch(string searchValue, int governmentTypeID)
        {
            List<GovernmentEmployeeFileError> list = new List<GovernmentEmployeeFileError>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeFileErrorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployeeFileError
                            {
                                GovernmentEmployeeFileErrorID = d.Field<int>("GovernmentEmployeeFileErrorID"),
                                GovernmentEmployeeFileID = d.Field<Guid>("GovernmentEmployeeFileID"),
                                MDGovernmentEmployeeErrorTypeID = d.Field<int>("MDGovernmentEmployeeErrorTypeID"),
                                MDGovernmentEmployeeErrorID = d.Field<int>("MDGovernmentEmployeeErrorID"),
                                RowNumber = d.Field<int>("RowNumber"),
                                ErrorDate = d.Field<DateTime>("ErrorDate"),
                                ErrorName = d.Field<string>("ErrorName"),
                                FileName = d.Field<string>("FileName"),
                                ErrorTypeName = d.Field<string>("ErrorTypeName"),
                            }).ToList<GovernmentEmployeeFileError>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileError.SelectGovernmentEmployeeFileErrorListSearch");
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
        /// Inserts or updates the specified GovernmentEmployeeFileError
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateGovernmentEmployeeFileError", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployeeFileErrorID", SqlDbType.Int, GovernmentEmployeeFileErrorID),
                    SQL.SQLParameter("GovernmentEmployeeFileID", SqlDbType.UniqueIdentifier, GovernmentEmployeeFileID),
                    SQL.SQLParameter("MDGovernmentEmployeeErrorTypeID", SqlDbType.Int, MDGovernmentEmployeeErrorTypeID),
                    SQL.SQLParameter("MDGovernmentEmployeeErrorID", SqlDbType.Int, MDGovernmentEmployeeErrorID),
                    SQL.SQLParameter("RowNumber", SqlDbType.Int, RowNumber),
                    SQL.SQLParameter("ErrorDate", SqlDbType.DateTime, ErrorDate),
                    SQL.SQLParameter("GovernmentEmployeeFileErrorIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileErrorIDOut"].Value != DBNull.Value)
                        {
                            GovernmentEmployeeFileErrorID = (int)sqlManager.CurrentCommand.Parameters["GovernmentEmployeeFileErrorIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileError.InsertUpdateGovernmentEmployeeFileError");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified GovernmentEmployeeFileError
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteGovernmentEmployeeFileError", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeFileErrorID", SqlDbType.Int, GovernmentEmployeeFileErrorID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployeeFileError.DeleteGovernmentEmployeeFileError");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}