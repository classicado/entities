using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Classes.Mobile
{
    public class SupplierMiniProfile: EntityBase
    {
        #region Properties
        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string SupplierState { get; set; }
        public string SuppplierActive { get; set; }
        public DateTime SupplierInactiveDate { get; set; }
        public string SupplierInactiveReason { get; set; }
        public string BusinessStatus { get; set; }
        public string SIFlagStatus { get; set; }
        public string IncomeTaxStatus { get; set; }
        public string VATTaxStatus { get; set; }
        public string PAYETaxStatus { get; set; }
        public string DirectorFlagStatus { get; set; }
        public string PreferredBankStatus { get; set; }
        public string OtherBankStatus { get; set; }
        public string BEEStatus { get; set; }
        #endregion

        #region Select Method
        public void GetProfileDetails()
        {           

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetMiniProfile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.VarChar, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    TradingName = dt.GetDataCellValue(0, "TradingName");
                    SupplierState = dt.GetDataCellValue(0, "SupplierState");
                    SuppplierActive = dt.GetDataCellValue(0, "SupplierActive");
                    SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate").ToDateTime();
                    SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    BusinessStatus = dt.GetDataCellValue(0, "BusinessStatus");
                    SIFlagStatus = dt.GetDataCellValue(0, "SIFlagStatus");
                    IncomeTaxStatus = dt.GetDataCellValue(0, "IncomeTaxStatus");
                    VATTaxStatus = dt.GetDataCellValue(0, "VATTaxStatus");
                    PAYETaxStatus = dt.GetDataCellValue(0, "PAYETaxStatus");
                    DirectorFlagStatus = dt.GetDataCellValue(0, "DirectorFlagStatus");
                    PreferredBankStatus = dt.GetDataCellValue(0, "PreferredBankStatus");
                    OtherBankStatus = dt.GetDataCellValue(0, "OtherBankStatus");
                    BEEStatus = dt.GetDataCellValue(0, "BEEStatus");                   
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierMiniProfile.GetProfileDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }           
        }
        #endregion
    }
}
