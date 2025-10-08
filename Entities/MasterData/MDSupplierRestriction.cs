using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupplierRestriction : EntityBase
    {

        #region Properties
        //public string SearchValue { get; set; }
        public string Name { get; set; }

        public string Code { get; set; }
      
        public string IdentificationNumber { get; set; }
        public string Reason { get; set; }
        public DateTime RestrictionPeriodFrom { get; set; }
        public DateTime RestrictionPeriodTo { get; set; }
        public string AuthorisedBy { get; set; }
        public bool IsActive { get; set; }

        public DateTime EffectiveDate { get; set; }


        #endregion

        #region Select Methods



        /// <summary>
        /// Selects the details for the specified search term
        /// </summary>
        /// <returns></returns>
        public List<MDRestrictedSuppliers> GetDetails(string searchValue)
        {
            List<MDRestrictedSuppliers> list = new List<MDRestrictedSuppliers>();

            try
            {


                DataTable dt = sqlManager.ExcecuteDataTable("GetRestrictedSuppliersSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRestrictedSuppliers
                            {
                                Name = d.Field<string>("Name"),
                                IdentificationNumber = d.Field<string>("IdentificationNumber"),
                                Reason = d.Field<string>("Reason"),
                                PeriodFrom = d.Field<DateTime>("PeriodFrom"),
                                PeriodTo = d.Field<DateTime>("PeriodTo"),
                                AuthorisedBy = d.Field<string>("AuthorisedBy"),
                                //EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                RestrictionType = d.Field<string>("Restriction_Type")
                            }).ToList<MDRestrictedSuppliers>();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSuburb.GetMDSuburbByCity");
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
