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
    public class SupplierOrdersFileStatus : EntityBase
    {
        #region Properties

        public int SupplierOrdersFileStatusID { get; set; }
        public Guid SupplierOrdersFileID { get; set; }
        public int MDSupplierOrdersFileStatusID { get; set; }
        public DateTime ActionDate { get; set; }
        public string StatusName { get; set; }
        public string FileName { get; set; }

        #endregion

        public SupplierOrdersFileStatus()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSupplierOrdersFileStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFileStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileStatusID", SqlDbType.Int, SupplierOrdersFileStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierOrdersFileStatusID = dt.GetDataCellValue(0, "SupplierOrdersFileStatusID").ToInt32();
                    SupplierOrdersFileID = Guid.Parse(dt.GetDataCellValue(0, "SupplierOrdersFileID"));
                    MDSupplierOrdersFileStatusID = dt.GetDataCellValue(0, "MDSupplierOrdersFileStatusID").ToInt32();
                    ActionDate = dt.GetDataCellValue(0, "ActionDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileStatus.SelectSupplierOrdersFileStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierOrdersFileStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierOrdersFileStatus> GetListSearch(string searchValue, int governmentTypeID)
        {
            List<SupplierOrdersFileStatus> list = new List<SupplierOrdersFileStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOrdersFileStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, governmentTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierOrdersFileStatus
                            {
                                SupplierOrdersFileStatusID = d.Field<int>("SupplierOrdersFileStatusID"),
                                SupplierOrdersFileID = d.Field<Guid>("SupplierOrdersFileID"),
                                MDSupplierOrdersFileStatusID = d.Field<int>("MDSupplierOrdersFileStatusID"),
                                ActionDate = d.Field<DateTime>("ActionDate"),
                                StatusName = d.Field<string>("StatusName"),
                                FileName = d.Field<string>("FileName"),
                            }).ToList<SupplierOrdersFileStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileStatus.SelectSupplierOrdersFileStatusListSearch");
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
        /// Inserts or updates the specified SupplierOrdersFileStatus
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierOrdersFileStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierOrdersFileStatusID", SqlDbType.Int, SupplierOrdersFileStatusID),
                    SQL.SQLParameter("SupplierOrdersFileID", SqlDbType.UniqueIdentifier, SupplierOrdersFileID),
                    SQL.SQLParameter("MDSupplierOrdersFileStatusID", SqlDbType.Int, MDSupplierOrdersFileStatusID),
                    SQL.SQLParameter("ActionDate", SqlDbType.DateTime, ActionDate),
                    SQL.SQLParameter("SupplierOrdersFileStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SupplierOrdersFileStatusIDOut"].Value != DBNull.Value)
                        {
                            SupplierOrdersFileStatusID = (int)sqlManager.CurrentCommand.Parameters["SupplierOrdersFileStatusIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileStatus.InsertUpdateSupplierOrdersFileStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SupplierOrdersFileStatus
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierOrdersFileStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierOrdersFileStatusID", SqlDbType.Int, SupplierOrdersFileStatusID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.SupplierOrdersFileStatus.DeleteSupplierOrdersFileStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}