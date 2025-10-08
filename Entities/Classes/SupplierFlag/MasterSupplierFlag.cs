using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class MasterSupplierFlag : EntityBase
    {
        #region Properties
        public int MasterSupplierFlagID { get; set; }
        public int SupplierFlagTypeID { get; set; }
        public string SupplierFlagType { get; set; }
        public string SupplierFlagDescription { get; set; }
        public bool Value { get; set; }
        public bool IsDeceased { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public DateTime ?DateOfDeath { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public int MasterSubsetID { get; set; }
        public int SubsetTypeID { get; set; }
        public bool IsEdit { get; set; }
        public DateTime LastValidationDate { get; set; }
        public bool RecordExists { get; set; }
        public string RestrictionReason { get; set; }
        public string RemoveReason { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects a list of all MasterSupplierFlag for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterSupplierFlag> GetListBySubset()
        {
            List<MasterSupplierFlag> list = new List<MasterSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlagsBySubset", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSubsetID", SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID", SqlDbType.Int, SubsetTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierFlag
                            {
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlagID"),
                                SupplierFlagTypeID = d.Field<int>("SupplierFlagTypeID"),
                                SupplierFlagType = d.Field<string>("SupplierFlagType"),
                                SupplierFlagDescription = d.Field<string>("SupplierFlagDescription"),
                                Value = d.Field<bool>("Value"),
                                MasterSubsetID = d.Field<int>("MasterSubsetID"),
                                SubsetTypeID = d.Field<int>("SubsetID"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                LastValidationDate = d.Field<DateTime>("LastValidationDate")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlag.GetListBySubset");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MasterSupplierFlag> GetMasterListBySupplierNumber(string supplierNumber)
        {
            List<MasterSupplierFlag> list = new List<MasterSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlagsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierFlag
                            {
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlagID"),
                                SupplierFlagTypeID = d.Field<int>("SupplierFlagTypeID"),
                                SupplierFlagType = d.Field<string>("SupplierFlagType"),
                                SupplierFlagDescription = d.Field<string>("SupplierFlagDescription"),
                                Value = d.Field<bool>("Value"),
                                MasterSubsetID = d.Field<int>("MasterSubsetID"),
                                SubsetTypeID = d.Field<int>("SubsetID"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                LastValidationDate = d.Field<DateTime>("LastValidationDate")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlag.GetMasterListBySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetDetails()
        {
            RecordExists = false;

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSubsetID",SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID",SqlDbType.Int, SubsetTypeID),
                    SQL.SQLParameter("SupplierFlagTypeID",SqlDbType.Int, SupplierFlagTypeID),
                     SQL.SQLParameter("Value",SqlDbType.Bit, Value)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    SupplierFlagTypeID = dt.GetDataCellValue(0, "SupplierFlagTypeID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value").ToBoolean();
                    IsDeceased = dt.GetDataCellValue(0, "IsDeceased").ToBoolean();
                    DateOfDeath = dt.GetDataCellValue(0, "DOD") != "" ? dt.GetDataCellValue(0, "DOD").ToDateTime(): (DateTime?)null;
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    Value = dt.GetDataCellValue(0, "Value").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlag.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagTypeID", SqlDbType.Int, SupplierFlagTypeID),
                    SQL.SQLParameter("Value", SqlDbType.Bit, Value),
                    SQL.SQLParameter("MasterSubsetID", SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID", SqlDbType.Int, SubsetTypeID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("Reason", SqlDbType.VarChar, RestrictionReason),
                    SQL.SQLParameter("ReasonRem", SqlDbType.VarChar, RemoveReason),
                    SQL.SQLParameter("MasterSupplierFlagIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("IsEdit", SqlDbType.Bit, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterSupplierFlagIDOut"].Value != DBNull.Value)
                    {
                        MasterSupplierFlagID = (int)sqlManager.CurrentCommand.Parameters["MasterSupplierFlagIDOut"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["IsEdit"].Value != DBNull.Value)
                    {
                        IsEdit = (bool)sqlManager.CurrentCommand.Parameters["IsEdit"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlag.InsertUpdateMasterSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterSupplierFlag
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierMasterFlags", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlag.DeleteMasterSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

    }
}