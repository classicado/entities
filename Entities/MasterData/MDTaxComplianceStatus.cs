using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDTaxComplianceStatus : EntityBase
    {
        #region Properties

        public int TaxComplianceStatusID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDTaxComplianceStatus
        /// </summary>
        /// <returns></returns>
        public void SelectMDTaxComplianceStatusDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDTaxComplianceStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("TaxComplianceStatusID", SqlDbType.Int, TaxComplianceStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    TaxComplianceStatusID = dt.GetDataCellValue(0, "TaxComplianceStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxComplianceStatus.SelectMDTaxComplianceStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDTaxComplianceStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDTaxComplianceStatus> SelectMDTaxComplianceStatusListSearch(string searchValue)
        {
            List<MDTaxComplianceStatus> list = new List<MDTaxComplianceStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDTaxComplianceStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDTaxComplianceStatus
                            {
                                TaxComplianceStatusID = d.Field<int>("TaxComplianceStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDTaxComplianceStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxComplianceStatus.SelectMDTaxComplianceStatusListSearch");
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
        /// Inserts or updates the specified MDTaxComplianceStatus
        /// </summary>
        public void InsertUpdateMDTaxComplianceStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDTaxComplianceStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("TaxComplianceStatusID", SqlDbType.Int, TaxComplianceStatusID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("TaxComplianceStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["TaxComplianceStatusIDOut"].Value != DBNull.Value)
                    {
                        TaxComplianceStatusID = (int)sqlManager.CurrentCommand.Parameters["TaxComplianceStatusIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDTaxComplianceStatus.InsertUpdateMDTaxComplianceStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDTaxComplianceStatus
        /// </summary>
        public void DeleteMDTaxComplianceStatus()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
