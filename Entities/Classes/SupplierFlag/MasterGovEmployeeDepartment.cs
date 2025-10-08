using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.SupplierFlag
{
    public class MasterGovEmployeeDepartment : EntityBase
    {
        #region Properties

        public int MasterGovEmployeeDepartmentID { get; set; }
        public int MasterSupplierFlagID { get; set; }
        public string Department { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterGovEmployeeDepartment
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterGovEmployeeDepartmentDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterGovEmployeeDepartmentID", SqlDbType.Int, MasterGovEmployeeDepartmentID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterGovEmployeeDepartmentID = dt.GetDataCellValue(0, "MasterGovEmployeeDepartmentID").ToInt32();
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    Department = dt.GetDataCellValue(0, "Department");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterGovEmployeeDepartment.SelectMasterGovEmployeeDepartmentDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterGovEmployeeDepartment for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterGovEmployeeDepartment> GetList()
        {
            List<MasterGovEmployeeDepartment> list = new List<MasterGovEmployeeDepartment>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterGovEmployeeDepartments", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterGovEmployeeDepartment
                            {
                                MasterGovEmployeeDepartmentID = d.Field<int>("MasterGovEmployeeDepartmentID"),
                                Department = d.Field<string>("Department"),
                                
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterGovEmployeeDepartment.SelectMasterGovEmployeeDepartmentListSearch");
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
        /// Inserts or updates the specified MasterGovEmployeeDepartment
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterGovEmployeeDepartment", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("Department", SqlDbType.VarChar, Department)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterGovEmployeeDepartment.InsertUpdateMasterGovEmployeeDepartment");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterGovEmployeeDepartment
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterGovEmployeeDepartment", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterGovEmployeeDepartment.Delete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}