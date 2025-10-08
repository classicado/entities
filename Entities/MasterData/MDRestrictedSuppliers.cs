using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDRestrictedSuppliers : EntityBase
    {
        #region Properties

        public int RestrictedSupplierID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string IdentificationNumber { get; set; }
        public string Reason { get; set; }
        public string RemoveReason { get; set; }
        public DateTime PeriodFrom { get; set; }
        public DateTime PeriodTo { get; set; }
        public string AuthorisedBy { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        public string SupplierNumber { get; set; }
        public string RestrictionType { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDRestrictedSuppliers
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRestrictedSuppliersDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RestrictedSupplierID", SqlDbType.Int, RestrictedSupplierID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RestrictedSupplierID = dt.GetDataCellValue(0, "RestrictedSupplierID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    Reason = dt.GetDataCellValue(0, "Reason");
                    PeriodFrom = dt.GetDataCellValue(0, "PeriodFrom").ToDateTime();
                    PeriodTo = dt.GetDataCellValue(0, "PeriodTo").ToDateTime();
                    AuthorisedBy = dt.GetDataCellValue(0, "AuthorisedBy");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.SelectMDRestrictedSuppliersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Checks if the ID number is aretricted supplier
        /// </summary>
        /// <returns></returns>
        public bool CheckIsRestrictedSupplierByIDNumber()
        {
            bool returnValue = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckIsRestrictedSupplierByIDNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                    SQL.SQLParameter("IsRestricted", SqlDbType.Bit, 1, ParameterDirection.Output),
                    SQL.SQLParameter("Reason", SqlDbType.VarChar, 50, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["IsRestricted"].Value != DBNull.Value)
                    {
                        returnValue = (bool)sqlManager.CurrentCommand.Parameters["IsRestricted"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["Reason"].Value != DBNull.Value)
                    {
                        Reason = (string)sqlManager.CurrentCommand.Parameters["Reason"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.SelectMDRestrictedSuppliersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        public bool GetRemovalReasonSupplierByIDNumber()
        {
            bool returnValue = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRestrictedReasonSupplierByIDNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                      SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                      SQL.SQLParameter("Reason", SqlDbType.VarChar, 100, ParameterDirection.Output),
                      SQL.SQLParameter("RemoveReason", SqlDbType.VarChar, 100, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RemoveReason"].Value != DBNull.Value)
                    {
                        RemoveReason = (string)sqlManager.CurrentCommand.Parameters["RemoveReason"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.SelectMDRestrictedSuppliersDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

       

        /// <summary>
        /// Selects a list of all MDRestrictedSuppliers for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRestrictedSuppliers> GetListSearch(string searchValue)
        {
            List<MDRestrictedSuppliers> list = new List<MDRestrictedSuppliers>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRestrictedSuppliersListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRestrictedSuppliers
                            {
                                RestrictedSupplierID = d.Field<int>("RestrictedSupplierID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IdentificationNumber = d.Field<string>("IdentificationNumber"),
                                Reason = d.Field<string>("Reason"),
                                PeriodFrom = d.Field<DateTime>("PeriodFrom"),
                                PeriodTo = d.Field<DateTime>("PeriodTo"),
                                AuthorisedBy = d.Field<string>("AuthorisedBy"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDRestrictedSuppliers>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.SelectMDRestrictedSuppliersListSearch");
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
        /// Inserts or updates the specified MDRestrictedSuppliers
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDRestrictedSuppliers", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RestrictedSupplierID", SqlDbType.Int, RestrictedSupplierID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                    SQL.SQLParameter("Reason", SqlDbType.VarChar, Reason),
                    SQL.SQLParameter("PeriodFrom", SqlDbType.DateTime, PeriodFrom),
                    SQL.SQLParameter("PeriodTo", SqlDbType.DateTime, PeriodTo),
                    SQL.SQLParameter("AuthorisedBy", SqlDbType.VarChar, AuthorisedBy),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("RestrictedSupplierIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RestrictedSupplierIDOut"].Value != DBNull.Value)
                        {
                            RestrictedSupplierID = (int)sqlManager.CurrentCommand.Parameters["RestrictedSupplierIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.InsertUpdateMDRestrictedSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDRestrictedSuppliers
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDRestrictedSuppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RestrictedSupplierID", SqlDbType.Int, RestrictedSupplierID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRestrictedSuppliers.DeleteMDRestrictedSuppliers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}