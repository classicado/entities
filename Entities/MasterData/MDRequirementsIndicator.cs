using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDRequirementsIndicator : EntityBase
    {
        #region Properties
        public int SupplierClassificationID { get; set; }
        public int SupplierSubClassificationID { get; set; }
        public int GovernmentTypeID { get; set; }
        public int SystemRequirementsIndicatorID { get; set; }
        public bool SAIDNumber { get; set; }
        public bool ForeignIDNumber { get; set; }
        public bool ForeignPassportNumber { get; set; }
        public bool WorkPermitNumber { get; set; }
        public bool SACompanyOrCCRegNumber { get; set; }
        public bool ForeignCompanyRegNumber { get; set; }
        public bool SATrustRegNumber { get; set; }
        public bool ForeignTrustRegNumber { get; set; }
        public bool InternalIdentificationNumber { get; set; }
        public bool PAYE { get; set; }
        public bool VATNumber { get; set; }
        public bool OoSIDNumber { get; set; }

        public bool TaxPinNumber { get; set; }
        public bool IncomeTaxRefNumber { get; set; }
        public string CIPCSuffix { get; set; }
        public bool IsActive { get; set; }
        public bool InternationalSecuritiesIdentificationNumber { get; set; }
        public int LinkIndicatorID { get; set; }
        public int? CountryID { get; set; }
        public int? IDTypeID { get; set; }
        #endregion

        #region Select Methods

        public List<MDRequirementsIndicator> GetList(int SupplierClassificationID, int SupplierSubClassificationID, int GovernmentTypeID)
        {
            List<MDRequirementsIndicator> list = new List<MDRequirementsIndicator>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemRequirementsIndicator", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
					SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
					SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRequirementsIndicator
                            {
                                SystemRequirementsIndicatorID = d.Field<int>("SystemRequirementsIndicatorID"),
                                SAIDNumber = d.Field<bool>("SAIDNumber"),
                                ForeignIDNumber = d.Field<bool>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<bool>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<bool>("WorkPermitNumber"),
                                SACompanyOrCCRegNumber = d.Field<bool>("SACompanyOrCCRegNumber"),
                                ForeignCompanyRegNumber = d.Field<bool>("ForeignCompanyRegNumber"),
                                SATrustRegNumber = d.Field<bool>("SATrustRegNumber"),
                                ForeignTrustRegNumber = d.Field<bool>("ForeignTrustRegNumber"),
                                InternalIdentificationNumber = d.Field<bool>("InternalIdentificationNumber"),
                                PAYE = d.Field<bool>("PAYE"),
                                VATNumber = d.Field<bool>("VATNumber"),
                                TaxPinNumber = d.Field<bool>("TaxPinNumber"),
                                IncomeTaxRefNumber = d.Field<bool>("IncomeTaxRefNumber"),
                                CIPCSuffix = d.Field<string>("CIPCSuffix"),
                                IsActive = d.Field<bool>("IsActive"),
                                InternationalSecuritiesIdentificationNumber = d.Field<bool>("InternationalSecuritiesIdentificationNumber"),
                                LinkIndicatorID = d.Field<int>("LinkIndicatorID"),
                                CountryID = d.Field<int>("CountryID"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                OoSIDNumber = d.Field<bool>("OoSIDNumber"),
                            }).ToList<MDRequirementsIndicator>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequirementsIndicator.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public bool GetAndOrIndicator(int SupplierClassificationID, int SupplierSubClassificationID, int GovernmentTypeID)
        {

            bool returnValue = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequirementsIndicatorAndOr", CommandType.StoredProcedure, new List<SqlParameter>()
                     { 
                         SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
                         SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
                         SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                        SQL.SQLParameter("OutIsMultipalRequired", SqlDbType.Bit,1, ParameterDirection.Output)
                     });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["OutIsMultipalRequired"].Value != DBNull.Value)
                    {
                        returnValue = (bool)sqlManager.CurrentCommand.Parameters["OutIsMultipalRequired"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities::MDRequirementsIndicator:GetIsAndOr");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        public List<string> GetVisibleFieldNames(int SupplierClassificationID, int SupplierSubClassificationID, int GovernmentTypeID)
        {
            List<string> list = new List<string>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRequirementsVisibleFieldNames", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
					SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
					SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
				});

                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow row in dt.Rows)
                    {
                        list.Add(row[0].ToString());
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData::MDRequirementsIndicator:GetVisibleFieldNames");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public bool CheckSystemRequirementsIndicatorIsCIPC(int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            bool returnValue = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckSystemRequirementsIndicatorIsCIPC", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                    SQL.SQLParameter("IsCIPC", SqlDbType.Bit, 1, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["IsCIPC"].Value != DBNull.Value)
                    {
                        returnValue = (bool)sqlManager.CurrentCommand.Parameters["IsCIPC"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRequirementsIndicator.CheckSystemRequirementsIndicatorIsCIPC");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDRequirementsIndicator
        /// </summary>
        public void AddUpdate()
        {
            throw new NotImplementedException();
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDRequirementsIndicator
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
