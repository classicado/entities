using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class RequiredFieldsList : EntityBase
    {
        #region Properties

        public bool WorkPermitNumber { get; set; }
        public bool InternationalSecuritiesIdentificationNumber { get; set; }
        public bool InternalIdentificationNumber { get; set; }
        public bool ForeignTrustIdentificationNumber { get; set; }
        public bool SATrustIdentificationNumber { get; set; }
        public bool ForeignCompanyRegistrationNumber { get; set; }
        public bool SaCompanyRegistrationNumber { get; set; }
        public bool ForeignPassportNumber { get; set; }
        public bool ForeignIDNumber { get; set; }
        public bool SAIDNumber { get; set; }
        public bool NonProfitOrganisationNumber { get; set; }
        public bool IsListedOnStockExchange { get; set; }
        public bool IsOwnedByNaturalSAPerson { get; set; }
        public bool OoSIDNumber { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        public List<RequiredFieldsList> GetRequiredFieldsList(int typeID, int subTypeID, int govTypeID, int idTypeID)
        {
            List<RequiredFieldsList> list = new List<RequiredFieldsList>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckRequiredIDFields", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierType", SqlDbType.Int, typeID),
                    SQL.SQLParameter("SupplierSubType", SqlDbType.Int, subTypeID),
                    SQL.SQLParameter("SupplierGovType", SqlDbType.Int, govTypeID),
                    SQL.SQLParameter("SupplierIDType", SqlDbType.Int, idTypeID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequiredFieldsList
                            {
                                SAIDNumber = d.Field<bool>("SAIDNumber"),
                                ForeignIDNumber = d.Field<bool>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<bool>("ForeignPassportNumber"),
                                SaCompanyRegistrationNumber = d.Field<bool>("SACompanyOrCCRegNumber"),
                                ForeignCompanyRegistrationNumber = d.Field<bool>("ForeignCompanyRegNumber"),
                                SATrustIdentificationNumber = d.Field<bool>("SATrustRegNumber"),
                                ForeignTrustIdentificationNumber = d.Field<bool>("ForeignTrustRegNumber"),
                                InternalIdentificationNumber = d.Field<bool>("InternalIdentificationNumber"),
                                InternationalSecuritiesIdentificationNumber = d.Field<bool>("InternationalSecuritiesIdentificationNumber"),
                                WorkPermitNumber = d.Field<bool>("WorkPermitNumber"),
                                NonProfitOrganisationNumber = d.Field<bool>("NonProfitOrganisationNumber"),
                                IsListedOnStockExchange = d.Field<bool>("IsListedOnStockExchange"),
                                IsOwnedByNaturalSAPerson = d.Field<bool>("IsOwnedByNaturalSAPerson"),
                                OoSIDNumber = d.Field<bool>("OoSIDNumber"),
                            }).ToList<RequiredFieldsList>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetRequiredFieldsList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}
