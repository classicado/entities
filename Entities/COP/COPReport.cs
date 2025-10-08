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
    public class COPReport : EntityBase
    {
        #region Properties

        public int COPReportID { get; set; }
        public int COPOutputFileID { get; set; }
        public int COPOutputFileRowID { get; set; }
        public string RowValue { get; set; }
        public string ProvinceName { get; set; }
        public string DistrictName { get; set; }
        public string MunicipalityName { get; set; }
        public string CityName { get; set; }
        public string SuburbName { get; set; }
        public string AnnualTurnover { get; set; }
        public string COPBasedOnBBBEE { get; set; }
        public Decimal? BBBEE_BlackOwnership { get; set; }
        public Decimal? BBBEE_BlackWomanOwnership { get; set; }
        public Decimal? BBBEE_BlackYouth { get; set; }
        public Decimal? BBBEE_BlackUnemployed { get; set; }
        public Decimal? BBBEE_BlackDisabled { get; set; }
        public Decimal? BBBEE_BlackMilitaryVeterans { get; set; }
        public Decimal? BBBEE_BlackRuralOrTownship { get; set; }
        public Decimal? BlackOwnership { get; set; }
        public Decimal? BlackWomenOwnership { get; set; }
        public Decimal? BlackYouthOwnership { get; set; }
        public Decimal? BlackDisabledOwnership { get; set; }
        public Decimal? BlackMilitaryVeteransOwnership { get; set; }
        public Decimal? BlackRuralOrTownshipOwnership { get; set; }
        public Decimal? OwnedByPeople { get; set; }
        public Decimal? OwnedByWomen { get; set; }
        public Decimal? OwnedByYouth { get; set; }
        public Decimal? OwnedByDisabled { get; set; }
        public Decimal? OwnedByMilitaryVeterans { get; set; }
        public Decimal? OwnedByRuralTownship { get; set; }
        public Decimal? OwnedByForeign { get; set; }
        public int? OwnershaveProvidedOwnershipInfo { get; set; }

        #endregion
        public COPReport()
        {
            sqlManager = new SqlDataManager("DB_CSD_COP", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedCOPReport
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPReportDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPReportID", SqlDbType.Int, COPReportID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    COPReportID = dt.Rows[0]["COPReportID"] != DBNull.Value ? Convert.ToInt32(dt.Rows[0]["COPReportID"]) : 0;
                    COPOutputFileID = dt.Rows[0]["COPOutputFileID"] != DBNull.Value ? Convert.ToInt32(dt.Rows[0]["COPOutputFileID"]) : 0;
                    COPOutputFileRowID = dt.Rows[0]["COPOutputFileRowID"] != DBNull.Value ? Convert.ToInt32(dt.Rows[0]["COPOutputFileRowID"]) : 0;
                    RowValue = dt.Rows[0]["RowValue"]?.ToString();
                    ProvinceName = dt.Rows[0]["ProvinceName"]?.ToString();
                    DistrictName = dt.Rows[0]["DistrictName"]?.ToString();
                    MunicipalityName = dt.Rows[0]["MunicipalityName"]?.ToString();
                    CityName = dt.Rows[0]["CityName"]?.ToString();
                    SuburbName = dt.Rows[0]["SuburbName"]?.ToString();
                    AnnualTurnover = dt.Rows[0]["AnnualTurnover"]?.ToString();
                    COPBasedOnBBBEE = dt.Rows[0]["COPBasedOnBBBEE"]?.ToString();
                    BBBEE_BlackOwnership = dt.Rows[0]["BBBEE_BlackOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackOwnership"]) : 0;
                    BBBEE_BlackWomanOwnership = dt.Rows[0]["BBBEE_BlackWomanOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackWomanOwnership"]) : 0;
                    BBBEE_BlackYouth = dt.Rows[0]["BBBEE_BlackYouth"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackYouth"]) : 0;
                    BBBEE_BlackUnemployed = dt.Rows[0]["BBBEE_BlackUnemployed"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackUnemployed"]) : 0;
                    BBBEE_BlackDisabled = dt.Rows[0]["BBBEE_BlackDisabled"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackDisabled"]) : 0;
                    BBBEE_BlackMilitaryVeterans = dt.Rows[0]["BBBEE_BlackMilitaryVeterans"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackMilitaryVeterans"]) : 0;
                    BBBEE_BlackRuralOrTownship = dt.Rows[0]["BBBEE_BlackRuralOrTownship"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BBBEE_BlackRuralOrTownship"]) : 0;
                    BlackOwnership = dt.Rows[0]["BlackOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackOwnership"]) : 0;
                    BlackWomenOwnership = dt.Rows[0]["BlackWomenOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackWomenOwnership"]) : 0;
                    BlackYouthOwnership = dt.Rows[0]["BlackYouthOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackYouthOwnership"]) : 0;
                    BlackDisabledOwnership = dt.Rows[0]["BlackDisabledOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackDisabledOwnership"]) : 0;
                    BlackMilitaryVeteransOwnership = dt.Rows[0]["BlackMilitaryVeteransOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackMilitaryVeteransOwnership"]) : 0;
                    BlackRuralOrTownshipOwnership = dt.Rows[0]["BlackRuralOrTownshipOwnership"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["BlackRuralOrTownshipOwnership"]) : 0;
                    OwnedByPeople = dt.Rows[0]["OwnedByPeople"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByPeople"]) : 0;
                    OwnedByWomen = dt.Rows[0]["OwnedByWomen"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByWomen"]) : 0;
                    OwnedByYouth = dt.Rows[0]["OwnedByYouth"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByYouth"]) : 0;
                    OwnedByDisabled = dt.Rows[0]["OwnedByDisabled"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByDisabled"]) : 0;
                    OwnedByMilitaryVeterans = dt.Rows[0]["OwnedByMilitaryVeterans"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByMilitaryVeterans"]) : 0;
                    OwnedByRuralTownship = dt.Rows[0]["OwnedByRuralTownship"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByRuralTownship"]) : 0;
                    OwnedByForeign = dt.Rows[0]["OwnedByForeign"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["OwnedByForeign"]) : 0;
                    OwnershaveProvidedOwnershipInfo = dt.Rows[0]["OwnershaveProvidedOwnershipInfo"] != DBNull.Value ? Convert.ToInt32(dt.Rows[0]["OwnershaveProvidedOwnershipInfo"]) : 0;

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPReport.SelectCOPReportDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all COPReport for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<COPReport> GetListSearch(string searchValue)
        {
            List<COPReport> list = new List<COPReport>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPReportListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new COPReport
                            {
                                COPReportID = d.Field<int>("COPReportID"),
                                COPOutputFileID = d.Field<int>("COPOutputFileID"),
                                COPOutputFileRowID = d.Field<int>("COPOutputFileRowID"),
                                RowValue = d.Field<string>("RowValue"),
                                ProvinceName = d.Field<string>("ProvinceName"),
                                DistrictName = d.Field<string>("DistrictName"),
                                MunicipalityName = d.Field<string>("MunicipalityName"),
                                CityName = d.Field<string>("CityName"),
                                SuburbName = d.Field<string>("SuburbName"),
                                AnnualTurnover = d.Field<string>("AnnualTurnover"),
                                COPBasedOnBBBEE = d.Field<string>("COPBasedOnBBBEE"),
                                BBBEE_BlackOwnership = d.Field<Decimal?>("BBBEE_BlackOwnership"),  // Allow nullable Decimal
                                BBBEE_BlackWomanOwnership = d.Field<Decimal?>("BBBEE_BlackWomanOwnership"),
                                BBBEE_BlackYouth = d.Field<Decimal?>("BBBEE_BlackYouth"),
                                BBBEE_BlackUnemployed = d.Field<Decimal?>("BBBEE_BlackUnemployed"),
                                BBBEE_BlackDisabled = d.Field<Decimal?>("BBBEE_BlackDisabled"),
                                BBBEE_BlackMilitaryVeterans = d.Field<Decimal?>("BBBEE_BlackMilitaryVeterans"),
                                BBBEE_BlackRuralOrTownship = d.Field<Decimal?>("BBBEE_BlackRuralOrTownship"),
                                BlackOwnership = d.Field<Decimal?>("BlackOwnership"),
                                BlackWomenOwnership = d.Field<Decimal?>("BlackWomenOwnership"),
                                BlackYouthOwnership = d.Field<Decimal?>("BlackYouthOwnership"),
                                BlackDisabledOwnership = d.Field<Decimal?>("BlackDisabledOwnership"),
                                BlackMilitaryVeteransOwnership = d.Field<Decimal?>("BlackMilitaryVeteransOwnership"),
                                BlackRuralOrTownshipOwnership = d.Field<Decimal?>("BlackRuralOrTownshipOwnership"),
                                OwnedByPeople = d.Field<Decimal?>("OwnedByPeople"),
                                OwnedByWomen = d.Field<Decimal?>("OwnedByWomen"),
                                OwnedByYouth = d.Field<Decimal?>("OwnedByYouth"),
                                OwnedByDisabled = d.Field<Decimal?>("OwnedByDisabled"),
                                OwnedByMilitaryVeterans = d.Field<Decimal?>("OwnedByMilitaryVeterans"),
                                OwnedByRuralTownship = d.Field<Decimal?>("OwnedByRuralTownship"),
                                OwnedByForeign = d.Field<Decimal?>("OwnedByForeign"),
                                OwnershaveProvidedOwnershipInfo = d.Field<int?>("OwnershaveProvidedOwnershipInfo")  // Allow nullable int
                            }).ToList<COPReport>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPReport.SelectCOPReportListSearch");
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
        /// Inserts or updates the specified COPReport
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateCOPReport", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("COPReportID",SqlDbType.Int , COPReportID),
                    SQL.SQLParameter("COPOutputFileID", SqlDbType.Int, COPOutputFileID),
                    SQL.SQLParameter("COPOutputFileRowID", SqlDbType.Int, COPOutputFileRowID),
                    SQL.SQLParameter("RowValue", SqlDbType.VarChar, RowValue),
                    SQL.SQLParameter("ProvinceName", SqlDbType.NVarChar, ProvinceName),
                    SQL.SQLParameter("DistrictName", SqlDbType.NVarChar, DistrictName),
                    SQL.SQLParameter("MunicipalityName", SqlDbType.NVarChar, MunicipalityName),
                    SQL.SQLParameter("CityName", SqlDbType.NVarChar, CityName),
                    SQL.SQLParameter("SuburbName", SqlDbType.NVarChar, SuburbName),
                    SQL.SQLParameter("AnnualTurnover", SqlDbType.NVarChar, AnnualTurnover),
                    SQL.SQLParameter("COPBasedOnBBBEE", SqlDbType.NVarChar, COPBasedOnBBBEE),
                    SQL.SQLParameter("BBBEE_BlackOwnership", SqlDbType.Decimal, BBBEE_BlackOwnership),
                    SQL.SQLParameter("BBBEE_BlackWomanOwnership", SqlDbType.Decimal, BBBEE_BlackWomanOwnership),
                    SQL.SQLParameter("BBBEE_BlackYouth", SqlDbType.Decimal, BBBEE_BlackYouth),
                    SQL.SQLParameter("BBBEE_BlackUnemployed", SqlDbType.Decimal, BBBEE_BlackUnemployed),
                    SQL.SQLParameter("BBBEE_BlackDisabled", SqlDbType.Decimal, BBBEE_BlackDisabled),
                    SQL.SQLParameter("BBBEE_BlackMilitaryVeterans", SqlDbType.Decimal, BBBEE_BlackMilitaryVeterans),
                    SQL.SQLParameter("BBBEE_BlackRuralOrTownship", SqlDbType.Decimal, BBBEE_BlackRuralOrTownship),
                    SQL.SQLParameter("BlackOwnership", SqlDbType.Decimal, BlackOwnership),
                    SQL.SQLParameter("BlackWomenOwnership", SqlDbType.Decimal, BlackWomenOwnership),
                    SQL.SQLParameter("BlackYouthOwnership", SqlDbType.Decimal, BlackYouthOwnership),
                    SQL.SQLParameter("BlackDisabledOwnership", SqlDbType.Decimal, BlackDisabledOwnership),
                    SQL.SQLParameter("BlackMilitaryVeteransOwnership", SqlDbType.Decimal, BlackMilitaryVeteransOwnership),
                    SQL.SQLParameter("BlackRuralOrTownshipOwnership", SqlDbType.Decimal, BlackRuralOrTownshipOwnership),
                    SQL.SQLParameter("OwnedByPeople", SqlDbType.Decimal, OwnedByPeople),
                    SQL.SQLParameter("OwnedByWomen", SqlDbType.Decimal, OwnedByWomen),
                    SQL.SQLParameter("OwnedByYouth", SqlDbType.Decimal, OwnedByYouth),
                    SQL.SQLParameter("OwnedByDisabled", SqlDbType.Decimal, OwnedByDisabled),
                    SQL.SQLParameter("OwnedByMilitaryVeterans", SqlDbType.Decimal, OwnedByMilitaryVeterans),
                    SQL.SQLParameter("OwnedByRuralTownship", SqlDbType.Decimal, OwnedByRuralTownship),
                    SQL.SQLParameter("OwnedByForeign", SqlDbType.Decimal, OwnedByForeign),
                    SQL.SQLParameter("OwnershaveProvidedOwnershipInfo", SqlDbType.Int, OwnershaveProvidedOwnershipInfo),
                    SQL.SQLParameter("COPReportIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["COPReportIDOut"].Value != DBNull.Value)
                        {
                            COPReportID = (int)sqlManager.CurrentCommand.Parameters["COPReportIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPReport.InsertUpdateCOPReport");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified COPReport
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteCOPReport", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPReportID",SqlDbType.Int , COPReportID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPReport.DeleteCOPReport");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}