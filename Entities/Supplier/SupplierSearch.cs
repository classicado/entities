using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Models.Request;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierSearch : EntityBase
    {
        public int InputUserID { get; set; }

        public SupplierSearch()
        {
            sqlManager = new SqlDataManager("DBConnectionRS", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        public List<CommodityAutoCompleteResponse> GetCommodityAutoComplete(AutoCompleteSearchValue SearchValue)
        {
            List<CommodityAutoCompleteResponse> list = new List<CommodityAutoCompleteResponse>();

            try
            {
                if(string.IsNullOrWhiteSpace(SearchValue.AutoCompleteValue))
                {
                    SearchValue.AutoCompleteValue = "";
                }

                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetCommodityAutoComplete", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputCommoditySearchPhrase", SqlDbType.VarChar, SearchValue.AutoCompleteValue.Trim())
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityAutoCompleteResponse
                            {
                                CommodityName = d.Field<String>("CommodityName"),
                                CommodityType = d.Field<String>("CommodityType"),
                                CommodityID = d.Field<int>("CommodityID")
                            }).ToList<CommodityAutoCompleteResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetCommodityAutoComplete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<LocationAutoCompletResponse> GetLocationAutoComplete(AutoCompleteSearchValue SearchValue)
        {
            List<LocationAutoCompletResponse> list = new List<LocationAutoCompletResponse>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetLocationAutoComplete", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("@InputLocationSearchPhrase", SqlDbType.VarChar, SearchValue.AutoCompleteValue),
                    SQL.SQLParameter("@InputLocationSearchType", SqlDbType.VarChar, SearchValue.AutoCompleteValueType)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LocationAutoCompletResponse
                            {
                                LocationName = d.Field<String>("LocationConcat"),
                                LocationType = d.Field<String>("LocationType"),
                                LocationID = d.Field<int>("LocationID")
                            }).ToList<LocationAutoCompletResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetLocationAutoComplet");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<NameAutoCompleteResponse> GetNameAutoComplete(AutoCompleteSearchValue SearchValue)
        {
            List<NameAutoCompleteResponse> list = new List<NameAutoCompleteResponse>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetNameAutoComplete", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputNameSearchPhrase", SqlDbType.VarChar, SearchValue.AutoCompleteValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new NameAutoCompleteResponse
                            {
                                SupplierName = d.Field<String>("SupplierName"),
                                SupplierType = d.Field<String>("SupplierType"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID")
                            }).ToList<NameAutoCompleteResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetNameAutoComplete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<LocationFilterAndCountsResponse> GetLocationFilterAndCounts(LocationFilterAndCountsRequest SearchValue)
        {
            List<LocationFilterAndCountsResponse> list = new List<LocationFilterAndCountsResponse>();

            if (SearchValue.SupplierName == null)
            {
                SearchValue.SupplierName = "";
            }

            if (SearchValue.CommodityName == null)
            {
                SearchValue.CommodityName = "";
            }

            if (SearchValue.LocationName == null)
            {
                SearchValue.LocationName = "";
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetLocationFilterAndCounts", CommandType.StoredProcedure, new List<SqlParameter>() {
                      SQL.SQLParameter("@InputLocalitySearchPhrase", SqlDbType.VarChar, SearchValue.LocationName)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LocationFilterAndCountsResponse
                            {
                                LocationName = d.Field<String>("Location"),
                                LocationType = d.Field<String>("Type"),
                                SuppliersCount = d.Field<int>("Suppliers").ToString(),
                                LocationID = d.Field<int>("LocalityID")
                            }).ToList<LocationFilterAndCountsResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetLocationFilterAndCounts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<CommodityFilterAndCountResponse> GetCommodityFilterAndCount(CommodityFilterAndCountRequest SearchValue)
        {
            List<CommodityFilterAndCountResponse> list = new List<CommodityFilterAndCountResponse>();

            if (SearchValue.SupplierName == null)
            {
                SearchValue.SupplierName = "";
            }

            if (SearchValue.CommodityName == null)
            {
                SearchValue.CommodityName = "";
            }

            if (SearchValue.LocationName == null)
            {
                SearchValue.LocationName = "";
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetCommodityFilterAndCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                     SQL.SQLParameter("@InputCommoditySearchPhrase", SqlDbType.VarChar, SearchValue.CommodityName)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommodityFilterAndCountResponse
                            {
                                CommodityName = d.Field<String>("Commodity"),
                                CommodityType = d.Field<String>("Type"),
                                CommodityID = d.Field<int>("CommID")
                            }).ToList<CommodityFilterAndCountResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetCommodityFilterAndCount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SearchResultsInclNameResponse> GetSearchResultsInclName(SearchRequest SearchValue)
        {
            List<SearchResultsInclNameResponse> list = new List<SearchResultsInclNameResponse>();

            if (SearchValue.InputSupplierName == null)
            {
                SearchValue.InputSupplierName = "";
            }

            if (SearchValue.InputCommoditySearchPhrase == null)
            {
                SearchValue.InputCommoditySearchPhrase = "";
            }

            if (SearchValue.InputLocationSearchPhrase == null)
            {
                SearchValue.InputLocationSearchPhrase = "";
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetSearchResultsInclName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputSupplierName", SqlDbType.VarChar, SearchValue.InputSupplierName),
                    SQL.SQLParameter("@InputCommoditySearchPhrase", SqlDbType.VarChar, SearchValue.InputCommoditySearchPhrase),
                    SQL.SQLParameter("@InputLocationSearchPhrase", SqlDbType.VarChar, SearchValue.InputLocationSearchPhrase),
                    SQL.SQLParameter("@InputSortOrder", SqlDbType.VarChar, SearchValue.InputSortOrder),
                    SQL.SQLParameter("@InputSortField", SqlDbType.VarChar, SearchValue.InputSortField),
                    SQL.SQLParameter("@InputSegmentID", SqlDbType.VarChar, SearchValue.InputSegmentID),
                    SQL.SQLParameter("@InputFamilyID", SqlDbType.VarChar, SearchValue.InputFamilyID),
                    SQL.SQLParameter("@InputClassID", SqlDbType.VarChar, SearchValue.InputClassID),
                    SQL.SQLParameter("@InputCommodityID", SqlDbType.VarChar, SearchValue.InputCommodityID),
                    SQL.SQLParameter("@InputSupplierNameID", SqlDbType.VarChar, SearchValue.InputSupplierNameID),
                    SQL.SQLParameter("@InputDistrictID", SqlDbType.VarChar, SearchValue.InputDistrictID),
                    SQL.SQLParameter("@InputProvinceID", SqlDbType.VarChar, SearchValue.InputProvinceID),
                    SQL.SQLParameter("@InputMunicipalityID", SqlDbType.VarChar, SearchValue.InputMunicipalityID),
                    SQL.SQLParameter("@InputCityID", SqlDbType.VarChar, SearchValue.InputCityID),
                    SQL.SQLParameter("@InputSuburbID", SqlDbType.VarChar, SearchValue.InputSuburbID),
                    SQL.SQLParameter("@InputSupplierTaxStatus", SqlDbType.Bit, SearchValue.SupplierTaxStatus),
                    SQL.SQLParameter("@InputSupplierLocalAddress", SqlDbType.Bit, SearchValue.SupplierLocalAddress),
                    SQL.SQLParameter("@InputSupplierLocalPreferredAddress", SqlDbType.Bit, SearchValue.SupplierLocalPreferredAddress),
                    SQL.SQLParameter("@InputHasValidBank", SqlDbType.Bit, SearchValue.HasValidBankAccount),


                    SQL.SQLParameter("@InputValueAddingSupplier", SqlDbType.Bit, SearchValue.IsValueAddingSupplier),
                    SQL.SQLParameter("@InputBlackOwnership", SqlDbType.Bit, SearchValue.HasBlackOwnership),
                    SQL.SQLParameter("@InputBlackWomanOwnership", SqlDbType.Bit, SearchValue.HasBlackWomanOwnership),
                    SQL.SQLParameter("@InputSupplierBBBEELevel", SqlDbType.VarChar, SearchValue.SelectedBeeStatusLevel),
                    //SQL.SQLParameter("@InputLevelContribution", SqlDbType.Int,SearchValue.SelectedBeeStatusLevel!=null? 
                    //int.Parse(SearchValue.SelectedBeeStatusLevel):(int?)null),
                    SQL.SQLParameter("@InputHasYouth", SqlDbType.Bit, SearchValue.HasYouth),
                    SQL.SQLParameter("@InputHasDisability", SqlDbType.Bit, SearchValue.HasDisabled),
                    SQL.SQLParameter("@InputHasMilitaryVets", SqlDbType.Bit, SearchValue.HasMilitaryVets),

                    SQL.SQLParameter("@InputDemographicOperator", SqlDbType.VarChar, SearchValue.DemographicOperator),
                    SQL.SQLParameter("@InputHasWomen", SqlDbType.Bit, SearchValue.HasWomen),
                    SQL.SQLParameter("@InputEntTypeEME", SqlDbType.Bit, SearchValue.EntTypeEME),
                    SQL.SQLParameter("@InputEntTypeQSE", SqlDbType.Bit, SearchValue.EntTypeQSE),
                    SQL.SQLParameter("@InputEntTypeGE", SqlDbType.Bit, SearchValue.EntTypeGE),
                    SQL.SQLParameter("@InputOwnership51Perc", SqlDbType.Bit, SearchValue.Ownership51Perc),
                    SQL.SQLParameter("@InputOwnership51PercAtleast", SqlDbType.Bit, SearchValue.InputOwnership51PercAtleast),
                    
                    SQL.SQLParameter("@InputFormedCooperative", SqlDbType.Bit, SearchValue.FormedCooperative),
                    SQL.SQLParameter("@InputLivingAreaRTU", SqlDbType.Bit, SearchValue.LivingAreaRTU),

                    SQL.SQLParameter("@InputAccreditationBodyList", SqlDbType.VarChar, SearchValue.InputAccreditationBodyList),
                    SQL.SQLParameter("@InputAccreditationOperator", SqlDbType.VarChar, SearchValue.InputAccreditationOperator),
                    SQL.SQLParameter("@InputAccreditationClassGrade", SqlDbType.VarChar, SearchValue.InputAccreditationClassGrade),
                    SQL.SQLParameter("@InputAccreditationPotentiallyEmerging", SqlDbType.Bit, SearchValue.InputAccreditationPotentiallyEmerging),
                    SQL.SQLParameter("@InputCacheForPaging", SqlDbType.Bit, SearchValue.InputCacheForPaging),
                    SQL.SQLParameter("@InputUserID", SqlDbType.Int, InputUserID),
                    SQL.SQLParameter("@UserSearchResultsLimit", SqlDbType.Int, SearchValue.UserSearchResultsLimit),
                    SQL.SQLParameter("@RFQID", SqlDbType.Int, SearchValue.RFQID),

                    SQL.SQLParameter("@ExcludeSuppliersInvited", SqlDbType.Bit, SearchValue.ExcludeSuppliersInvited),
                    SQL.SQLParameter("@ExcludeSuppliersAwarded", SqlDbType.Bit, SearchValue.ExcludeSuppliersAwarded),
                    SQL.SQLParameter("@ExcludeSuppliersIssuedAPurchaseOrder", SqlDbType.Bit, SearchValue.ExcludeSuppliersIssuedAPurchaseOrder),
                    SQL.SQLParameter("@ExcludeSuppliersSelectedPeriod", SqlDbType.VarChar, SearchValue.ExcludeSuppliersSelectedPeriod),
                    SQL.SQLParameter("@ExcludeSuppliersInvitedByThisOoSID", SqlDbType.Int, SearchValue.ExcludeSuppliersInvitedByThisOoSID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SearchResultsInclNameResponse
                            {
                                SupplierName = (d["SupplierNumber"]) != DBNull.Value ? d.Field<String>("SupplierNumber") : "",
                                SupplierLegalName = (d["LegalName"]) != DBNull.Value ? d.Field<String>("LegalName") : "",
                                SupplierTradingName = (d["TradingName"]) != DBNull.Value ? d.Field<String>("TradingName") : "",
                                PreferedContactName = (d["Name"]) != DBNull.Value ? d.Field<String>("Name") : "",
                                PreferedContactSurname = (d["Surname"]) != DBNull.Value ? d.Field<String>("Surname") : "",
                                PreferedContactEmail = (d["EmailAddress"]) != DBNull.Value ? d.Field<String>("EmailAddress") : "",
                                PreferedContactCellphone = (d["CellphoneNumber"]) != DBNull.Value ? d.Field<String>("CellphoneNumber") : "",
                                SupplierTaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                SupplierLocalAddress = (d["LocalAddress"]) != DBNull.Value ? d.Field<bool>("LocalAddress") : false,
                                SupplierLocalPreferredAddress = (d["LocalPreferredAddress"]) != DBNull.Value ? d.Field<bool>("LocalPreferredAddress") : false,
                                RegistrationCode = (d["RegistrationCode"]) != DBNull.Value ? d.Field<Guid>("RegistrationCode").ToString() : "",
                                MasterSupplierIdentificationID = (d["MasterSupplierIdentificationID"]) != DBNull.Value ? d.Field<int>("MasterSupplierIdentificationID") : 0,
                                RowNumber = (d["RowNumber"]) != DBNull.Value ? d.Field<long>("RowNumber") : 0,
                                SupplierEnterpriseType = (d["SupplierEnterpriseType"]) != DBNull.Value ? d.Field<String>("SupplierEnterpriseType") : "",
                                SupplierAccreditations = (d["SupplierAccreditations"]) != DBNull.Value ? d.Field<String>("SupplierAccreditations") : "None",
                                BBBEELevelOfContribution = (d["BBBEELevelOfContribution"]) != DBNull.Value ? d.Field<String>("BBBEELevelOfContribution") : "None",
                                //SupplierBBBEELevel = d.Field<String>("BBBEE"),
                                //RestrictedSupplier = d.Field<Boolean>("RestrictedSupplier"),
                                //SearchRelavanceScore = d.Field<decimal>("Relevance")

                            }).ToList<SearchResultsInclNameResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetSearchResultsInclName");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SearchResultsInclNameResponse> GetSearchResultsInclNameForTabs(SearchRequest SearchValue, string supplierNumber = "")
        {
            List<SearchResultsInclNameResponse> list = new List<SearchResultsInclNameResponse>();

            if (SearchValue.InputSupplierName == null)
            {
                SearchValue.InputSupplierName = "";
            }

            if (SearchValue.InputCommoditySearchPhrase == null)
            {
                SearchValue.InputCommoditySearchPhrase = "";
            }

            if (SearchValue.InputLocationSearchPhrase == null)
            {
                SearchValue.InputLocationSearchPhrase = "";
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetSearchResultsInclNameForTabs", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputSupplierName", SqlDbType.VarChar, SearchValue.InputSupplierName),
                    SQL.SQLParameter("@InputCommoditySearchPhrase", SqlDbType.VarChar, SearchValue.InputCommoditySearchPhrase),
                    SQL.SQLParameter("@InputLocationSearchPhrase", SqlDbType.VarChar, SearchValue.InputLocationSearchPhrase),
                    SQL.SQLParameter("@InputSortOrder", SqlDbType.VarChar, SearchValue.InputSortOrder),
                    SQL.SQLParameter("@InputSortField", SqlDbType.VarChar, SearchValue.InputSortField),
                    SQL.SQLParameter("@InputSegmentID", SqlDbType.VarChar, SearchValue.InputSegmentID),
                    SQL.SQLParameter("@InputFamilyID", SqlDbType.VarChar, SearchValue.InputFamilyID),
                    SQL.SQLParameter("@InputClassID", SqlDbType.VarChar, SearchValue.InputClassID),
                    SQL.SQLParameter("@InputCommodityID", SqlDbType.VarChar, SearchValue.InputCommodityID),
                    SQL.SQLParameter("@InputSupplierNameID", SqlDbType.VarChar, SearchValue.InputSupplierNameID),
                    SQL.SQLParameter("@InputDistrictID", SqlDbType.VarChar, SearchValue.InputDistrictID),
                    SQL.SQLParameter("@InputProvinceID", SqlDbType.VarChar, SearchValue.InputProvinceID),
                    SQL.SQLParameter("@InputMunicipalityID", SqlDbType.VarChar, SearchValue.InputMunicipalityID),
                    SQL.SQLParameter("@InputCityID", SqlDbType.VarChar, SearchValue.InputCityID),
                    SQL.SQLParameter("@InputSuburbID", SqlDbType.VarChar, SearchValue.InputSuburbID),
                    SQL.SQLParameter("@InputSupplierTaxStatus", SqlDbType.Bit, SearchValue.SupplierTaxStatus),
                    SQL.SQLParameter("@InputSupplierLocalAddress", SqlDbType.Bit, SearchValue.SupplierLocalAddress),
                    SQL.SQLParameter("@InputSupplierLocalPreferredAddress", SqlDbType.Bit, SearchValue.SupplierLocalPreferredAddress),
                    SQL.SQLParameter("@InputHasValidBank", SqlDbType.Bit, SearchValue.HasValidBankAccount),


                    SQL.SQLParameter("@InputValueAddingSupplier", SqlDbType.Bit, SearchValue.IsValueAddingSupplier),
                    SQL.SQLParameter("@InputBlackOwnership", SqlDbType.Bit, SearchValue.HasBlackOwnership),
                    SQL.SQLParameter("@InputBlackWomanOwnership", SqlDbType.Bit, SearchValue.HasBlackWomanOwnership),
                    SQL.SQLParameter("@InputSupplierBBBEELevel", SqlDbType.VarChar, SearchValue.SelectedBeeStatusLevel),
                    //SQL.SQLParameter("@InputLevelContribution", SqlDbType.Int,SearchValue.SelectedBeeStatusLevel!=null? 
                    //int.Parse(SearchValue.SelectedBeeStatusLevel):(int?)null),
                    SQL.SQLParameter("@InputHasYouth", SqlDbType.Bit, SearchValue.HasYouth),
                    SQL.SQLParameter("@InputHasDisability", SqlDbType.Bit, SearchValue.HasDisabled),
                    SQL.SQLParameter("@InputHasMilitaryVets", SqlDbType.Bit, SearchValue.HasMilitaryVets),

                    SQL.SQLParameter("@InputDemographicOperator", SqlDbType.VarChar, SearchValue.DemographicOperator),
                    SQL.SQLParameter("@InputHasWomen", SqlDbType.Bit, SearchValue.HasWomen),
                    SQL.SQLParameter("@InputEntTypeEME", SqlDbType.Bit, SearchValue.EntTypeEME),
                    SQL.SQLParameter("@InputEntTypeQSE", SqlDbType.Bit, SearchValue.EntTypeQSE),
                    SQL.SQLParameter("@InputEntTypeGE", SqlDbType.Bit, SearchValue.EntTypeGE),
                    SQL.SQLParameter("@InputOwnership51Perc", SqlDbType.Bit, SearchValue.Ownership51Perc),
                    SQL.SQLParameter("@InputOwnership51PercAtleast", SqlDbType.Bit, SearchValue.InputOwnership51PercAtleast),
                    SQL.SQLParameter("@InputFormedCooperative", SqlDbType.Bit, SearchValue.FormedCooperative),
                    SQL.SQLParameter("@InputLivingAreaRTU", SqlDbType.Bit, SearchValue.LivingAreaRTU),

                    SQL.SQLParameter("@InputAccreditationBodyList", SqlDbType.VarChar, SearchValue.InputAccreditationBodyList),
                    SQL.SQLParameter("@InputAccreditationOperator", SqlDbType.VarChar, SearchValue.InputAccreditationOperator),
                    SQL.SQLParameter("@InputAccreditationClassGrade", SqlDbType.VarChar, SearchValue.InputAccreditationClassGrade),
                    SQL.SQLParameter("@InputAccreditationPotentiallyEmerging", SqlDbType.Bit, SearchValue.InputAccreditationPotentiallyEmerging),
                    SQL.SQLParameter("@InputCacheForPaging", SqlDbType.Bit, SearchValue.InputCacheForPaging),
                    SQL.SQLParameter("@InputUserID", SqlDbType.Int, InputUserID),
                    SQL.SQLParameter("@UserSearchResultsLimit", SqlDbType.Int, SearchValue.UserSearchResultsLimit),
                    SQL.SQLParameter("@RFQID", SqlDbType.Int, SearchValue.RFQID),

                    SQL.SQLParameter("@ExcludeSuppliersInvited", SqlDbType.Bit, SearchValue.ExcludeSuppliersInvited),
                    SQL.SQLParameter("@ExcludeSuppliersAwarded", SqlDbType.Bit, SearchValue.ExcludeSuppliersAwarded),
                    SQL.SQLParameter("@ExcludeSuppliersIssuedAPurchaseOrder", SqlDbType.Bit, SearchValue.ExcludeSuppliersIssuedAPurchaseOrder),
                    SQL.SQLParameter("@ExcludeSuppliersSelectedPeriod", SqlDbType.VarChar, SearchValue.ExcludeSuppliersSelectedPeriod),
                    SQL.SQLParameter("@ExcludeSuppliersInvitedByThisOoSID", SqlDbType.Int, SearchValue.ExcludeSuppliersInvitedByThisOoSID),
                    SQL.SQLParameter("@SupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SearchResultsInclNameResponse
                            {
                                SupplierName = (d["SupplierNumber"]) != DBNull.Value ? d.Field<String>("SupplierNumber") : "",
                                SupplierLegalName = (d["LegalName"]) != DBNull.Value ? d.Field<String>("LegalName") : "",
                                SupplierTradingName = (d["TradingName"]) != DBNull.Value ? d.Field<String>("TradingName") : "",
                                PreferedContactName = (d["Name"]) != DBNull.Value ? d.Field<String>("Name") : "",
                                PreferedContactSurname = (d["Surname"]) != DBNull.Value ? d.Field<String>("Surname") : "",
                                PreferedContactEmail = (d["EmailAddress"]) != DBNull.Value ? d.Field<String>("EmailAddress") : "",
                                PreferedContactCellphone = (d["CellphoneNumber"]) != DBNull.Value ? d.Field<String>("CellphoneNumber") : "",
                                SupplierTaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                SupplierLocalAddress = (d["LocalAddress"]) != DBNull.Value ? d.Field<bool>("LocalAddress") : false,
                                RegistrationCode = (d["RegistrationCode"]) != DBNull.Value ? d.Field<Guid>("RegistrationCode").ToString() : "",
                                MasterSupplierIdentificationID = (d["MasterSupplierIdentificationID"]) != DBNull.Value ? d.Field<int>("MasterSupplierIdentificationID") : 0,
                                RowNumber = (d["RowNumber"]) != DBNull.Value ? d.Field<long>("RowNumber") : 0,
                                SupplierEnterpriseType = (d["SupplierEnterpriseType"]) != DBNull.Value ? d.Field<String>("SupplierEnterpriseType") : "",
                                SupplierAccreditations = (d["SupplierAccreditations"]) != DBNull.Value ? d.Field<String>("SupplierAccreditations") : "None",
                                BBBEELevelOfContribution = (d["BBBEELevelOfContribution"]) != DBNull.Value ? d.Field<String>("BBBEELevelOfContribution") : "None",
                                //SupplierBBBEELevel = d.Field<String>("BBBEE"),
                                //RestrictedSupplier = d.Field<Boolean>("RestrictedSupplier"),
                                //SearchRelavanceScore = d.Field<decimal>("Relevance")
                                TaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                IsGovEmp = (d["IsGovEmp"]) != DBNull.Value ? d.Field<bool>("IsGovEmp") : false,
                                IsSupplierRestricted = (d["IsSupplierRestricted"]) != DBNull.Value ? d.Field<bool>("IsSupplierRestricted") : false,
                                IsAnyDirectorRestricted = (d["IsAnyDirectorRestricted"]) != DBNull.Value ? d.Field<bool>("IsAnyDirectorRestricted") : false,
                                TaxValidationResponseMsg = d.Field<string>("TaxValidationResponseMsg"),
                                PossibleCollusionCount = d.Field<int>("PossibleCollusion"),
                                MasterBBBEEDetailsID = (d["MasterBBBEEDetailsID"]) != DBNull.Value ? d.Field<int>("MasterBBBEEDetailsID") : 0,
                                BBBEEStatusID = (d["BBBEEStatusID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusID") : 0,
                                BBBEEStatusLevelOfContributorID = (d["BBBEEStatusLevelOfContributorID"]) != DBNull.Value ? d.Field<int>("BBBEEStatusLevelOfContributorID") : 0

                            }).ToList<SearchResultsInclNameResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetSearchResultsInclNameForTabs");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SearchResultsInclNameResponse> GetSearchResultsInclName(SubscriptionListRequest SearchValue)
        {
            List<SearchResultsInclNameResponse> list = new List<SearchResultsInclNameResponse>();

            if (SearchValue.InputSupplierName == null)
            {
                SearchValue.InputSupplierName = "";
            }

            if (SearchValue.Code == null)
            {
                SearchValue.Code = "";
            }

            if (SearchValue.Location == null)
            {
                SearchValue.Location = "";
            }

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetSearchResultsNotificationSubscription", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputSupplierName", SqlDbType.VarChar, SearchValue.InputSupplierName),
                    SQL.SQLParameter("@InputCommoditySearchPhrase", SqlDbType.VarChar, SearchValue.Code),
                    SQL.SQLParameter("@InputLocationSearchPhrase", SqlDbType.VarChar, SearchValue.Location),
                    SQL.SQLParameter("@InputSortOrder", SqlDbType.VarChar, SearchValue.InputSortOrder),
                    SQL.SQLParameter("@InputSortField", SqlDbType.VarChar, SearchValue.InputSortField),
                    SQL.SQLParameter("@InputSegmentID", SqlDbType.VarChar, SearchValue.InputSegmentID),
                    SQL.SQLParameter("@InputFamilyID", SqlDbType.VarChar, SearchValue.InputFamilyID),
                    SQL.SQLParameter("@InputClassID", SqlDbType.VarChar, SearchValue.InputClassID),
                    SQL.SQLParameter("@InputCommodityID", SqlDbType.VarChar, SearchValue.InputCommodityID),
                    SQL.SQLParameter("@InputSupplierNameID", SqlDbType.VarChar, SearchValue.InputSupplierNameID),
                    SQL.SQLParameter("@InputDistrictID", SqlDbType.VarChar, SearchValue.InputDistrictID),
                    SQL.SQLParameter("@InputProvinceID", SqlDbType.VarChar, SearchValue.InputProvinceID),
                    SQL.SQLParameter("@InputMunicipalityID", SqlDbType.VarChar, SearchValue.InputMunicipalityID),
                    SQL.SQLParameter("@InputCityID", SqlDbType.VarChar, SearchValue.InputCityID),
                    SQL.SQLParameter("@InputSuburbID", SqlDbType.VarChar, SearchValue.InputSuburbID),
                    SQL.SQLParameter("@InputSupplierTaxStatus", SqlDbType.Bit, SearchValue.SupplierTaxStatus),
                    SQL.SQLParameter("@InputSupplierLocalAddress", SqlDbType.Bit, SearchValue.SupplierLocalAddress),
                    SQL.SQLParameter("@InputSupplierLocalPreferredAddress", SqlDbType.Bit, SearchValue.SupplierLocalPreferredAddress),
                    SQL.SQLParameter("@InputHasValidBank", SqlDbType.Bit, SearchValue.HasValidBankAccount),

                    SQL.SQLParameter("@InputValueAddingSupplier", SqlDbType.Bit, SearchValue.IsValueAddingSupplier),
                    SQL.SQLParameter("@InputBlackOwnership", SqlDbType.Bit, SearchValue.HasBlackOwnership),
                    SQL.SQLParameter("@InputBlackWomanOwnership", SqlDbType.Bit, SearchValue.HasBlackWomanOwnership),
                    SQL.SQLParameter("@InputSupplierBBBEELevel", SqlDbType.VarChar, SearchValue.SelectedBeeStatusLevel),
                    //SQL.SQLParameter("@InputLevelContribution", SqlDbType.Int,SearchValue.SelectedBeeStatusLevel!=null? 
                    //int.Parse(SearchValue.SelectedBeeStatusLevel):(int?)null),
                    SQL.SQLParameter("@InputHasYouth", SqlDbType.Bit, SearchValue.HasYouth),
                    SQL.SQLParameter("@InputHasDisability", SqlDbType.Bit, SearchValue.HasDisabled),
                    SQL.SQLParameter("@InputHasMilitaryVets", SqlDbType.Bit, SearchValue.HasMilitaryVets),

                    SQL.SQLParameter("@InputDemographicOperator", SqlDbType.VarChar, SearchValue.DemographicOperator),
                    SQL.SQLParameter("@InputHasWomen", SqlDbType.Bit, SearchValue.HasWomen),
                    SQL.SQLParameter("@InputEntTypeEME", SqlDbType.Bit, SearchValue.EntTypeEME),
                    SQL.SQLParameter("@InputEntTypeQSE", SqlDbType.Bit, SearchValue.EntTypeQSE),
                    SQL.SQLParameter("@InputEntTypeGE", SqlDbType.Bit, SearchValue.EntTypeGE),
                    SQL.SQLParameter("@InputOwnership51Perc", SqlDbType.Bit, SearchValue.Ownership51Perc),
                    SQL.SQLParameter("@InputFormedCooperative", SqlDbType.Bit, SearchValue.FormedCooperative),
                    SQL.SQLParameter("@InputLivingAreaRTU", SqlDbType.Bit, SearchValue.LivingAreaRTU),

                    SQL.SQLParameter("@InputAccreditationBodyList", SqlDbType.VarChar, SearchValue.InputAccreditationBodyList),
                    SQL.SQLParameter("@InputAccreditationOperator", SqlDbType.VarChar, SearchValue.InputAccreditationOperator),
                    SQL.SQLParameter("@InputAccreditationClassGrade", SqlDbType.VarChar, SearchValue.InputAccreditationClassGrade),
                    SQL.SQLParameter("@InputAccreditationPotentiallyEmerging", SqlDbType.Bit, SearchValue.InputAccreditationPotentiallyEmerging),
                    SQL.SQLParameter("@InputCacheForPaging", SqlDbType.Bit, SearchValue.InputCacheForPaging),
                    SQL.SQLParameter("@InputUserID", SqlDbType.Int, InputUserID),
                    SQL.SQLParameter("@UserSearchResultsLimit", SqlDbType.Int, SearchValue.UserSearchResultsLimit),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SearchResultsInclNameResponse
                            {
                                SupplierName = (d["SupplierNumber"]) != DBNull.Value ? d.Field<String>("SupplierNumber") : "",
                                SupplierLegalName = (d["LegalName"]) != DBNull.Value ? d.Field<String>("LegalName") : "",
                                SupplierTradingName = (d["TradingName"]) != DBNull.Value ? d.Field<String>("TradingName") : "",
                                PreferedContactName = (d["Name"]) != DBNull.Value ? d.Field<String>("Name") : "",
                                PreferedContactSurname = (d["Surname"]) != DBNull.Value ? d.Field<String>("Surname") : "",
                                PreferedContactEmail = (d["EmailAddress"]) != DBNull.Value ? d.Field<String>("EmailAddress") : "",
                                PreferedContactCellphone = (d["CellphoneNumber"]) != DBNull.Value ? d.Field<String>("CellphoneNumber") : "",
                                SupplierTaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                SupplierLocalAddress = (d["LocalAddress"]) != DBNull.Value ? d.Field<bool>("LocalAddress") : false,
                                RegistrationCode = (d["RegistrationCode"]) != DBNull.Value ? d.Field<Guid>("RegistrationCode").ToString() : "",
                                MasterSupplierIdentificationID = (d["MasterSupplierIdentificationID"]) != DBNull.Value ? d.Field<int>("MasterSupplierIdentificationID") : 0,
                                RowNumber = (d["RowNumber"]) != DBNull.Value ? d.Field<long>("RowNumber") : 0,
                                SupplierEnterpriseType = (d["SupplierEnterpriseType"]) != DBNull.Value ? d.Field<String>("SupplierEnterpriseType") : "",
                                SupplierAccreditations = (d["SupplierAccreditations"]) != DBNull.Value ? d.Field<String>("SupplierAccreditations") : "None",
                                BBBEELevelOfContribution = (d["BBBEELevelOfContribution"]) != DBNull.Value ? d.Field<String>("BBBEELevelOfContribution") : "None",
                                //SupplierBBBEELevel = d.Field<String>("BBBEE"),
                                //RestrictedSupplier = d.Field<Boolean>("RestrictedSupplier"),
                                //SearchRelavanceScore = d.Field<decimal>("Relevance")

                            }).ToList<SearchResultsInclNameResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetSearchResultsInclName");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SearchResultsInclNameResponse> GetSearchResultsInclNamePaging(SearchPagingRequest request)
        {
            List<SearchResultsInclNameResponse> list = new List<SearchResultsInclNameResponse>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("FTSGetSearchResultsInclNamePaging", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RowNumberCurrent", SqlDbType.BigInt, request.RowNumberCurrent),
                    SQL.SQLParameter("@RowNumberMax", SqlDbType.BigInt, request.RowNumberMax),
                    SQL.SQLParameter("@InputUserID", SqlDbType.Int, InputUserID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SearchResultsInclNameResponse
                            {
                                SupplierName = (d["SupplierNumber"]) != DBNull.Value ? d.Field<String>("SupplierNumber") : "",
                                SupplierLegalName = (d["LegalName"]) != DBNull.Value ? d.Field<String>("LegalName") : "",
                                SupplierTradingName = (d["TradingName"]) != DBNull.Value ? d.Field<String>("TradingName") : "",
                                PreferedContactName = (d["Name"]) != DBNull.Value ? d.Field<String>("Name") : "",
                                PreferedContactSurname = (d["Surname"]) != DBNull.Value ? d.Field<String>("Surname") : "",
                                PreferedContactEmail = (d["EmailAddress"]) != DBNull.Value ? d.Field<String>("EmailAddress") : "",
                                PreferedContactCellphone = (d["CellphoneNumber"]) != DBNull.Value ? d.Field<String>("CellphoneNumber") : "",
                                SupplierTaxStatus = (d["TaxStatus"]) != DBNull.Value ? d.Field<bool>("TaxStatus") : false,
                                SupplierLocalAddress = (d["LocalAddress"]) != DBNull.Value ? d.Field<bool>("LocalAddress") : false,
                                SupplierLocalPreferredAddress = (d["LocalPreferredAddress"]) != DBNull.Value ? d.Field<bool>("LocalPreferredAddress") : false,
                                RegistrationCode = (d["RegistrationCode"]) != DBNull.Value ? d.Field<Guid>("RegistrationCode").ToString() : "",
                                MasterSupplierIdentificationID = (d["MasterSupplierIdentificationID"]) != DBNull.Value ? d.Field<int>("MasterSupplierIdentificationID") : 0,
                                RowNumber = (d["RowNumber"]) != DBNull.Value ? d.Field<long>("RowNumber") : 0,
                                SupplierEnterpriseType = (d["SupplierEnterpriseType"]) != DBNull.Value ? d.Field<String>("SupplierEnterpriseType") : "",
                                SupplierAccreditations = (d["SupplierAccreditations"]) != DBNull.Value ? d.Field<String>("SupplierAccreditations") : "None",
                                BBBEELevelOfContribution = (d["BBBEELevelOfContribution"]) != DBNull.Value ? d.Field<String>("BBBEELevelOfContribution") : "None",
                            }).ToList<SearchResultsInclNameResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetSearchResultsInclNamePaging");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public long GetSearchResultsInclNameTotalResults()
        {
            long results = 0;

            try
            {
                sqlManager.ExcecuteNonQuery("FTSGetSearchResultsInclNameTotalResults", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@InputUserID", SqlDbType.Int, InputUserID),
                    SQL.SQLParameter("@Results", SqlDbType.BigInt, 8, ParameterDirection.Output),
                });

                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["@Results"].Value != DBNull.Value)
                    {
                        results = (long)sqlManager.CurrentCommand.Parameters["@Results"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierSearch.GetSearchResultsInclNameTotalResults");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return results;
        }
    }


}
