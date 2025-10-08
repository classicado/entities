using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace CentralSupplierDatabase.Entities
{
    public class MasterAddress : EntityBase
    {
        #region Properties
        public int? MasterAddressID { get; set; }
        public int? MasterSupplierIdentificationID { get; set; }
        public int AddressTypeID { get; set; }
        public int CountryID { get; set; }
        public int ProvinceID { get; set; }
        public int MunicipalityID { get; set; }
        public int SuburbID { get; set; }
        public bool SameAsPostal { get; set; }
        public bool SameAsPayment { get; set; }
        public bool SameAsDelivery { get; set; }
        public bool SameAsPhysical { get; set; }
        public bool IsPreferred { get; set; }
        public bool IsActive { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string AddressSource { get; set; } 
        public string PostalCode { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int CityID { get; set; }
        public int WardID { get; set; }
        public int DistrictID { get; set; }
        public int ResquestAddressId { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedMasterAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterAddressID = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();
                    AddressTypeID = dt.GetDataCellValue(0, "AddressTypeID").ToInt32();

                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    MunicipalityID = dt.GetDataCellValue(0, "MunicipalityID").ToInt32();
                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    SameAsPostal = dt.GetDataCellValue(0, "SameAsPostal").ToBoolean();
                    SameAsDelivery = dt.GetDataCellValue(0, "SameAsDelivery").ToBoolean();
                    SameAsPhysical = dt.GetDataCellValue(0, "SameAsPhysical").ToBoolean();
                    SameAsPayment = dt.GetDataCellValue(0, "SameAsPayment").ToBoolean();
                    IsPreferred = dt.GetDataCellValue(0, "IsPreferred").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                    AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                    AddressSource = dt.GetDataCellValue(0, "AddressSource");
                    PostalCode = dt.GetDataCellValue(0, "PostalCode").ToString();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    CityID = dt.GetDataCellValue(0, "CityID").ToInt32();
                    WardID = dt.GetDataCellValue(0, "WardID").ToInt32();
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddress.SelectMasterAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Update Methods
        /// <summary>
        /// Inserts a MasterAddress
        /// </summary>
        public void AddMaster()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddMasterAddress", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("SameAsPostal", SqlDbType.Bit, SameAsPostal),
                    SQL.SQLParameter("SameAsDelivery", SqlDbType.Bit, SameAsDelivery),
                    SQL.SQLParameter("SameAsPhysical", SqlDbType.Bit, SameAsPhysical),
                    SQL.SQLParameter("SameAsPayment", SqlDbType.Bit, SameAsPayment),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2), 
                    SQL.SQLParameter("AddressSource", SqlDbType.VarChar, AddressSource),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("ResquestAddressId", SqlDbType.Int, ResquestAddressId),
                    SQL.SQLParameter("MasterAddressIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterAddressIDOut"].Value != DBNull.Value)
                    {
                        MasterAddressID = (int)sqlManager.CurrentCommand.Parameters["MasterAddressIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddress.InsertMasterAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Updates the specified MasterAddress
        /// </summary>
        public void UpdateMaster()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateMasterAddress", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("SameAsPostal", SqlDbType.Bit, SameAsPostal),
                    SQL.SQLParameter("SameAsDelivery", SqlDbType.Bit, SameAsDelivery),
                    SQL.SQLParameter("SameAsPhysical", SqlDbType.Bit, SameAsPhysical),
                    SQL.SQLParameter("SameAsPayment", SqlDbType.Bit, SameAsPayment),
                    SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("AddressSource", SqlDbType.VarChar, AddressSource),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
                    SQL.SQLParameter("WardID", SqlDbType.Int, WardID)

                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddress.UpdateMasterAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods
        /// <summary>
        /// Deletes the specified MasterAddress
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterAddress.DeleteMasterAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}