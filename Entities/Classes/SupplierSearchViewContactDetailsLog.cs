using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects; 
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierSearchViewContactDetailsLogEntity : EntityBase
    {
        #region Properties

        public int SupplierSearchViewContactDetailsLogID { get; set; }
        public int ViewerUserID { get; set; }
        public int ViewerOosID { get; set; }
        public string ViewedSupplierNumber { get; set; }
        public string PreferedContactName { get; set; }
        public string PreferedContactSurname { get; set; }
        public string PreferedContactEmail { get; set; }
        public string PreferedContactCellphone { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSupplierSearchViewContactDetailsLog
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchViewContactDetailsLogDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSearchViewContactDetailsLogID", SqlDbType.Int, SupplierSearchViewContactDetailsLogID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierSearchViewContactDetailsLogID = dt.GetDataCellValue(0, "SupplierSearchViewContactDetailsLogID").ToInt32();
                    ViewerUserID = dt.GetDataCellValue(0, "ViewerUserID").ToInt32();
                    ViewerOosID = dt.GetDataCellValue(0, "ViewerOosID").ToInt32();
                    ViewedSupplierNumber = dt.GetDataCellValue(0, "ViewedSupplierNumber");
                    PreferedContactName = dt.GetDataCellValue(0, "PreferedContactName");
                    PreferedContactSurname = dt.GetDataCellValue(0, "PreferedContactSurname");
                    PreferedContactEmail = dt.GetDataCellValue(0, "PreferedContactEmail");
                    PreferedContactCellphone = dt.GetDataCellValue(0, "PreferedContactCellphone");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SupplierSearchViewContactDetailsLog.SelectSupplierSearchViewContactDetailsLogDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SupplierSearchViewContactDetailsLog for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierSearchViewContactDetailsLogEntity> GetListSearch(string searchValue)
        {
            List<SupplierSearchViewContactDetailsLogEntity> list = new List<SupplierSearchViewContactDetailsLogEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchViewContactDetailsLogListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSearchViewContactDetailsLogEntity
                            {
                                SupplierSearchViewContactDetailsLogID = d.Field<int>("SupplierSearchViewContactDetailsLogID"),
                                ViewerUserID = d.Field<int>("ViewerUserID"),
                                ViewerOosID = d.Field<int>("ViewerOosID"),
                                ViewedSupplierNumber = d.Field<string>("ViewedSupplierNumber"),
                                PreferedContactName = d.Field<string>("PreferedContactName"),
                                PreferedContactSurname = d.Field<string>("PreferedContactSurname"),
                                PreferedContactEmail = d.Field<string>("PreferedContactEmail"),
                                PreferedContactCellphone = d.Field<string>("PreferedContactCellphone"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<SupplierSearchViewContactDetailsLogEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SupplierSearchViewContactDetailsLog.SelectSupplierSearchViewContactDetailsLogListSearch");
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
        /// Inserts or updates the specified SupplierSearchViewContactDetailsLog
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierSearchViewContactDetailsLog", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSearchViewContactDetailsLogID", SqlDbType.Int, SupplierSearchViewContactDetailsLogID),
                    SQL.SQLParameter("ViewerUserID", SqlDbType.Int, ViewerUserID),
                    SQL.SQLParameter("ViewerOosID", SqlDbType.Int, ViewerOosID),
                    SQL.SQLParameter("ViewedSupplierNumber", SqlDbType.VarChar, ViewedSupplierNumber),
                    SQL.SQLParameter("PreferedContactName", SqlDbType.VarChar, PreferedContactName),
                    SQL.SQLParameter("PreferedContactSurname", SqlDbType.VarChar, PreferedContactSurname),
                    SQL.SQLParameter("PreferedContactEmail", SqlDbType.VarChar, PreferedContactEmail),
                    SQL.SQLParameter("PreferedContactCellphone", SqlDbType.VarChar, PreferedContactCellphone),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("SupplierSearchViewContactDetailsLogIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SupplierSearchViewContactDetailsLogIDOut"].Value != DBNull.Value)
                        {
                            SupplierSearchViewContactDetailsLogID = (int)sqlManager.CurrentCommand.Parameters["SupplierSearchViewContactDetailsLogIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SupplierSearchViewContactDetailsLog.InsertUpdateSupplierSearchViewContactDetailsLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SupplierSearchViewContactDetailsLog
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierSearchViewContactDetailsLog", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSearchViewContactDetailsLogID", SqlDbType.Int, SupplierSearchViewContactDetailsLogID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SupplierSearchViewContactDetailsLog.DeleteSupplierSearchViewContactDetailsLog");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}