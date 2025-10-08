using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using System.Threading.Tasks;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDTaxClearanceExemptionReason : EntityBase
    {
        #region Properties

        public int TaxClearanceExemptionReasonID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDTaxClearanceExemptionReason
        /// </summary>
        /// <returns></returns>
        public void SelectMDTaxClearanceExemptionReasonDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDTaxClearanceExemptionReasonDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("TaxClearanceExemptionReasonID", SqlDbType.Int, TaxClearanceExemptionReasonID)
                });

                if (dt.Rows.Count > 0)
                {
                    TaxClearanceExemptionReasonID = dt.GetDataCellValue(0, "TaxClearanceExemptionReasonID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxClearanceExemptionReason.SelectMDTaxClearanceExemptionReasonDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDTaxClearanceExemptionReason for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDTaxClearanceExemptionReason> SelectMDTaxClearanceExemptionReasonListSearch(string searchValue)
        {
            List<MDTaxClearanceExemptionReason> list = new List<MDTaxClearanceExemptionReason>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDTaxClearanceExemptionReasonListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDTaxClearanceExemptionReason
                            {
                                TaxClearanceExemptionReasonID = d.Field<int>("TaxClearanceExemptionReasonID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDTaxClearanceExemptionReason>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxClearanceExemptionReason.SelectMDTaxClearanceExemptionReasonListSearch");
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
        /// Inserts or updates the specified MDTaxClearanceExemptionReason
        /// </summary>
        public void InsertUpdateMDTaxClearanceExemptionReason()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDTaxClearanceExemptionReason", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("TaxClearanceExemptionReasonID", SqlDbType.Int, TaxClearanceExemptionReasonID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("TaxClearanceExemptionReasonIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["TaxClearanceExemptionReasonIDOut"].Value != DBNull.Value)
                    {
                        TaxClearanceExemptionReasonID = (int)sqlManager.CurrentCommand.Parameters["TaxClearanceExemptionReasonIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxClearanceExemptionReason.InsertUpdateMDTaxClearanceExemptionReason");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDTaxClearanceExemptionReason
        /// </summary>
        public void DeleteMDTaxClearanceExemptionReason()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}