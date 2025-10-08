using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Classes.SupplierFlag
{
    public class RequestSupplierFlag : EntityBase
    {
        #region Properties
        public int RequestSupplierIdentificationID { get; set; }
        public int RequestSupplierFlagID { get; set; }
        public int SupplierFlagTypeID { get; set; }
        public string SupplierFlagType { get; set; }
        public string SupplierFlagDescription { get; set; }
        public bool Value { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public int MasterSupplierFlagID { get; set; }
        public int RequestSubsetID { get; set; }
        public int MasterSubsetID { get; set; }
        public int SubsetTypeID { get; set; }
        public bool RecordExists { get; set; }
        public bool IsEdit { get; set; }
        public DateTime LastValidationDate { get; set; }
        public DateTime SubmitDate { get; set; }
        public string RestrictionReason { get; set; }
        public string RemoveReason { get; set; }
        public bool AddNew { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestSupplierFlag
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
                    SupplierFlagTypeID = dt.GetDataCellValue(0, "SupplierFlagTypeID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value").ToBoolean();
                    RequestSubsetID = dt.GetDataCellValue(0, "RequestSubsetID").ToInt32();
                    MasterSubsetID = dt.GetDataCellValue(0, "MasterSubsetID").ToInt32();
                    SubsetTypeID = dt.GetDataCellValue(0, "SubsetID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    RestrictionReason = dt.GetDataCellValue(0, "RestrictionReason").ToString();
                    RemoveReason = dt.GetDataCellValue(0, "RemoveReason").ToString();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    RecordExists = true;
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.SelectRequestSupplierFlagDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedRequestSupplierFlag
        /// </summary>
        /// <returns></returns>
        public void GetDetailsBySubset()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagDetailsBySubset", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
                    SQL.SQLParameter("MasterSubsetID",SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID",SqlDbType.Int, SubsetTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
                    SupplierFlagTypeID = dt.GetDataCellValue(0, "SupplierFlagTypeID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value").ToBoolean();
                    RequestSubsetID = dt.GetDataCellValue(0, "RequestSubsetID").ToInt32();
                    MasterSubsetID = dt.GetDataCellValue(0, "MasterSubsetID").ToInt32();
                    SubsetTypeID = dt.GetDataCellValue(0, "SubsetTypeID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlag").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.SelectRequestSupplierFlagDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupplierFlagRequestDetail> GetSupplierFlagsRequestDetailRecordsBySubset(int RequestId, int RequestActionID)
        {
            var list = new List<SupplierFlagRequestDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetSupplierFlagsRequestDetailRecordsBySubset", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId),
                    SQL.SQLParameter("SubsetTypeID", SqlDbType.Int, SubsetTypeID),
                    SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierFlagRequestDetail
                            {
                                RequestID = RequestId,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                SubsetState = d.Field<int>("SubsetStateID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetDirectorsRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all RequestSupplierFlag for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestSupplierFlag> GetListSearch(string searchValue)
        {
            List<RequestSupplierFlag> list = new List<RequestSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestSupplierFlag
                            {
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                SupplierFlagTypeID = d.Field<int>("SupplierFladTypeID"),
                                Value = d.Field<bool>("Value"),
                                RequestSubsetID = d.Field<int>("RequestSubsetID"),
                                MasterSubsetID = d.Field<int>("MasterSubsetID"),
                                SubsetTypeID = d.Field<int>("SubsetTypeID"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlag"),

                            }).ToList<RequestSupplierFlag>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.SelectRequestSupplierFlagListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RequestSupplierFlag> GetFlagsBySubset()
        {
            List<RequestSupplierFlag> list = new List<RequestSupplierFlag>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagsBySubset", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
                    SQL.SQLParameter("MasterSubsetID", SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID",SqlDbType.Int, SubsetTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestSupplierFlag
                            {
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlagID"),
                                SupplierFlagTypeID = d.Field<int>("SupplierFlagTypeID"),
                                SupplierFlagType = d.Field<string>("SupplierFlagType"),
                                SupplierFlagDescription = d.Field<string>("SupplierFlagDescription"),
                                Value = d.Field<bool>("Value"),
                                RequestSubsetID = d.Field<int>("RequestSubsetID"),
                                MasterSubsetID = d.Field<int>("MasterSubsetID"),
                                SubsetTypeID = d.Field<int>("SubsetID"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.SelectRequestSupplierFlagListSearch");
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
        /// Inserts or updates the specified RequestSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierFlagTypeID", SqlDbType.Int, SupplierFlagTypeID),
                    SQL.SQLParameter("Value", SqlDbType.Bit, Value),
                    SQL.SQLParameter("RequestSubsetID", SqlDbType.Int, RequestSubsetID),
                    SQL.SQLParameter("MasterSubsetID", SqlDbType.Int, MasterSubsetID),
                    SQL.SQLParameter("SubsetTypeID", SqlDbType.Int, SubsetTypeID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate.NormalizeDateTime()),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate.NormalizeDateTime()),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate.NormalizeDateTime()),
                    SQL.SQLParameter("AddNew", SqlDbType.Bit, AddNew),
                    SQL.SQLParameter("Reason", SqlDbType.VarChar, RestrictionReason),
                    SQL.SQLParameter("ReasonRem", SqlDbType.VarChar,RemoveReason),
                    SQL.SQLParameter("RequestSupplierFlagIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("IsEdit", SqlDbType.Bit, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestSupplierFlagIDOut"].Value != DBNull.Value)
                    {
                        RequestSupplierFlagID = (int)sqlManager.CurrentCommand.Parameters["RequestSupplierFlagIDOut"].Value;
                    }

                    if (sqlManager.CurrentCommand.Parameters["IsEdit"].Value != DBNull.Value)
                    {
                        IsEdit = (bool)sqlManager.CurrentCommand.Parameters["IsEdit"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.InsertUpdateRequestSupplierFlag");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods
        /// <summary>
        /// Deletes the specified RequestSupplierFlag
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestSupplierFlag", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlag.Delete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}