using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDBBBEEIRBARegisteredAuditors : EntityBase
    {
        #region Properties

        public int IRBARegisteredAuditorID { get; set; }
        public string AuditFirm { get; set; }
        public string AuditorName { get; set; }
        public string IRBANumber { get; set; }
        public string PracticeNumber { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEEIRBARegisteredAuditors
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEIRBARegisteredAuditorsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IRBARegisteredAuditorID", SqlDbType.Int, IRBARegisteredAuditorID)

                });

                if (dt.Rows.Count > 0)
                {
                    IRBARegisteredAuditorID = dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    AuditFirm = dt.GetDataCellValue(0, "AuditFirm");
                    AuditorName = dt.GetDataCellValue(0, "AuditorName");
                    IRBANumber = dt.GetDataCellValue(0, "IRBANumber");
                    PracticeNumber = dt.GetDataCellValue(0, "PracticeNumber");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEEIRBARegisteredAuditors.SelectMDBBBEEIRBARegisteredAuditorsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBBBEEIRBARegisteredAuditors for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEEIRBARegisteredAuditors> GetListSearch(string searchValue)
        {
            List<MDBBBEEIRBARegisteredAuditors> list = new List<MDBBBEEIRBARegisteredAuditors>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEIRBARegisteredAuditorsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEEIRBARegisteredAuditors
                            {
                                IRBARegisteredAuditorID = d.Field<int>("IRBARegisteredAuditorID"),
                                AuditFirm = d.Field<string>("AuditFirm"),
                                AuditorName = d.Field<string>("AuditorName"),
                                IRBANumber = d.Field<string>("IRBANumber"),
                                PracticeNumber = d.Field<string>("PracticeNumber"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),

                            }).ToList<MDBBBEEIRBARegisteredAuditors>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEEIRBARegisteredAuditors.SelectMDBBBEEIRBARegisteredAuditorsListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public bool GetIRBAVerificationAgenciesByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIRBAVerificationAgenciesByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IRBANumber", SqlDbType.VarChar, IRBANumber)
                });

                if (dt.Rows.Count > 0)
                {

                    IRBARegisteredAuditorID = dt.GetDataCellValue(0, "IRBARegisteredAuditorID").ToInt32();
                    AuditFirm = dt.GetDataCellValue(0, "AuditFirm");
                    AuditorName = dt.GetDataCellValue(0, "AuditorName");
                    Code = dt.GetDataCellValue(0, "Code");
                    IRBANumber = dt.GetDataCellValue(0, "IRBANumber");
                    PracticeNumber = dt.GetDataCellValue(0, "PracticeNumber");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetIRBAVerificationAgenciesByCode");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return true;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDBBBEEIRBARegisteredAuditors
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEEIRBARegisteredAuditors", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("IRBARegisteredAuditorID", SqlDbType.Int, IRBARegisteredAuditorID),
                    SQL.SQLParameter("AuditFirm", SqlDbType.VarChar, AuditFirm),
                    SQL.SQLParameter("AuditorName", SqlDbType.VarChar, AuditorName),
                    SQL.SQLParameter("IRBANumber", SqlDbType.VarChar, IRBANumber),
                    SQL.SQLParameter("PracticeNumber", SqlDbType.VarChar, PracticeNumber),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IRBARegisteredAuditorIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["IRBARegisteredAuditorIDOut"].Value != DBNull.Value)
                    {
                        IRBARegisteredAuditorID = (int)sqlManager.CurrentCommand.Parameters["IRBARegisteredAuditorIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEEIRBARegisteredAuditors.InsertUpdateMDBBBEEIRBARegisteredAuditors");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEEIRBARegisteredAuditors
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEEIRBARegisteredAuditors", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IRBARegisteredAuditorID", SqlDbType.Int, IRBARegisteredAuditorID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEEIRBARegisteredAuditors.DeleteMDBBBEEIRBARegisteredAuditors");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}