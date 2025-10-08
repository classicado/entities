using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.Request;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class MyAddresses : EntityBase
    {
        #region Properties
        public int RequestAddressID { get; set; }
        public string AddressType { get; set; }
        public int AddressTypeID { get; set; }
        public bool IsActive { get; set; }
        public bool IsPreferred { get; set; }
        public string AddressSource { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string PostalCode { get; set; }
        public string Suburb { get; set; }
        public int ProvinceID { get; set; }
        public string Province { get; set; }
       public string District { get; set; }
        public int WardID { get; set; }
        public string WardCode { get; set; }
        public string Municipality { get; set; }
        public string City { get; set; }
        public string RequestStatus { get; set; }
        public int UserID { get; set; }
        public int DistrictID { get; set; }
        public string Country { get; set; }
        public string CountryCode { get; set; }
        public string DetailStatus { get; set; }
        public int MasterAddressID { get; set; }
        public bool HasRequiredAddresses { get; set; }

        public bool SameAsDelivery { get; set; }
        public bool SameAsPhysical { get; set; }
        public bool SameAsPayment { get; set; }
        public bool SameAsPostal { get; set; }

        public int EditUserID { get; set; }
        public int RequestSupplierIdentificationId { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        public bool IsDeskVerified { get; set; }
        public bool IsPOAAttached { get; set; }
        public bool IsThirdPartyVerified { get; set; }
        public bool IsSiteVisitVerified { get; set; }

        public int PassedValidationCount { get; set; }    
        public int FailedValidationCount { get; set; }       
        public int ActivePOAFileCount { get; set; }       
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all RequestAddress for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MyAddresses> GetSupplierAddresses()
        {
            List<MyAddresses> list = new List<MyAddresses>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierAddressList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierIdentificationId),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MyAddresses
                            {
                                RequestAddressID = d.Field<int>("RequestAddressID"),
                                AddressType = d.Field<string>("AddressType"),
                                AddressTypeID = d.Field<int>("AddressTypeID"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                IsActive = d.Field<bool>("IsActive"),
                                AddressSource = d.Field<string>("AddressSource"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                AddressLine2 = d.Field<string>("AddressLine2"),
                                ProvinceID = d.Field<int>("ProvinceID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                WardID = d.Field<int>("WardID"),
                                WardCode = d.Field<string>("WardCode"),
                                Suburb = d.Field<string>("Suburb"),
                                Province = d.Field<string>("Province"),
                                District = d.Field<string>("District"),
                                Municipality = d.Field<string>("Municipality"),
                                City = d.Field<string>("City"),
                                RequestStatus = d.Field<string>("RequestStatus"),
                                DetailStatus = d.Field<string>("DetailStatus"),
                                Country = d.Field<string>("Country"),
                                CountryCode = d.Field<string>("CountryCode"),
                                MasterAddressID = d.Field<int>("MasterAddressID"),
                                EditUserID = d.Field<int>("EditUserID"),
                                SameAsPostal = d.Field<bool>("SameAsPostal"),
                                SameAsPayment = d.Field<bool>("SameAsPayment"),
                                SameAsPhysical = d.Field<bool>("SameAsPhysical"),
                                SameAsDelivery = d.Field<bool>("SameAsDelivery"),
                                PostalCode = d.Field<string>("PostalCode"),
                                IsDeskVerified = d.Field<bool>("IsDeskVerified"),
                                IsPOAAttached = d.Field<bool>("IsPOAAttached"),
                                IsThirdPartyVerified = d.Field<bool>("IsThirdPartyVerified"),
                                IsSiteVisitVerified = d.Field<bool>("IsSiteVisitVerified"),

                                PassedValidationCount = d.Field<int>("PassedValidationCount"),
                                FailedValidationCount = d.Field<int>("FailedValidationCount"),
                                ActivePOAFileCount = d.Field<int>("ActivePOAFileCount")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetSupplierAddresses");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        
        public bool CheckForPostalAddress()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierPostalAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetSupplierPostalAddress");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        ///// <summary>
        ///// Check if supplier has Physical and Postal address. 
        ///// </summary>
        ///// <returns>True if supplier has both a Physical and Postal address</returns>
        //public bool CheckForRequiredAddresses()
        //{
        //    try
        //    {
        //       sqlManager.ExcecuteDataTable("CheckHasRequiredAddresses", CommandType.StoredProcedure, new List<SqlParameter>() {
        //            SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
        //            SQL.SQLParameter("Result", SqlDbType.Bit, 1, ParameterDirection.Output)
        //        });

        //        //Set output values
        //        if (sqlManager.CurrentCommand != null)
        //        {
        //            if (sqlManager.CurrentCommand.Parameters["Result"].Value != DBNull.Value)
        //            {
        //                HasRequiredAddresses = (bool)sqlManager.CurrentCommand.Parameters["Result"].Value;
        //            }
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.CheckHasRequiredAddresses");
        //    }
        //    finally
        //    {
        //        sqlManager.CloseConnectionNoTransaction();
        //    }
        //    return HasRequiredAddresses;
        //}
        #endregion
    }
}
