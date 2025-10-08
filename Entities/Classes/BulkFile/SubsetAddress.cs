using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetAddress : EntityBase
    {
        #region Properties
        public int AddressID { get; set; }
        public bool IsPreferred { get; set; }
        public string AddressTypeCode { get; set; }
        public string AddressTypeName { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string CountryCode { get; set; }
        public string CountryName { get; set; }
        public string ProvinceCode { get; set; }
        public string ProvinceName { get; set; }
        public string DistrictCode { get; set; }
        public string DistrictName { get; set; }
        public string MunicipalityCode { get; set; }
        public string MunicipalityName { get; set; }
        public string CityCode { get; set; }
        public string CityName { get; set; }
        public string SuburbCode { get; set; }
        public string SuburbName { get; set; }
        public string WardCode { get; set; }
        public string WardName { get; set; }
        public string PostalCode { get; set; }
        public bool IsPostalAddress { get; set; }
        public bool IsDeliveryAddress { get; set; }
        public bool IsPhysicalAddress { get; set; }
        public bool IsPaymentAddress { get; set; }
        public bool IsActive { get; set; }
        public string CreatedDate { get; set; }
        public string EditDate { get; set; }

        public string Field1 { get; set; } // Placeholder property
        public string Field2 { get; set; } // Placeholder property
        public string Field3 { get; set; } // Placeholder property
        #endregion
 
        public List<SubsetAddress> GetBulkFileSubsetAddressList(string supplierNumber)
        {
            var list = new List<SubsetAddress>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SubsetAddress
                            {
                                AddressID = d.Field<int>("MasterAddressID"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                AddressTypeCode = d.Field<string>("AddressTypeCode"),
                                AddressTypeName = d.Field<string>("AddressTypeName"),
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
                                CreatedDate = d.Field<string>("CreatedDate"),
                                EditDate = d.Field<string>("EditDate"),
                                 
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3")  
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
 
    }
}
