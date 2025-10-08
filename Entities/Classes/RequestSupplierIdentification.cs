using CentralSupplierDatabase.Framework;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class RequestSupplierIdentification : EntityBase
    {
        #region Properties
        public int RequestSupplierIdentificationID { get; set; }
        public string SupplierRequestNumber { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierInactiveReason { get; set; }
        public bool IsAssociated { get; set; }
        public bool IsActive { get; set; }
        public DateTime SupplierInactiveDate { get; set; }
        public int CreateUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public bool RecordExists { get; set; }
        public string SupplierRegistrationSecurityNumber { get; set; }
        public string ImportedFrom { get; set; }
        public string OriginalSupplierNumber { get; set; }
        public bool? HaveBankAccount { get; set; }
        public int SupplierStateID { get; set; }
        public DateTime TmpExpiryDate { get; set; }
        public string TmpExtendReason { get; set; }
        public DateTime SubmitDate { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestSupplierIdentification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierIdentificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    SupplierRequestNumber = dt.GetDataCellValue(0, "SupplierRequestNumber");
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    HaveBankAccount = (dt.Rows[0]["HaveBankAccount"] == DBNull.Value) ? null : (bool?)dt.Rows[0]["HaveBankAccount"];
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    TmpExpiryDate = dt.GetDataCellValue(0, "TmpExpiryDate").ToDateTime();
                    TmpExtendReason = dt.GetDataCellValue(0, "TmpExtendReason");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.GetRequestSupplierIdentificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetOpenRequestSupplierIdentificationByMasterID()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOpenRequestSupplierIdentificationDetailsByMasterID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    SupplierRequestNumber = dt.GetDataCellValue(0, "SupplierRequestNumber");
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    HaveBankAccount = (dt.Rows[0]["HaveBankAccount"] == DBNull.Value) ? null : (bool?)dt.Rows[0]["HaveBankAccount"];
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    TmpExpiryDate = dt.GetDataCellValue(0, "TmpExpiryDate").ToDateTime();
                    TmpExtendReason = dt.GetDataCellValue(0, "TmpExtendReason");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.GetOpenRequestSupplierIdentificationByMasterID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsBySupplierNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierIdentificationDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRequestNumber", SqlDbType.VarChar, SupplierRequestNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    SupplierRequestNumber = dt.GetDataCellValue(0, "SupplierRequestNumber");
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    HaveBankAccount = (dt.Rows[0]["HaveBankAccount"] == DBNull.Value) ? null : (bool?)dt.Rows[0]["HaveBankAccount"];
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    TmpExpiryDate = dt.GetDataCellValue(0, "TmpExpiryDate").ToDateTime();
                    TmpExtendReason = dt.GetDataCellValue(0, "TmpExtendReason");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.GetRequestSupplierIdentificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestSupplierIdentification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestSupplierIdentification> GetListSearch(string searchValue)
        {
            List<RequestSupplierIdentification> list = new List<RequestSupplierIdentification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestSupplierIdentificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestSupplierIdentification
                            {
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                SupplierRequestNumber = d.Field<string>("SupplierRequestNumber"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierInactiveReason = d.Field<string>("SupplierInactiveReason"),
                                IsAssociated = d.Field<bool>("IsAssociated"),
                                IsActive = d.Field<bool>("IsActive"),
                                SupplierInactiveDate = d.Field<DateTime>("SupplierInactiveDate"),
                                CreateUserID = d.Field<int>("CreateUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                HaveBankAccount = d.Field<bool>("HaveBankAccount"),
                                SupplierStateID = d.Field<int>("SupplierStateID"),
                                TmpExpiryDate = d.Field<DateTime>("TmpExpiryDate"),
                                TmpExtendReason = d.Field<string>("TmpExtendReason")
                            }).ToList<RequestSupplierIdentification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.GetRequestSupplierIdentificationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        
        public DataTable GetAllRequestSupplierIdentificationListByMasterID()
        {
            DataTable dt = new DataTable();

            try
            {
                dt = sqlManager.ExcecuteDataTable("GetAllRequestSupplierIdentificationListByMasterID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.GetAllRequestSupplierIdentificationListByMasterID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return dt;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestSupplierIdentification
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("SupplierRequestNumber", SqlDbType.VarChar, SupplierRequestNumber),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("SupplierInactiveReason", SqlDbType.VarChar, SupplierInactiveReason),
                    SQL.SQLParameter("IsAssociated", SqlDbType.Bit, IsAssociated),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("SupplierInactiveDate", SqlDbType.DateTime, SupplierInactiveDate),
                    SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreateUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("ImportedFrom", SqlDbType.VarChar, 255, ImportedFrom),
                    SQL.SQLParameter("OriginalSupplierNumber", SqlDbType.VarChar, 500,  OriginalSupplierNumber),
                    SQL.SQLParameter("HaveBankAccount", SqlDbType.Bit, HaveBankAccount),
                    SQL.SQLParameter("RequestSupplierIdentificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SupplierRequestNumberOut", SqlDbType.VarChar, 50, ParameterDirection.Output),
                    SQL.SQLParameter("SupplierStateID", SqlDbType.Int, SupplierStateID),
                    SQL.SQLParameter("TmpExpiryDate", SqlDbType.DateTime, TmpExpiryDate),
                    SQL.SQLParameter("TmpExtendReason", SqlDbType.VarChar, TmpExtendReason),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestSupplierIdentificationIDOut"].Value != DBNull.Value)
                    {
                        RequestSupplierIdentificationID = (int)sqlManager.CurrentCommand.Parameters["RequestSupplierIdentificationIDOut"].Value;
                    }
                    if (sqlManager.CurrentCommand.Parameters["SupplierRequestNumberOut"].Value != DBNull.Value)
                    {
                        SupplierRequestNumber = (string)sqlManager.CurrentCommand.Parameters["SupplierRequestNumberOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.AddUpdateRequestSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestSupplierIdentification
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierIdentification.DeleteRequestSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}