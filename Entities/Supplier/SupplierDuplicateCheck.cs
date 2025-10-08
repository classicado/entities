using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using CentralSupplierDatabase.Models.Request;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierDuplicateCheck : EntityBase
    {
        #region Properties

        public int MatchType { get; set; }
        public string ResponseMessage { get; set; }

        #endregion

        #region Select Methods

        public void DuplicateCheck(SupplierDuplicateCheckRequest request)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SupplierDuplicateCheck", CommandType.StoredProcedure, new List<SqlParameter>()
                     {
                         SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, request.supplierContext.RequestSupplierIdentificationID),
                         SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, request.supplierContext.MasterSupplierIdentificationID),
                         SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, request.SupplierSubClassificationID),
                         SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, request.SAIDNumber),
                         SQL.SQLParameter("ForeignIDNumber", SqlDbType.VarChar, request.ForeignIDNumber),
                         SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, request.ForeignPassportNumber),
                         SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, request.WorkPermitNumber), 
                         SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, request.SACompanyNumber),
                         SQL.SQLParameter("ForeignCompanyRegistrationNumber", SqlDbType.VarChar, request.ForeignCompanyRegistrationNumber),
                         SQL.SQLParameter("InternationalSecuritiesIdentificationNumber", SqlDbType.VarChar, request.InternationalSecuritiesIdentificationNumber),
                         SQL.SQLParameter("SATrustRegistrationNumber", SqlDbType.VarChar, request.SATrustRegistrationNumber),
                         SQL.SQLParameter("ForeignTrustRegistrationNumber", SqlDbType.VarChar, request.ForeignTrustRegistrationNumber),
                         SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, request.NonProfitOrganisationNumber),
                         SQL.SQLParameter("LegalName", SqlDbType.VarChar, request.LegalName),
                         SQL.SQLParameter("Paye", SqlDbType.VarChar, request.Paye),
                         SQL.SQLParameter("VatNumber", SqlDbType.VarChar, request.VatNumber),
                         SQL.SQLParameter("IncomeTaxNumber", SqlDbType.VarChar, request.IncomeTaxNumber),
                         SQL.SQLParameter("BankAccNumber", SqlDbType.VarChar, request.BankAccNumber),
                         SQL.SQLParameter("TradingName", SqlDbType.VarChar, request.TradingName),
                         SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, request.OoSIDNumber)
                     });

                //Set output values
                if (dt.Rows.Count > 0)
                {
                    MatchType = dt.GetDataCellValue(0, "MatchType").ToInt32();
                    ResponseMessage = dt.GetDataCellValue(0, "ResponseMessage").ToString();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities::SupplierDuplicateCheck:CheckDuplicate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
