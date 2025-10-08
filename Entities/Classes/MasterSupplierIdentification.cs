using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterSupplierIdentification : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierInactiveReason { get; set; }
        public bool IsAssociated { get; set; }
        public bool IsActive { get; set; }
        public DateTime SupplierInactiveDate { get; set; }
        public int CreateUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public string SupplierRegistrationSecurityNumber { get; set; }
        public bool RecordExists { get; set; }
        public bool? HaveBankAccount { get; set; }
        public int SupplierStateID { get; set; }
        public DateTime TmpExpiryDate { get; set; }
        public string TmpExtendReason { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterSupplierIdentification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierIdentificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SupplierRegistrationSecurityNumber = dt.GetDataCellValue(0, "SupplierRegistrationSecurityNumber");
                    HaveBankAccount = (dt.Rows[0]["HaveBankAccount"] == DBNull.Value) ? null : (bool?)dt.Rows[0]["HaveBankAccount"];
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    TmpExpiryDate = dt.GetDataCellValue(0, "TmpExpiryDate").ToDateTime();
                    TmpExtendReason = dt.GetDataCellValue(0, "TmpExtendReason");
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierIdentification.SelectMasterSupplierIdentificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterSupplierIdentification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterSupplierIdentification> GetListSearch(string searchValue)
        {
            List<MasterSupplierIdentification> list = new List<MasterSupplierIdentification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierIdentificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierIdentification
                            {
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierInactiveReason = d.Field<string>("SupplierInactiveReason"),
                                IsAssociated = d.Field<bool>("IsAssociated"),
                                IsActive = d.Field<bool>("IsActive"),
                                SupplierInactiveDate = d.Field<DateTime>("SupplierInactiveDate"),
                                CreateUserID = d.Field<int>("CreateUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                SupplierRegistrationSecurityNumber = d.Field<string>("SupplierRegistrationSecurityNumber"),
                                HaveBankAccount = d.Field<bool>("HaveBankAccount"),
                                SupplierStateID = d.Field<int>("SupplierStateID"),
                                TmpExpiryDate = d.Field<DateTime>("TmpExpiryDate"),
                                TmpExtendReason = d.Field<string>("TmpExtendReason")
                            }).ToList<MasterSupplierIdentification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierIdentification.SelectMasterSupplierIdentificationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetDetails(string supplierNumber, string supplierSecurityNumber)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailsReVerification", CommandType.StoredProcedure, new List<SqlParameter>()
                    {
                        SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber),
                        SQL.SQLParameter("SupplierRegistrationSecurityNumber", SqlDbType.VarChar,supplierSecurityNumber)
                    });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SupplierRegistrationSecurityNumber = dt.GetDataCellValue(0, "SupplierRegistrationSecurityNumber");
                    HaveBankAccount = dt.GetDataCellValue(0, "HaveBankAccount").ToBoolean();
                    SupplierStateID = dt.GetDataCellValue(0, "SupplierStateID").ToInt32();
                    TmpExpiryDate = dt.GetDataCellValue(0, "TmpExpiryDate").ToDateTime();
                    TmpExtendReason = dt.GetDataCellValue(0, "TmpExtendReason");
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierIdentification.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterSupplierIdentification
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("SupplierInactiveReason", SqlDbType.VarChar, SupplierInactiveReason),
                    SQL.SQLParameter("IsAssociated", SqlDbType.Bit, IsAssociated),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("SupplierInactiveDate", SqlDbType.DateTime, SupplierInactiveDate),
                    SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreateUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("HaveBankAccount", SqlDbType.Bit, HaveBankAccount),
                    SQL.SQLParameter("MasterSupplierIdentificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SupplierStateID", SqlDbType.Int, SupplierStateID),
                    SQL.SQLParameter("TmpExpiryDate", SqlDbType.DateTime, TmpExpiryDate),
                    SQL.SQLParameter("TmpExtendReason", SqlDbType.VarChar, TmpExtendReason)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterSupplierIdentificationIDOut"].Value != DBNull.Value)
                    {
                        MasterSupplierIdentificationID = (int)sqlManager.CurrentCommand.Parameters["MasterSupplierIdentificationIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierIdentification.InsertUpdateMasterSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterSupplierIdentification
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierIdentification.DeleteMasterSupplierIdentification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}