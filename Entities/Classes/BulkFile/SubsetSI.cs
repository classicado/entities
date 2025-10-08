using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Response.BulkFile;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetSI : EntityBase
    {
        #region Properties
        public string UniqueRegistrationReferenceNumber { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierInactiveReason { get; set; }
        public string SupplierInactiveDate { get; set; }
        public bool IsAssociated { get; set; }
        public bool IsActive { get; set; }
        public string SupplierTypeCode { get; set; }
        public string SupplierTypeName { get; set; }
        public string SupplierSubClassificationID { get; set; }
        public string SupplierSubTypeCode { get; set; }
        public string SupplierSubTypeName { get; set; }
        public string GovernmentTypeID { get; set; }
        public string GovernmentTypeCode { get; set; }
        public string GovernmentTypeName { get; set; }
        public int? IDTypeID { get; set; }
        public string IDTypeCode { get; set; }
        public string IDTypeName { get; set; }
        public string CountryOfOriginCode { get; set; }
        public string CountryOfOriginName { get; set; }
        public string BusinessStatusCode { get; set; }
        public string BusinessStatusName { get; set; }
        public string BusinessStatusLastVerificationDate { get; set; }
        public string InternationalSecuritiesIdentificationNumber { get; set; }
        public string IndustryClassificationCode { get; set; }
        public string IndustryClassificationName { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public string SACompanyNumber { get; set; }
        public string ForeignCompanyRegistrationNumber { get; set; }
        public string SATrustRegistrationNumber { get; set; }
        public string ForeignTrustRegistrationNumber { get; set; }
        public string RegistrationDate { get; set; }
        public List<SubsetSupplierFlagResponse> SupplierFlags { get; set; }
        public bool HaveBankAccount { get; set; }
        public string CreatedDate { get; set; }
        public string EditDate { get; set; }
        public string SupplierClassificationID { get; set; }
        public string InternationalSecurityIDNumber { get; set; }
        public string NonProfitOrganisation { get; set; }
        public string OoSIDNumber { get; set; }
        public string SupplierStateCode { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public string DateOperationsStarted { get; set; }
        public bool IsListedOnStockExchange { get; set; }
        public bool IsOwnedByNaturalSAPerson { get; set; }
        public string TotalAnnualTurnoverCode { get; set; }
        public string FinancialYearStartDate { get; set; }
        public string Field1 { get; set; }
        public string Field2 { get; set; }
        public string Field3 { get; set; }
        #endregion


        public SubsetSIResponse GetBulkFileSubsetSI(String MasterSupplierNumber)
        {
            SubsetSIResponse responseSI = new SubsetSIResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetSI", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber)
                });


               /* foreach (DataRow dataRow in dt.Rows)
                {
                    foreach (var item in dataRow.ItemArray)
                    {
                        System.Diagnostics.Debug.WriteLine(dataRow.  item);
                    }
                }*/

                if (dt.Rows.Count > 0)
                {
                    responseSI.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    responseSI.UniqueRegistrationReferenceNumber = dt.GetDataCellValue(0, "UniqueRegistrationReferenceNumber").ToUpper();

                    responseSI.SupplierInactiveReason = dt.GetDataCellValue(0, "SupplierInactiveReason");
                    responseSI.SupplierStateCode = dt.GetDataCellValue(0, "SupplierStateCode");
                    responseSI.SupplierTypeCode = dt.GetDataCellValue(0, "SupplierTypeCode");
                    responseSI.SupplierTypeName = dt.GetDataCellValue(0, "SupplierTypeName");
                    responseSI.SupplierSubTypeCode = dt.GetDataCellValue(0, "SupplierSubTypeCode");
                    responseSI.SupplierSubTypeName = dt.GetDataCellValue(0, "SupplierSubTypeName");
                    responseSI.GovernmentTypeCode = dt.GetDataCellValue(0, "GovernmentTypeCode");
                    responseSI.GovernmentTypeName = dt.GetDataCellValue(0, "GovernmentTypeName");
                    responseSI.CountryOfOriginCode = dt.GetDataCellValue(0, "CountryOfOriginCode");
                    responseSI.LegalName = dt.GetDataCellValue(0, "LegalName");
                    responseSI.TradingName = dt.GetDataCellValue(0, "TradingName");
                    responseSI.IDTypeCode = dt.GetDataCellValue(0, "IDTypeCode");
                    responseSI.SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    responseSI.ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    responseSI.ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    responseSI.WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    responseSI.SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    responseSI.ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    responseSI.SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    responseSI.ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    responseSI.NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    responseSI.OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    responseSI.BusinessStatusCode = dt.GetDataCellValue(0, "BusinessStatusCode");
                    responseSI.TotalAnnualTurnoverCode = dt.GetDataCellValue(0, "TotalAnnualTurnoverCode");
                    responseSI.Field1 = dt.GetDataCellValue(0, "Field1");
                    responseSI.Field2 = dt.GetDataCellValue(0, "Field2");
                    responseSI.Field3 = dt.GetDataCellValue(0, "Field3");
                    responseSI.IndustryClassificationCode = dt.GetDataCellValue(0, "IndustryClassificationCode");
                    responseSI.IndustryClassificationName = dt.GetDataCellValue(0, "IndustryClassificationName");
                    responseSI.IDTypeName = dt.GetDataCellValue(0, "IDTypeName");
                    responseSI.CountryOfOriginName = dt.GetDataCellValue(0, "CountryOfOriginName");
                    responseSI.BusinessStatusName = dt.GetDataCellValue(0, "BusinessStatusName");
                    responseSI.GovernmentTypeName = dt.GetDataCellValue(0, "GovernmentTypeName");

                    responseSI.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    responseSI.IsAssociated = dt.GetDataCellValue(0, "IsAssociated").ToBoolean();
                    responseSI.HaveBankAccount = dt.GetDataCellValue(0, "HaveBankAccount").ToBoolean();
                    responseSI.IsListedOnStockExchange = dt.GetDataCellValue(0, "IsListedOnStockExchange").ToBoolean();
                    responseSI.IsOwnedByNaturalSAPerson = dt.GetDataCellValue(0, "IsOwnedByNaturalSAPerson").ToBoolean();

                    responseSI.SupplierInactiveDate = dt.GetDataCellValue(0, "SupplierInactiveDate");
                    responseSI.RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate");
                    responseSI.DateOperationsStarted = dt.GetDataCellValue(0, "DateOperationStarted");
                    responseSI.BusinessStatusLastVerificationDate = dt.GetDataCellValue(0, "BusinessStatusLastVerificationDate");
                    responseSI.FinancialYearStartDate = dt.GetDataCellValue(0, "FinancialYearStartDate");
                    responseSI.CreatedDate = dt.GetDataCellValue(0, "CreatedDate");
                    responseSI.EditDate = dt.GetDataCellValue(0, "EditDate");
                    responseSI.RegistrationDate = dt.GetDataCellValue(0, "RegistrationDate");

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierDetail.GetDetailsSIbySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return responseSI;
        }
 
    }
}
