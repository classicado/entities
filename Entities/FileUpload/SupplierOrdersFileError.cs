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
    public class SupplierOrdersFileError : EntityBase
    {
        #region Properties

        public int SupplierOrdersFileErrorID { get; set; }
        public Guid SupplierOrdersFileID { get; set; }
        public int MDSupplierOrdersErrorTypeID { get; set; }
        public int MDSupplierOrdersErrorID { get; set; }
        public int RowNumber { get; set; }
        public DateTime ErrorDate { get; set; }
        public string ErrorName { get; set; }
        public string ErrorTypeName { get; set; }
        public string FileName { get; set; }

        #endregion

        public SupplierOrdersFileError()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSupplierOrdersFileError
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFileErrorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileErrorID", SqlDbType.Int, SupplierOrdersFileErrorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierOrdersFileErrorID = dt.GetDataCellValue(0, "SupplierOrdersFileErrorID").ToInt32();
                    SupplierOrdersFileID = Guid.Parse(dt.GetDataCellValue(0, "SupplierOrdersFileID"));
                    MDSupplierOrdersErrorTypeID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorTypeID").ToInt32();
                    MDSupplierOrdersErrorID = dt.GetDataCellValue(0, "MDSupplierOrdersErrorID").ToInt32();
                    RowNumber = dt.GetDataCellValue(0, "RowNumber").ToInt32();
                    ErrorDate = dt.GetDataCellValue(0, "ErrorDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileError.SelectSupplierOrdersFileErrorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierOrdersFileError for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierOrdersFileError> GetListSearch(string searchValue, int governmentTypeID)
        {
            List<SupplierOrdersFileError> list = new List<SupplierOrdersFileError>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFileErrorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierOrdersFileError
                            {
                                SupplierOrdersFileErrorID = d.Field<int>("SupplierOrdersFileErrorID"),
                                SupplierOrdersFileID = d.Field<Guid>("SupplierOrdersFileID"),
                                MDSupplierOrdersErrorTypeID = d.Field<int>("MDSupplierOrdersErrorTypeID"),
                                MDSupplierOrdersErrorID = d.Field<int>("MDSupplierOrdersErrorID"),
                                RowNumber = d.Field<int>("RowNumber"),
                                ErrorDate = d.Field<DateTime>("ErrorDate"),
                                ErrorName = d.Field<string>("ErrorName"),
                                FileName = d.Field<string>("FileName"),
                                ErrorTypeName = d.Field<string>("ErrorTypeName"),
                            }).ToList<SupplierOrdersFileError>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileError.SelectSupplierOrdersFileErrorListSearch");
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
        /// Inserts or updates the specified SupplierOrdersFileError
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierOrdersFileError", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierOrdersFileErrorID", SqlDbType.Int, SupplierOrdersFileErrorID),
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("MDSupplierOrdersErrorTypeID", SqlDbType.Int, MDSupplierOrdersErrorTypeID),
                    SQL.SQLParameter("MDSupplierOrdersErrorID", SqlDbType.Int, MDSupplierOrdersErrorID),
                    SQL.SQLParameter("RowNumber", SqlDbType.Int, RowNumber),
                    SQL.SQLParameter("ErrorDate", SqlDbType.DateTime, ErrorDate),
                    SQL.SQLParameter("SupplierOrdersFileErrorIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SupplierOrdersFileErrorIDOut"].Value != DBNull.Value)
                        {
                            SupplierOrdersFileErrorID = (int)sqlManager.CurrentCommand.Parameters["SupplierOrdersFileErrorIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileError.InsertUpdateSupplierOrdersFileError");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SupplierOrdersFileError
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierOrdersFileError", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileErrorID", SqlDbType.Int, SupplierOrdersFileErrorID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileError.DeleteSupplierOrdersFileError");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}