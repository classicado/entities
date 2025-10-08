using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using System.Linq;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class Address : EntityBase
    {
        #region Properties
        public int RequestSupplierIdentificationId { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        public int RequestAddressId { get; set; }
        public int MasterAddressId { get; set; }
        public int AddressTypeID { get; set; }
        public bool IsPreferred { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string PostalCode { get; set; }
        public int CountryID { get; set; }
        public bool IsActive { get; set; }
        public int ProvinceID { get; set; }
        public int MunicipalityID { get; set; }
        public int CityID { get; set; }
        public int SuburbID { get; set; }
        public int WardID { get; set; }
        public bool SameAsPostal { get; set; }
        public bool SameAsDelivery { get; set; }
        public bool SameAsPhysical { get; set; }
        public bool SameAsPayment { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public string EditUser { get; set; }
        public string CreateUser { get; set; }
        public bool HasPreferred { get; set; }
        public bool RequestRemoved { get; set; }

        public int DistrictID { get; set; }
        public DateTime SubmitDate { get; set; }
        public int RequestDetailID { get; set; }
        public string AddressSource { get; set; }
       
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedRequestAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetail()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressId),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressId)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestAddressId = dt.GetDataCellValue(0, "RequestAddressID").ToInt32();
                    AddressTypeID = dt.GetDataCellValue(0, "AddressTypeID").ToInt32();
                    IsPreferred = dt.GetDataCellValue(0, "IsPreferred").ToBoolean();
                    AddressSource = dt.GetDataCellValue(0, "AddressSource");
                    AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                    AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    WardID = dt.GetDataCellValue(0, "WardID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    MunicipalityID = dt.GetDataCellValue(0, "MunicipalityID").ToInt32();
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();
                    CityID = dt.GetDataCellValue(0, "CityID").ToInt32();
                    PostalCode = dt.GetDataCellValue(0, "PostalCode").ToString();
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    SameAsPostal = dt.GetDataCellValue(0, "SameAsPostal").ToBoolean();
                    SameAsDelivery = dt.GetDataCellValue(0, "SameAsDelivery").ToBoolean();
                    SameAsPhysical = dt.GetDataCellValue(0, "SameAsPhysical").ToBoolean();
                    SameAsPayment = dt.GetDataCellValue(0, "SameAsPayment").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterAddressId = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();
                    EditUser = dt.GetDataCellValue(0, "EditUser");
                    CreateUser = dt.GetDataCellValue(0, "CreateUser");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetRequestAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public MasterSupplierAddressListResponse GetMasterSupplierAddressList(string SupplierNumber)
        {
            MasterSupplierAddressListResponse list = new MasterSupplierAddressListResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAddressDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.SupplierAddressList = (from d in dt.AsEnumerable()
                                                select new MasterSupplierAddress
                                                {
                                                    AddressID = d.Field<int>("MasterAddressID"),
                                                    IsPreferred = d.Field<bool>("IsPreferred"),
                                                    AddressTypeCode = d.Field<string>("AddressTypeCode"),
                                                    AddressTypeName = d.Field<string>("AddressTypeName"),
                                                    AddressSource = d.Field<string>("AddressSource"),
                                                    AddressLine1 = d.Field<string>("AddressLine1"),
                                                    AddressLine2 = d.Field<string>("AddressLine2"),
                                                    CountryCode = d.Field<string>("CountryCode"),
                                                    CountryName = d.Field<string>("CountryName"),
                                                    ProvinceCode = d.Field<string>("ProvinceCode"),
                                                    ProvinceName = d.Field<string>("ProvinceName"),
                                                    DistrictCode = d.Field<string>("DistrictCode"),
                                                    DistrictName = d.Field<string>("DistrictName"),
                                                    MunicipalityCode = d.Field<string>("MunicipalityCode"),
                                                    MunicipalityName = d.Field<string>("MunicipalityName"),
                                                    CityCode = d.Field<string>("CityCode"),
                                                    CityName = d.Field<string>("CityName"),
                                                    SuburbCode = d.Field<string>("SuburbCode"),
                                                    SuburbName = d.Field<string>("SuburbName"),
                                                    WardCode = d.Field<string>("WardCode"),
                                                    WardName = d.Field<string>("WardName"),
                                                    PostalCode = d.Field<string>("PostalCode"),
                                                    IsPostalAddress = d.Field<bool>("IsPostalAddress"),
                                                    IsDeliveryAddress = d.Field<bool>("IsDeliveryAddress"),
                                                    IsPhysicalAddress = d.Field<bool>("IsPhysicalAddress"),
                                                    IsPaymentAddress = d.Field<bool>("IsPaymentAddress"),
                                                    IsActive = d.Field<bool>("IsActive"),
                                                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                                                    EditDate = d.Field<DateTime>("EditDate"),
                                                }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Address.GetMasterSupplierAddressList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public MasterSupplierAddressListResponse GetSupplierPreferredAddress(string SupplierNumber)
        {
            MasterSupplierAddressListResponse list = new MasterSupplierAddressListResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPreferredAddressDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.SupplierAddressList = (from d in dt.AsEnumerable()
                                                select new MasterSupplierAddress
                                                {
                                                    AddressID = d.Field<int>("MasterAddressID"),
                                                    IsPreferred = d.Field<bool>("IsPreferred"),
                                                    AddressTypeCode = d.Field<string>("AddressTypeCode"),
                                                    AddressTypeName = d.Field<string>("AddressTypeName"),
                                                    AddressSource = d.Field<string>("AddressSource"),
                                                    AddressLine1 = d.Field<string>("AddressLine1"),
                                                    AddressLine2 = d.Field<string>("AddressLine2"),
                                                    CountryCode = d.Field<string>("CountryCode"),
                                                    CountryName = d.Field<string>("CountryName"),
                                                    ProvinceCode = d.Field<string>("ProvinceCode"),
                                                    ProvinceName = d.Field<string>("ProvinceName"),
                                                    DistrictCode = d.Field<string>("DistrictCode"),
                                                    DistrictName = d.Field<string>("DistrictName"),
                                                    MunicipalityCode = d.Field<string>("MunicipalityCode"),
                                                    MunicipalityName = d.Field<string>("MunicipalityName"),
                                                    CityCode = d.Field<string>("CityCode"),
                                                    CityName = d.Field<string>("CityName"),
                                                    SuburbCode = d.Field<string>("SuburbCode"),
                                                    SuburbName = d.Field<string>("SuburbName"),
                                                    WardCode = d.Field<string>("WardCode"),
                                                    WardName = d.Field<string>("WardName"),
                                                    PostalCode = d.Field<string>("PostalCode"),
                                                    IsPostalAddress = d.Field<bool>("IsPostalAddress"),
                                                    IsDeliveryAddress = d.Field<bool>("IsDeliveryAddress"),
                                                    IsPhysicalAddress = d.Field<bool>("IsPhysicalAddress"),
                                                    IsPaymentAddress = d.Field<bool>("IsPaymentAddress"),
                                                    IsActive = d.Field<bool>("IsActive"),
                                                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                                                    EditDate = d.Field<DateTime>("EditDate"),
                                                }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Address.GetMasterSupplierAddressList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public MasterSupplierAddressListResponseV2 GetMasterSupplierAddressListV2(string SupplierNumber)
        {
            MasterSupplierAddressListResponseV2 list = new MasterSupplierAddressListResponseV2();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterAddressDetailsBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.SupplierAddressList = (from d in dt.AsEnumerable()
                                                select new MasterSupplierAddressV2
                                                {
                                                    AddressID = d.Field<int>("AddressID"),
                                                    IsPreferred = d.Field<bool>("IsPreferred"),
                                                    IsActive = d.Field<bool>("IsActive"),
                                                    AddressTypeCode = d.Field<string>("AddressTypeCode"),
                                                    AddressSource = d.Field<string>("AddressSource"),
                                                    AddressLine1 = d.Field<string>("AddressLine1"),
                                                    AddressLine2 = d.Field<string>("AddressLine2"),
                                                    CountryCode = d.Field<string>("CountryCode"),
                                                    ProvinceCode = d.Field<string>("ProvinceCode"),
                                                    DistrictCode = d.Field<string>("DistrictCode"),
                                                    MunicipalityCode = d.Field<string>("MunicipalityCode"),
                                                    CityCode = d.Field<string>("CityCode"),
                                                    SuburbCode = d.Field<string>("SuburbCode"),
                                                    WardCode = d.Field<string>("WardCode"),
                                                    PostalCode = d.Field<string>("PostalCode"),
                                                    IsPostalAddress = d.Field<bool>("IsPostalAddress"),
                                                    IsDeliveryAddress = d.Field<bool>("IsDeliveryAddress"),
                                                    IsPhysicalAddress = d.Field<bool>("IsPhysicalAddress"),
                                                    IsPaymentAddress = d.Field<bool>("IsPaymentAddress"),
                                                    Field1 = d.Field<string>("Field1"),
                                                    Field2 = d.Field<string>("Field2"),
                                                    Field3 = d.Field<string>("Field3"),
                                                    CreatedDate = d.Field<DateTime>("CreatedDate"),
                                                    EditDate = d.Field<DateTime>("EditDate"),
                                                }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Address.GetMasterSupplierAddressList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public MasterSupplierComplianceAddressListResponse GetMasterSupplierComplianceAddressList(string SupplierNumber)
        {
            MasterSupplierComplianceAddressListResponse list = new MasterSupplierComplianceAddressListResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAddressDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list.SupplierAddressList = (from d in dt.AsEnumerable()
                                                select new MasterSupplierAddress
                                                {
                                                    AddressTypeCode = d.Field<string>("AddressTypeCode"),
                                                    AddressTypeName = d.Field<string>("AddressTypeName"),
                                                    ProvinceName = d.Field<string>("ProvinceName"),
                                                    DistrictName = d.Field<string>("DistrictName"),
                                                    MunicipalityName = d.Field<string>("MunicipalityName"),
                                                    CityName = d.Field<string>("CityName"),
                                                    SuburbName = d.Field<string>("SuburbName")
                                                }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Address.GetMasterSupplierAddressList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestAddress
        /// </summary>
        public void DeleteAddressRequest()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressId),
                    SQL.SQLParameter("RequestRemovedOut", SqlDbType.Bit, 1, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestRemovedOut"].Value != DBNull.Value)
                    {
                        RequestRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestRemovedOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.DeleteRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert or Update Methods
        /// <summary>
        /// Inserts or updates the specified RequestAddress
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressId),
                    SQL.SQLParameter("HasPreferred", SqlDbType.Bit,HasPreferred),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("AddressSource", SqlDbType.VarChar, AddressSource),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
                    SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("SameAsPostal", SqlDbType.Bit, SameAsPostal),
                    SQL.SQLParameter("SameAsDelivery", SqlDbType.Bit, SameAsDelivery),
                    SQL.SQLParameter("SameAsPhysical", SqlDbType.Bit, SameAsPhysical),
                    SQL.SQLParameter("SameAsPayment", SqlDbType.Bit, SameAsPayment),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int,MasterAddressId),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierIdentificationId),
                    SQL.SQLParameter("ReqSupplierID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestAddressIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestAddressIDOut"].Value != DBNull.Value)
                    {
                        RequestAddressId = (int)sqlManager.CurrentCommand.Parameters["RequestAddressIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.AddUpdateRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified RequestAddress
        /// </summary>
        public void UpdateRequestAddress()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressId),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("SameAsPostal", SqlDbType.Bit, SameAsPostal),
                    SQL.SQLParameter("SameAsDelivery", SqlDbType.Bit, SameAsDelivery),
                    SQL.SQLParameter("SameAsPhysical", SqlDbType.Bit, SameAsPhysical),
                    SQL.SQLParameter("SameAsPayment", SqlDbType.Bit, SameAsPayment),
                    SQL.SQLParameter("HasPreferred", SqlDbType.Bit,HasPreferred),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("ReqSupplierID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierIdentificationId),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.UpdateRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}
