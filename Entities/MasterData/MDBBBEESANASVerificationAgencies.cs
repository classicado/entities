using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDBBBEESANASVerificationAgencies : EntityBase
    {
        #region Properties

        public int SanasVerificationAgencyID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string Status { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string TFSTaskNumber { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEESANASVerificationAgencies
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESANASVerificationAgenciesDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SanasVerificationAgencyID", SqlDbType.Int, SanasVerificationAgencyID)

                });

                if (dt.Rows.Count > 0)
                {
                    SanasVerificationAgencyID = dt.GetDataCellValue(0, "SanasVerificationAgencyID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.SelectMDBBBEESANASVerificationAgenciesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public List<MDSANASBBBEEVerificationAgencies> GetMDBBBEESANASVerificationRegulatorsList()
        {
            List<MDSANASBBBEEVerificationAgencies> list = new List<MDSANASBBBEEVerificationAgencies>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESANASVerificationRegulatorsList", CommandType.StoredProcedure, new List<SqlParameter>() {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSANASBBBEEVerificationAgencies
                            {
                                SanasVerificationAgencyID = d.Field<int>("SANASBBBEEVerificationAgencyID"),
                                VerificationRegulator = d.Field<string>("VerificationRegulator")

                            }).ToList<MDSANASBBBEEVerificationAgencies>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.SelectMDBBBEESANASVerificationAgenciesListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        /// <summary>
        /// Selects a list of all MDBBBEESANASVerificationAgencies for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEESANASVerificationAgencies> GetListSearch(string searchValue)
        {
            List<MDBBBEESANASVerificationAgencies> list = new List<MDBBBEESANASVerificationAgencies>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESANASVerificationAgenciesListSearchByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEESANASVerificationAgencies
                            {
                                SanasVerificationAgencyID = d.Field<int>("SanasVerificationAgencyID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                Status = d.Field<string>("Status"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),

                            }).ToList<MDBBBEESANASVerificationAgencies>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.SelectMDBBBEESANASVerificationAgenciesListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        /// Selects a list of all MDBBBEESANASVerificationAgencies for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEESANASVerificationAgencies> GetOtherVerificationAgenciesListSearch(string searchValue)
        {
            List<MDBBBEESANASVerificationAgencies> list = new List<MDBBBEESANASVerificationAgencies>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESANASVerificationAgenciesListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEESANASVerificationAgencies
                            {
                                SanasVerificationAgencyID = d.Field<int>("SanasVerificationAgencyID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                Status = d.Field<string>("Status"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),

                            }).ToList<MDBBBEESANASVerificationAgencies>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.SelectMDBBBEESANASVerificationAgenciesListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public bool GetSANASVerificationAgenciesByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSANASVerificationAgenciesByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code)
                });

                if (dt.Rows.Count > 0)
                {

                    SanasVerificationAgencyID = dt.GetDataCellValue(0, "SanasVerificationAgencyID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    Name = dt.GetDataCellValue(0, "Name");
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetSANASVerificationAgenciesByCode");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return true;
        }


        public void GetSANASVerificationByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSANASVerificationAgenciesByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code)
                });

                if (dt.Rows.Count > 0)
                {

                    SanasVerificationAgencyID = dt.GetDataCellValue(0, "SanasVerificationAgencyID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    Name = dt.GetDataCellValue(0, "Name");
                    Status = dt.GetDataCellValue(0, "Status");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    TFSTaskNumber = dt.GetDataCellValue(0, "TFSTaskNumber");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetSANASVerificationAgenciesByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDBBBEESANASVerificationAgencies
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEESANASVerificationAgencies", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SanasVerificationAgencyID", SqlDbType.Int, SanasVerificationAgencyID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("Status", SqlDbType.VarChar, Status),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("TFSTaskNumber", SqlDbType.VarChar, TFSTaskNumber),
                    SQL.SQLParameter("SanasVerificationAgencyIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("CodeOut", SqlDbType.VarChar, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SanasVerificationAgencyIDOut"].Value != DBNull.Value)
                    {
                        SanasVerificationAgencyID = (int)sqlManager.CurrentCommand.Parameters["SanasVerificationAgencyIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.InsertUpdateMDBBBEESANASVerificationAgencies");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEESANASVerificationAgencies
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEESANASVerificationAgencies", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SanasVerificationAgencyID", SqlDbType.Int, SanasVerificationAgencyID)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDBBBEESANASVerificationAgencies.DeleteMDBBBEESANASVerificationAgencies");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}