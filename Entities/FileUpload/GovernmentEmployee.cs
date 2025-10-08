using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;
using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Request;

namespace CentralSupplierDatabase.Entities.FileUpload
{
    public class GovernmentEmployee : EntityBase
    {
        #region Properties

        public int GovernmentEmployeeID { get; set; }
        public int GovernmentEmployerID { get; set; }
        public string EmployeeNumber { get; set; }
        public string IdentificationNumber { get; set; }
        public string Initials { get; set; }
        public string Name { get; set; }
        public string Lastname { get; set; }
        public string Designation { get; set; }
        public int MDRelationshipID { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        public GovernmentEmployee()
        {
            sqlManager = new SqlDataManager("DBUploads", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployee
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeID", SqlDbType.Int, GovernmentEmployeeID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    GovernmentEmployeeID = dt.GetDataCellValue(0, "GovernmentEmployeeID").ToInt32();
                    GovernmentEmployerID = dt.GetDataCellValue(0, "GovernmentEmployerID").ToInt32();
                    EmployeeNumber = dt.GetDataCellValue(0, "EmployeeNumber");
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    Initials = dt.GetDataCellValue(0, "Initials");
                    Name = dt.GetDataCellValue(0, "Name");
                    Lastname = dt.GetDataCellValue(0, "Lastname");
                    Designation = dt.GetDataCellValue(0, "Designation");
                    MDRelationshipID = dt.GetDataCellValue(0, "MDRelationshipID").ToInt32();
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    EndDate = dt.GetDataCellValue(0, "EndDate").ToDateTime();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.SelectGovernmentEmployeeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployee
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByEmpNumber()
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeDetailsByEmpNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EmployeeNumber", SqlDbType.VarChar, EmployeeNumber),
                    SQL.SQLParameter("GovernmentEmployerID", SqlDbType.Int, GovernmentEmployerID)

                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    GovernmentEmployeeID = dt.GetDataCellValue(0, "GovernmentEmployeeID").ToInt32();
                    GovernmentEmployerID = dt.GetDataCellValue(0, "GovernmentEmployerID").ToInt32();
                    EmployeeNumber = dt.GetDataCellValue(0, "EmployeeNumber");
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    Initials = dt.GetDataCellValue(0, "Initials");
                    Name = dt.GetDataCellValue(0, "Name");
                    Lastname = dt.GetDataCellValue(0, "Lastname");
                    Designation = dt.GetDataCellValue(0, "Designation");
                    MDRelationshipID = dt.GetDataCellValue(0, "MDRelationshipID").ToInt32();
                    StartDate = dt.GetDataCellValue(0, "StartDate").ToDateTime();
                    EndDate = dt.GetDataCellValue(0, "EndDate").ToDateTime();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.GetGovernmentEmployeeDetailsByEmpNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployee for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployee> GetListSearch(string searchValue)
        {
            List<GovernmentEmployee> list = new List<GovernmentEmployee>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployee
                            {
                                GovernmentEmployeeID = d.Field<int>("GovernmentEmployeeID"),
                                GovernmentEmployerID = d.Field<int>("GovernmentEmployerID"),
                                EmployeeNumber = d.Field<string>("EmployeeNumber"),
                                IdentificationNumber = d.Field<string>("IdentificationNumber"),
                                Initials = d.Field<string>("Initials"),
                                Name = d.Field<string>("Name"),
                                Lastname = d.Field<string>("Lastname"),
                                Designation = d.Field<string>("Designation"),
                                MDRelationshipID = d.Field<int>("MDRelationshipID"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                EndDate = d.Field<DateTime>("EndDate"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                
                            }).ToList<GovernmentEmployee>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.SelectGovernmentEmployeeListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<GovernmentEmployeeEndDateResponseData> GetGovernmentEmployeeEndDateList(string searchValue)
        {
            List<GovernmentEmployeeEndDateResponseData> list = new List<GovernmentEmployeeEndDateResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeEndDate", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, searchValue)

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployeeEndDateResponseData
                            {
                                OOSName = d.Field<string>("OOSName"),
                                Designation = d.Field<string>("Designation"),
                                LastName = d.Field<string>("LastName"),
                                EmployeeNumber = d.Field<string>("EmployeeNumber"),
                                StartDate = d.Field<DateTime>("StartDate"),
                                EndDate = d.Field<DateTime>("EndDate"),
                                Name = d.Field<string>("Name"),
                                GovernmentEmployeeID = d.Field<int>("GovernmentEmployeeID")
                            }).ToList<GovernmentEmployeeEndDateResponseData>();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.GetGovernmentEmployeeEndDateList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<GovEmpEndDateEmailListData> GetGovernmentEmployeeEndDateEmailList()
        {
            List<GovEmpEndDateEmailListData> list = new List<GovEmpEndDateEmailListData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeEndDateEmails", CommandType.StoredProcedure, new List<SqlParameter>() {});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovEmpEndDateEmailListData
                            {
                                EmailAddress = d.Field<string>("EditedBy")
                            }).ToList<GovEmpEndDateEmailListData>();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.GetGovernmentEmployeeEndDateEmailList");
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
        /// Inserts or updates the specified GovernmentEmployee
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateGovernmentEmployee", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentEmployeeID", SqlDbType.Int, GovernmentEmployeeID),
                    SQL.SQLParameter("GovernmentEmployerID", SqlDbType.Int, GovernmentEmployerID),
                    SQL.SQLParameter("EmployeeNumber", SqlDbType.VarChar, EmployeeNumber),
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                    SQL.SQLParameter("Initials", SqlDbType.VarChar, Initials),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Lastname", SqlDbType.VarChar, Lastname),
                    SQL.SQLParameter("Designation", SqlDbType.VarChar, Designation),
                    SQL.SQLParameter("MDRelationshipID", SqlDbType.Int, MDRelationshipID),
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, StartDate),
                    SQL.SQLParameter("EndDate", SqlDbType.DateTime, EndDate),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("GovernmentEmployeeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["GovernmentEmployeeIDOut"].Value != DBNull.Value)
                        {
                            GovernmentEmployeeID = (int)sqlManager.CurrentCommand.Parameters["GovernmentEmployeeIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.InsertUpdateGovernmentEmployee");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddGovernmentEmpEndDateAudit(UpdateGovernmentEmployeeEndDateRequest request)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateGovernmentEmployeeEndDate", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    GenerateTypedParameter(request.GovernmentEmployeeEndDateIds),
                    SQL.SQLParameter("@EmployeeEndDate", SqlDbType.DateTime, request.EmployeeEndDate),
                    SQL.SQLParameter("@EditedBy", SqlDbType.VarChar, request.EditedBy),
                    SQL.SQLParameter("@TFSNumber", SqlDbType.Int, request.TFSNumber),
                    SQL.SQLParameter("GovernmentEmployeeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["GovernmentEmployeeIDOut"].Value != DBNull.Value)
                    {
                        GovernmentEmployeeID = (int)sqlManager.CurrentCommand.Parameters["GovernmentEmployeeIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.AddGovernmentEmpEndDateAudit");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified GovernmentEmployee
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteGovernmentEmployee", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeID", SqlDbType.Int, GovernmentEmployeeID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.DeleteGovernmentEmployee");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
        // helpers
        private SqlParameter GenerateTypedParameter(List<int> EmpEndDateIds)
        {
            DataTable SystemConfigurationTable = new DataTable();

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "GovernmentEmployeeID";
            COLUMN.DataType = typeof(int);
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var id in EmpEndDateIds)
            {
                DataRow DR = SystemConfigurationTable.NewRow();
                DR[0] = id;
                SystemConfigurationTable.Rows.Add(DR);
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }
    }
}