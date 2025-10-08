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
    public class GovernmentEmployer : EntityBase
    {
        #region Properties

        public int GovernmentEmployerID { get; set; }
        public int MDGovernmentTypeID { get; set; }
        public string LegalName { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        public bool RecordExsists { get; set; }

        #endregion

        public GovernmentEmployer()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployer
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployerDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployerID", SqlDbType.Int, GovernmentEmployerID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    GovernmentEmployerID = dt.GetDataCellValue(0, "GovernmentEmployerID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployer.SelectGovernmentEmployerDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployer
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByTypeID()
        {
            RecordExsists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployerDetailsByTypeID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExsists = true;
                    GovernmentEmployerID = dt.GetDataCellValue(0, "GovernmentEmployerID").ToInt32();
                    MDGovernmentTypeID = dt.GetDataCellValue(0, "MDGovernmentTypeID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployer.GetGovernmentEmployerDetailsByTypeID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployer for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployer> GetListSearch(string searchValue)
        {
            List<GovernmentEmployer> list = new List<GovernmentEmployer>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployerListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployer
                            {
                                GovernmentEmployerID = d.Field<int>("GovernmentEmployerID"),
                                MDGovernmentTypeID = d.Field<int>("MDGovernmentTypeID"),
                                LegalName = d.Field<string>("LegalName"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                
                            }).ToList<GovernmentEmployer>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployer.SelectGovernmentEmployerListSearch");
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
        /// Inserts or updates the specified GovernmentEmployer
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateGovernmentEmployer", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployerID", SqlDbType.Int, GovernmentEmployerID),
                    SQL.SQLParameter("MDGovernmentTypeID", SqlDbType.Int, MDGovernmentTypeID),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("GovernmentEmployerIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["GovernmentEmployerIDOut"].Value != DBNull.Value)
                        {
                            GovernmentEmployerID = (int)sqlManager.CurrentCommand.Parameters["GovernmentEmployerIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployer.InsertUpdateGovernmentEmployer");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified GovernmentEmployer
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteGovernmentEmployer", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployerID", SqlDbType.Int, GovernmentEmployerID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployer.DeleteGovernmentEmployer");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}