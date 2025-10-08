using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class SearchResults : EntityBase
    {
        #region Properties

        public int UserID { get; set; }
        public Int64 RowNumber { get; set; }
        public DateTime SearchDateTime { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string EmailAddress { get; set; }
        public string CellphoneNumber { get; set; }
        public bool RestrictedSupplier { get; set; }
        public bool LocalAddress { get; set; }
        public Guid RegistrationCode { get; set; }
        public bool TaxStatus { get; set; }
        public bool Restricted { get; set; }
        public bool Active { get; set; }
        public int InBusiness { get; set; }
        public bool Add { get; set; }

        #endregion


        public SearchResults()
        {
            sqlManager = new SqlDataManager("DBConnectionRS", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSearchResults
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchResultsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                   // RowNumber = dt.GetDataCellValue(0, "RowNumber");
                    SearchDateTime = dt.GetDataCellValue(0, "SearchDateTime").ToDateTime();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    RestrictedSupplier = dt.GetDataCellValue(0, "RestrictedSupplier").ToBoolean();
                    LocalAddress = dt.GetDataCellValue(0, "LocalAddress").ToBoolean();
                  //  RegistrationCode = dt.GetDataCellValue(0, "RegistrationCode");
                    TaxStatus = dt.GetDataCellValue(0, "TaxStatus").ToBoolean();
                    Restricted = dt.GetDataCellValue(0, "Restricted").ToBoolean();
                    Active = dt.GetDataCellValue(0, "Active").ToBoolean();
                    InBusiness = dt.GetDataCellValue(0, "InBusiness").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.SelectSearchResultsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SearchResults for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SearchResults> GetListSearch(string searchValue)
        {
            List<SearchResults> list = new List<SearchResults>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSearchResultsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SearchResults
                            {
                                UserID = d.Field<int>("UserID"),
                                RowNumber = d.Field<Int64>("RowNumber"),
                                SearchDateTime = d.Field<DateTime>("SearchDateTime"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                RestrictedSupplier = d.Field<bool>("RestrictedSupplier"),
                                LocalAddress = d.Field<bool>("LocalAddress"),
                                RegistrationCode = d.Field<Guid>("RegistrationCode"),
                                TaxStatus = d.Field<bool>("TaxStatus"),
                                Restricted = d.Field<bool>("Restricted"),
                                Active = d.Field<bool>("Active"),
                                InBusiness = d.Field<int>("InBusiness"),
                                
                            }).ToList<SearchResults>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.SelectSearchResultsListSearch");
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
        /// Inserts or updates the specified SearchResults
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSearchResults", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("RowNumber", SqlDbType.BigInt, RowNumber),
                    SQL.SQLParameter("SearchDateTime", SqlDbType.DateTime, SearchDateTime),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("RestrictedSupplier", SqlDbType.Bit, RestrictedSupplier),
                    SQL.SQLParameter("LocalAddress", SqlDbType.Bit, LocalAddress),
                    SQL.SQLParameter("RegistrationCode", SqlDbType.UniqueIdentifier, RegistrationCode),
                    SQL.SQLParameter("TaxStatus", SqlDbType.Bit, TaxStatus),
                    SQL.SQLParameter("Restricted", SqlDbType.Bit, Restricted),
                    SQL.SQLParameter("Active", SqlDbType.Bit, Active),
                    SQL.SQLParameter("InBusiness", SqlDbType.Int, InBusiness),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.InsertUpdateSearchResults");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified SearchResults
        /// </summary>
        public void AddSupplierToReport()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddSupplierToReportSearchResults", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID), 
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber), 
                    SQL.SQLParameter("Add", SqlDbType.Bit, Add), 
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.InsertUpdateSearchResults");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void RefreshSearchIndexForSpecifiedSupplier()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("PopulateSupplierSearchIndex", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID) 
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.RefreshSearchIndexForSpecifiedSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SearchResults
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSearchResults", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.SearchResults.DeleteSearchResults");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}