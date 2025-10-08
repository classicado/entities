using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;
using System.Configuration;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierSearchRFQQueryParametersEntity : EntityBase
    {
        #region Properties

        public int SupplierSearchRFQQueryParametersID { get; set; }
        public int RFQID { get; set; }
        public string SupplierName { get; set; }
        public string SupplierCommodity { get; set; }
        public string SupplierLocation { get; set; }
        public int SelectedLocationID { get; set; }
        public string SelectedLocationType { get; set; }
        public int SelectedCommodityID { get; set; }
        public string SelectedCommodityType { get; set; }
        public int SelectedSupplierID { get; set; }
        public bool SelectedSupplierTaxStatus { get; set; }
        public bool SelectedSupplierLocalAddress { get; set; }
        public bool SelectedSupplierLocalPreferredAddress { get; set; }
        public string SelectedSupplierBBBEELevel { get; set; }
        public bool SelectedRestrictedSupplier { get; set; }
        public string CheckedCommodities { get; set; }
        public string CheckedLocations { get; set; }
        public string SelectedSortType { get; set; }
        public string ShowNumberofResults { get; set; }
        public bool ShowFilter { get; set; }
        public bool ShowCommodityFilters { get; set; }
        public bool ShowLocationFilters { get; set; }
        public bool HasValidBankAccount { get; set; }
        public bool HasYouth { get; set; }
        public bool HasDisabled { get; set; }
        public bool HasMilitaryVets { get; set; }
        public bool HasWomen { get; set; }
        public bool HasCooperative { get; set; }
        public bool HasLivingAreaInRTU { get; set; }
        public bool EntTypeEME { get; set; }
        public bool EntTypeQSE { get; set; }
        public bool EntTypeGE { get; set; }
        public string SelectedBeeStatusLevel { get; set; }
        public string SelectedBeeStatusLevelDescription { get; set; }
        public string SelectedPPPFADemographicOperator { get; set; }
        public string SelectedPPPFACriteria { get; set; }
        public bool ShowHasLivingAreaInRTU { get; set; }
        public bool SearchClick { get; set; }
        public bool Ownership51Perc { get; set; }
        public bool Ownership51PercAtleast { get; set; }
        public string SelectedAccBodies { get; set; }
        public bool AccPotentiallyEmerging { get; set; }
        public string SelectedAccOperator { get; set; }
        public bool ExcludeSuppliersInvited { get; set; }
        public bool ExcludeSuppliersAwarded { get; set; }
        public bool ExcludeSuppliersIssuedAPurchaseOrder { get; set; }
        public string ExcludeSuppliersSelectedPeriod { get; set; }
        public int ExcludeSuppliersInvitedByThisOoSID { get; set; }
        public int UserSearchResultsLimit { get; set; }

        #endregion

        public SupplierSearchRFQQueryParametersEntity()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }


        #region Select Methods

        public void GetDetailsByRFQ()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchRFQQueryParametersByRFQ", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)
                });

                if (dt.Rows.Count > 0)
                {
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    SupplierSearchRFQQueryParametersID = dt.GetDataCellValue(0, "SupplierSearchRFQQueryParametersID").ToInt32();
                    SupplierName = dt.GetDataCellValue(0, "SupplierName");
                    SupplierCommodity = dt.GetDataCellValue(0, "SupplierCommodity");
                    SupplierLocation = dt.GetDataCellValue(0, "SupplierLocation");
                    SelectedLocationID = dt.GetDataCellValue(0, "SelectedLocationID").ToInt32();
                    SelectedLocationType = dt.GetDataCellValue(0, "SelectedLocationType");
                    SelectedCommodityID = dt.GetDataCellValue(0, "SelectedCommodityID").ToInt32();
                    SelectedCommodityType = dt.GetDataCellValue(0, "SelectedCommodityType");
                    SelectedSupplierID = dt.GetDataCellValue(0, "SelectedSupplierID").ToInt32();
                    SelectedSupplierTaxStatus = dt.GetDataCellValue(0, "SelectedSupplierTaxStatus").ToBoolean();
                    SelectedSupplierLocalAddress = dt.GetDataCellValue(0, "SelectedSupplierLocalAddress").ToBoolean();
                    SelectedSupplierLocalPreferredAddress = dt.GetDataCellValue(0, "SelectedSupplierLocalPreferredAddress").ToBoolean();
                    SelectedSupplierBBBEELevel = dt.GetDataCellValue(0, "SelectedSupplierBBBEELevel");
                    SelectedRestrictedSupplier = dt.GetDataCellValue(0, "SelectedRestrictedSupplier").ToBoolean();
                    CheckedCommodities = dt.GetDataCellValue(0, "CheckedCommodities");
                    CheckedLocations = dt.GetDataCellValue(0, "CheckedLocations");
                    SelectedSortType = dt.GetDataCellValue(0, "SelectedSortType");
                    ShowNumberofResults = dt.GetDataCellValue(0, "ShowNumberofResults");
                    ShowFilter = dt.GetDataCellValue(0, "ShowFilter").ToBoolean();
                    ShowCommodityFilters = dt.GetDataCellValue(0, "ShowCommodityFilters").ToBoolean();
                    ShowLocationFilters = dt.GetDataCellValue(0, "ShowLocationFilters").ToBoolean();
                    HasValidBankAccount = dt.GetDataCellValue(0, "HasValidBankAccount").ToBoolean();
                    HasYouth = dt.GetDataCellValue(0, "HasYouth").ToBoolean();
                    HasDisabled = dt.GetDataCellValue(0, "HasDisabled").ToBoolean();
                    HasMilitaryVets = dt.GetDataCellValue(0, "HasMilitaryVets").ToBoolean();
                    HasWomen = dt.GetDataCellValue(0, "HasWomen").ToBoolean();
                    HasCooperative = dt.GetDataCellValue(0, "HasCooperative").ToBoolean();
                    HasLivingAreaInRTU = dt.GetDataCellValue(0, "HasLivingAreaInRTU").ToBoolean();
                    EntTypeEME = dt.GetDataCellValue(0, "EntTypeEME").ToBoolean();
                    EntTypeQSE = dt.GetDataCellValue(0, "EntTypeQSE").ToBoolean();
                    EntTypeGE = dt.GetDataCellValue(0, "EntTypeGE").ToBoolean();
                    SelectedBeeStatusLevel = dt.GetDataCellValue(0, "SelectedBeeStatusLevel");
                    SelectedBeeStatusLevelDescription = dt.GetDataCellValue(0, "SelectedBeeStatusLevelDescription");
                    SelectedPPPFADemographicOperator = dt.GetDataCellValue(0, "SelectedPPPFADemographicOperator");
                    SelectedPPPFACriteria = dt.GetDataCellValue(0, "SelectedPPPFACriteria");
                    ShowHasLivingAreaInRTU = dt.GetDataCellValue(0, "ShowHasLivingAreaInRTU").ToBoolean();
                    SearchClick = dt.GetDataCellValue(0, "SearchClick").ToBoolean();
                    Ownership51Perc = dt.GetDataCellValue(0, "Ownership51Perc").ToBoolean();
                    Ownership51PercAtleast = dt.GetDataCellValue(0, "Ownership51PercNotDesignate").ToBoolean();
                    AccPotentiallyEmerging = dt.GetDataCellValue(0, "AccPotentiallyEmerging").ToBoolean();
                    SelectedAccBodies = dt.GetDataCellValue(0, "SelectedAccBodies");
                    SelectedAccOperator = dt.GetDataCellValue(0, "SelectedAccOperator");
                    ExcludeSuppliersInvited = dt.GetDataCellValue(0, "ExcludeSuppliersInvited").ToBoolean();
                    ExcludeSuppliersAwarded = dt.GetDataCellValue(0, "ExcludeSuppliersAwarded").ToBoolean();
                    ExcludeSuppliersIssuedAPurchaseOrder = dt.GetDataCellValue(0, "ExcludeSuppliersIssuedAPurchaseOrder").ToBoolean();
                    ExcludeSuppliersSelectedPeriod = dt.GetDataCellValue(0, "ExcludeSuppliersSelectedPeriod");
                    ExcludeSuppliersInvitedByThisOoSID = dt.GetDataCellValue(0, "ExcludeSuppliersInvitedByThisOoSID").ToInt32();
                    UserSearchResultsLimit = dt.GetDataCellValue(0, "UserSearchResultsLimit").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchRFQQueryParameters.GetDetailsByRFQ");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Add Update Methods

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierSearchRFQQueryParameter", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSearchRFQQueryParametersID", SqlDbType.Int, SupplierSearchRFQQueryParametersID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("SupplierName", SqlDbType.VarChar, SupplierName),
                    SQL.SQLParameter("SupplierCommodity", SqlDbType.VarChar, SupplierCommodity),
                    SQL.SQLParameter("SupplierLocation", SqlDbType.VarChar, SupplierLocation),
                    SQL.SQLParameter("SelectedLocationID", SqlDbType.Int, SelectedLocationID),
                    SQL.SQLParameter("SelectedLocationType", SqlDbType.VarChar, SelectedLocationType),
                    SQL.SQLParameter("SelectedCommodityID", SqlDbType.Int, SelectedCommodityID),
                    SQL.SQLParameter("SelectedCommodityType", SqlDbType.VarChar, SelectedCommodityType),
                    SQL.SQLParameter("SelectedSupplierID", SqlDbType.Int, SelectedSupplierID),
                    SQL.SQLParameter("SelectedSupplierTaxStatus", SqlDbType.Bit, SelectedSupplierTaxStatus),
                    SQL.SQLParameter("SelectedSupplierLocalAddress", SqlDbType.Bit, SelectedSupplierLocalAddress),
                    SQL.SQLParameter("SelectedSupplierLocalPreferredAddress", SqlDbType.Bit, SelectedSupplierLocalPreferredAddress),
                    SQL.SQLParameter("SelectedSupplierBBBEELevel", SqlDbType.VarChar, SelectedSupplierBBBEELevel),
                    SQL.SQLParameter("SelectedRestrictedSupplier", SqlDbType.Bit, SelectedRestrictedSupplier),
                    SQL.SQLParameter("CheckedCommodities", SqlDbType.VarChar, CheckedCommodities),
                    SQL.SQLParameter("CheckedLocations", SqlDbType.VarChar, CheckedLocations),
                    SQL.SQLParameter("SelectedSortType", SqlDbType.VarChar, SelectedSortType),
                    SQL.SQLParameter("ShowNumberofResults", SqlDbType.VarChar, ShowNumberofResults),
                    SQL.SQLParameter("ShowFilter", SqlDbType.Bit, ShowFilter),
                    SQL.SQLParameter("ShowCommodityFilters", SqlDbType.Bit, ShowCommodityFilters),
                    SQL.SQLParameter("ShowLocationFilters", SqlDbType.Bit, ShowLocationFilters),
                    SQL.SQLParameter("HasValidBankAccount", SqlDbType.Bit, HasValidBankAccount),
                    SQL.SQLParameter("HasYouth", SqlDbType.Bit, HasYouth),
                    SQL.SQLParameter("HasDisabled", SqlDbType.Bit, HasDisabled),
                    SQL.SQLParameter("HasMilitaryVets", SqlDbType.Bit, HasMilitaryVets),
                    SQL.SQLParameter("HasWomen", SqlDbType.Bit, HasWomen),
                    SQL.SQLParameter("HasCooperative", SqlDbType.Bit, HasCooperative),
                    SQL.SQLParameter("HasLivingAreaInRTU", SqlDbType.Bit, HasLivingAreaInRTU),
                    SQL.SQLParameter("EntTypeEME", SqlDbType.Bit, EntTypeEME),
                    SQL.SQLParameter("EntTypeQSE", SqlDbType.Bit, EntTypeQSE),
                    SQL.SQLParameter("EntTypeGE", SqlDbType.Bit, EntTypeGE),
                    SQL.SQLParameter("SelectedBeeStatusLevel", SqlDbType.VarChar, SelectedBeeStatusLevel),
                    SQL.SQLParameter("SelectedBeeStatusLevelDescription", SqlDbType.VarChar, SelectedBeeStatusLevelDescription),
                    SQL.SQLParameter("SelectedPPPFADemographicOperator", SqlDbType.VarChar, SelectedPPPFADemographicOperator),
                    SQL.SQLParameter("SelectedPPPFACriteria", SqlDbType.VarChar, SelectedPPPFACriteria),
                    SQL.SQLParameter("ShowHasLivingAreaInRTU", SqlDbType.Bit, ShowHasLivingAreaInRTU),
                    SQL.SQLParameter("SearchClick", SqlDbType.Bit, SearchClick),
                    SQL.SQLParameter("Ownership51Perc", SqlDbType.Bit, Ownership51Perc),
                    SQL.SQLParameter("Ownership51PercAtleast", SqlDbType.Bit, Ownership51PercAtleast),
                    SQL.SQLParameter("AccPotentiallyEmerging", SqlDbType.Bit, AccPotentiallyEmerging),
                    SQL.SQLParameter("SelectedAccBodies", SqlDbType.VarChar, SelectedAccBodies),
                    SQL.SQLParameter("SelectedAccOperator", SqlDbType.VarChar, SelectedAccOperator),
                    SQL.SQLParameter("ExcludeSuppliersInvited", SqlDbType.Bit, ExcludeSuppliersInvited),
                    SQL.SQLParameter("ExcludeSuppliersAwarded", SqlDbType.Bit, ExcludeSuppliersAwarded),
                    SQL.SQLParameter("ExcludeSuppliersIssuedAPurchaseOrder", SqlDbType.Bit, ExcludeSuppliersIssuedAPurchaseOrder),
                    SQL.SQLParameter("ExcludeSuppliersSelectedPeriod", SqlDbType.VarChar, ExcludeSuppliersSelectedPeriod),
                    SQL.SQLParameter("ExcludeSuppliersInvitedByThisOoSID", SqlDbType.Int, ExcludeSuppliersInvitedByThisOoSID),
                    SQL.SQLParameter("UserSearchResultsLimit", SqlDbType.Int, UserSearchResultsLimit),

                    SQL.SQLParameter("SupplierSearchRFQQueryParametersIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SupplierSearchRFQQueryParametersIDOut"].Value != DBNull.Value)
                    {
                        SupplierSearchRFQQueryParametersID = (int)sqlManager.CurrentCommand.Parameters["SupplierSearchRFQQueryParametersIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchRFQQueryParameters.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
