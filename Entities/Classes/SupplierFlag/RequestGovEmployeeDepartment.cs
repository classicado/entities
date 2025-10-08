using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.SupplierFlag
{
    public class RequestGovEmployeeDepartment  : EntityBase
    {
        #region Properties

        public int RequestGovEmployeeDepartmentID { get; set; }
        public int RequestSupplierFlagID { get; set; }
        public string Department { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestGovEmployeeDepartment
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestGovEmployeeDepartmentDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestGovEmployeeDepartmentID", SqlDbType.Int, RequestGovEmployeeDepartmentID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestGovEmployeeDepartmentID = dt.GetDataCellValue(0, "RequestGovEmployeeDepartmentID").ToInt32();
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
                    Department = dt.GetDataCellValue(0, "Department");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestGovEmployeeDepartment.SelectRequestGovEmployeeDepartmentDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestGovEmployeeDepartment for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestGovEmployeeDepartment> GetList()
        {
            List<RequestGovEmployeeDepartment> list = new List<RequestGovEmployeeDepartment>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetRequestGovEmployeeDepartments", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                        select new RequestGovEmployeeDepartment
                        {
                            RequestGovEmployeeDepartmentID = d.Field<int>("RequestGovEmployeeDepartmentID"),
                            Department = d.Field<string>("Department")
                        }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestGovEmployeeDepartment.GetList");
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
        /// Inserts or updates the specified RequestGovEmployeeDepartment
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestGovEmployeeDepartment", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("Department", SqlDbType.VarChar, Department)   
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestGovEmployeeDepartment.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestGovEmployeeDepartment
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestGovEmployeeDepartment", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestGovEmployeeDepartment.Delete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}