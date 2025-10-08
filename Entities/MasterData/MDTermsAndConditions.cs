using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class MDTermsAndConditions : EntityBase
    {
        #region Properties
        public int TermsConditionsId { get; set; }
        public string Description { get; set; }
        public DateTime CreatedDate { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the Terms and Conditions
        /// </summary>
        /// <returns>Terms and Conditions</returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetTermsAndConditions", CommandType.StoredProcedure, new List<SqlParameter>() {});

                if (dt.Rows.Count > 0)
                {
                    TermsConditionsId = dt.GetDataCellValue(0, "TermsConditionsId").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TermsAndConditions.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}
