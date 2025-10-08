using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Response.Accreditation;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class MasterAccreditation : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationsID { get; set; }
        public int MasterAccreditationID { get; set; }
        public int AccreditationBodyID { get; set; }
        public string AccreditationBody { get; set; }
        public string AccreditationNumber { get; set; }
        public System.Data.SqlTypes.SqlDateTime? RegistrationDate { get; set; }
        public System.Data.SqlTypes.SqlDateTime? ExpiryDate { get; set; }
        public string Description { get; set; }
        public bool IsVerified { get; set; }
        public System.Data.SqlTypes.SqlDateTime LastVerificationDate { get; set; }
        public int StatusID { get; set; }
        public string Status { get; set; }
        public bool IsActive { get; set; }
        public System.Data.SqlTypes.SqlDateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public System.Data.SqlTypes.SqlDateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }


        public int ParentAccreditationBodyID { get; set; }
        public string AccreditationBodyParentName { get; set; }
        public string AccreditationBodyParentCode { get; set; }
        public int TFSTaskNumber { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterAccreditation
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAccreditationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    AccreditationBody = dt.GetDataCellValue(0, "AccreditationBody");
                    AccreditationNumber = dt.GetDataCellValue(0, "AccreditationNumber");
                    RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerified = dt.GetDataCellValue(0, "IsVerified").ToBoolean();
                    StatusID = dt.GetDataCellValue(0, "StatusID").ToInt32();
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAccreditation.SelectMasterAccreditationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterAccreditation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterAccreditation> GetList(string searchValue)
        {
            List<MasterAccreditation> list = new List<MasterAccreditation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAccreditationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, 0),
                    SQL.SQLParameter("MasterSupplierIdentificationsID", SqlDbType.Int, MasterSupplierIdentificationsID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterAccreditation
                            {
                                MasterAccreditationID = d.Field<int>("MasterAccreditationID"),
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                AccreditationBody = d.Field<string>("AccreditationBody"),
                                AccreditationNumber = d.Field<string>("AccreditationNumber"),
                                RegistrationDate = d.Field<System.Data.SqlTypes.SqlDateTime>("RegistrationDate"),
                                ExpiryDate = d.Field<System.Data.SqlTypes.SqlDateTime>("ExpiryDate"),
                                Description = d.Field<string>("Description"),
                                IsVerified = d.Field<bool>("IsVerified"),
                                StatusID = d.Field<int>("StatusID"),
                                Status = d.Field<string>("Status"),
                                IsActive = d.Field<bool>("IsActive"),
                                EditDate = d.Field<System.Data.SqlTypes.SqlDateTime>("EditDate"),
                                EditUser = d.Field<int>("EditUser"),
                                CreatedDate = d.Field<System.Data.SqlTypes.SqlDateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID")
                            }).ToList<MasterAccreditation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAccreditation.SelectRequestAccreditationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public MasterSupplierAccreditationListResponse GetMasterSupplierAccreditationList(String SupplierNumber)
        {
            MasterSupplierAccreditationListResponse list = new MasterSupplierAccreditationListResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAccreditationDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.MasterSupplierAccreditationList = (from d in dt.AsEnumerable()
                                                select new MasterSupplierAccreditation
                                                {
                                                    AccreditationID = d.Field<int>("MasterAccreditationID"),
                                                    AccreditationBodyName = d.Field<string>("AccreditationBodyName"),
                                                    AccreditationBodyCode = d.Field<string>("AccreditationBodyCode"),
                                                    AccreditationBodyParentName = d.Field<string>("AccreditationBodyParentName"),
                                                    AccreditationBodyParentCode = d.Field<string>("AccreditationBodyParentCode"),
                                                    AccreditationNumber = d.Field<string>("AccreditationNumber"),
                                                    RegistrationDate = d.Field<DateTime>("RegistrationDate"),
                                                    ExpiryDate = d.Field<DateTime>("ExpiryDate"),
                                                    Description = d.Field<string>("Description"),
                                                    IsVerified = d.Field<bool>("IsVerified"),
                                                    StatusName = d.Field<string>("StatusName"),
                                                    StatusCode = d.Field<string>("StatusCode"),
                                                    IsActive = d.Field<bool>("IsActive"),
                                                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                                                    EditDate = d.Field<DateTime>("EditDate")
                                                }).ToList<MasterSupplierAccreditation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Accreditation.GetMasterSupplierAccreditationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public MasterSupplierAccreditationListResponseV2 GetMasterSupplierAccreditationListV2(String SupplierNumber)
        {
            MasterSupplierAccreditationListResponseV2 list = new MasterSupplierAccreditationListResponseV2();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAccreditationDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.MasterSupplierAccreditationList = (from d in dt.AsEnumerable()
                                                            select new MasterSupplierAccreditationV2
                                                            {
                                                                AccreditationID = d.Field<int>("MasterAccreditationID"),
                                                                AccreditationBody = new AccreditationBodyV2(){ AccreditationBodyCode = d.Field<string>("AccreditationBodyCode") },
                                                                AccreditationNumber = d.Field<string>("AccreditationNumber"),
                                                                RegistrationDate = d.Field<DateTime>("RegistrationDate"),
                                                                ExpiryDate = d.Field<DateTime>("ExpiryDate"),
                                                                Description = d.Field<string>("Description"),
                                                                IsVerified = d.Field<bool>("IsVerified"),
                                                                StatusCode = d.Field<string>("StatusCode"),
                                                                LastVerificationDate = d.Field<string>("LastVerificationDate"),
                                                                IsActive = d.Field<bool>("IsActive"),
                                                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                                                EditDate = d.Field<DateTime>("EditDate")
                                                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Accreditation.GetMasterSupplierAccreditationList");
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
        /// Inserts or updates the specified MasterAccreditation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterAccreditation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                    SQL.SQLParameter("AccreditationBodyID", SqlDbType.VarChar, AccreditationBodyID),
                    SQL.SQLParameter("AccreditationNumber", SqlDbType.VarChar, AccreditationNumber),
                    SQL.SQLParameter("RegistrationDate", SqlDbType.DateTime, RegistrationDate),
                    SQL.SQLParameter("ExpiryDate", SqlDbType.DateTime, ExpiryDate),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("IsVerified", SqlDbType.Bit, IsVerified),
                    SQL.SQLParameter("LastVerificationDate", SqlDbType.DateTime, LastVerificationDate),
                    SQL.SQLParameter("StatusID", SqlDbType.Int, StatusID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterAccreditationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterAccreditationIDOut"].Value != DBNull.Value)
                    {
                        MasterAccreditationID = (int)sqlManager.CurrentCommand.Parameters["MasterAccreditationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAccreditation.InsertUpdateMasterAccreditation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}