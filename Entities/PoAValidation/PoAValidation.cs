using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using CentralSupplierDatabase.Models.Request.PoAValidation;
using CentralSupplierDatabase.Models.Response.PoAValidation;

namespace CentralSupplierDatabase.Entities.PoAValidation
{
    public class PoAValidation: EntityBase
    {
        #region Properties
        public int MasterAddressID { get; set; }
        public int MasterAddressFileID { get; set; }
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }
        public string AddressLine1 { get; set; }
        public int ProvinceId { get; set; }
        public int DistrictId { get; set; }
        public int CityId { get; set; }
        public int SuburbId { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public string DaysPoAAged { get; set; }

        #endregion

        /// <summary>
        /// Pulled filtered list of PoAValidation
        /// </summary>
        /// <returns></returns>
        public List<PoAValidation> GetListSearch(PoAValidationListRequest searchValue)
        {
            List<PoAValidation> list = new List<PoAValidation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("PoAValidationSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchParam", SqlDbType.VarChar, searchValue.SearchSupplier),
                    SQL.SQLParameter("physicalAddressLocation", SqlDbType.VarChar, searchValue.PhysicalAddressLocation),
                    SQL.SQLParameter("isMyValidations", SqlDbType.VarChar, searchValue.IsMyVerifications),
                    SQL.SQLParameter("poAValidationStatus", SqlDbType.VarChar, searchValue.SelectedPoAVerificationStatus),
                    SQL.SQLParameter("daysPoAAged", SqlDbType.VarChar, searchValue.SelectedAgedPoANotVerified),
                });

                if (dt.Rows.Count > 0)
                {

                    list = (from d in dt.AsEnumerable()
                            select new PoAValidation
                            {
                                MasterAddressID = d.Field<int>("MasterAddressID"),
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                ProvinceId = d.Field<int>("ProvinceID"),
                                DistrictId = d.Field<int>("DistrictID"),
                                CityId = d.Field<int>("CityID"),
                                SuburbId = d.Field<int>("SuburbID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                ExpiryDate = d.Field<DateTime>("ExpiryOfPOA"),
                                DaysPoAAged = "",
                            }).ToList<PoAValidation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Get PoAValidation by MasterAddressID
        /// </summary>
        /// <returns></returns>
        public PoAValidationResponse GetPoAValidationbyMasterAddressID(int MasterAddressID)
        {
            PoAValidationResponse entity = new PoAValidationResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("PoAValidationSearchByMasterAddressID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, MasterAddressID)
                });

                if (dt.Rows.Count > 0)
                {
                    entity = (from d in dt.AsEnumerable()
                            select new PoAValidationResponse
                            {
                                MasterAddressID = d.Field<int>("MasterAddressID"),
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                AddressTypeID = d.Field<int>("AddressTypeID"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                AddressLine2 = d.Field<string>("AddressLine2"),
                                TradingName = d.Field<string>("TradingName"),
                                CountryID = d.Field<int>("CountryID"),
                                ProvinceID = d.Field<int>("ProvinceID"),
                                DistrictID = d.Field<int>("DistrictID"),
                                MunicipalityID = d.Field<int>("MunicipalityID"),
                                CityID = d.Field<int>("CityID"),
                                SuburbID = d.Field<int>("SuburbID"),
                                WardID = d.Field<int>("WardID"),
                                PostalCode = d.Field<string>("PostalCode"),
                                PoADocumentTypeID = d.Field<int>("AddressDocumentTypeID"),
                                DateOfThePoAValidation = d.Field<DateTime>("DateOnPoA"),
                                PoAFileName = d.Field<string>("Name"),
                                PoAFileUrl = d.Field<string>("FileURL")

                            }).FirstOrDefault();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.PoAValidationResponse.PoAValidationSearchByMasterAddressID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return entity;
        }
    }
}
