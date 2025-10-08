using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class RequestOwnershipNonNatural : EntityBase
    {
        #region Properties

        public int RequestOwnershipNonNaturalID { get; set; }
        public int MasterOwnershipNonNaturalID { get; set; }
        public string LegalName { get; set; }
        //public string TradingName { get; set; }
        public bool IsActive { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public decimal SharesInterestPercentage { get; set; }
        public string SupplierNumber { get; set; }

        public int RequestId { get; set; }
        public string RequestStatus { get; set; }
        public int SubsetStateID { get; set; }
        public int RequestDetailID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public bool RequestRemoved { get; set; }

        //Added by CSD: Emmanuel
        public string Supplier { get; set; }
        public string SupplierSubType { get; set; }
        public string IdentificationType { get; set; }
        public string GovernmentType { get; set; }
        public int SupplierClassificationID { get; set; }
        public int SupplierSubClassificationID { get; set; }
        public int IDTypeID { get; set; }
        public int? BusinessStatusID { get; set; }
        public int GovernmentTypeID { get; set; }
        public string  GovernmentBreakdown { get; set; }
        public string InternationalSecuritiesIdentificationNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string SACompanyNumber { get; set; }
        public string SATrustRegistrationNumber { get; set; }
        public string ForeignCompanyRegistrationNumber { get; set; }
        public string ForeignTrustRegistrationNumber { get; set; }
        public string AccountingOfficerInternalIdentificationNumber { get; set; }
        public string NonProfitOrganisation { get; set; }
        public string OoSIDNumber { get; set; }
        public string IsSupplierActive { get; set; }

        #endregion

        #region Select Methods
        /// <summary>
        /// 
        /// </summary>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipNonNaturalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID)
                });

                if (dt.Rows.Count > 0)
                {
                    int supplierId = 0;
                    int subType = 0;
                    int idType = 0;
                    int govTypeId = 0;
                    int? businessId = null;
                    int busiId = 0;

                    RequestOwnershipNonNaturalID = dt.GetDataCellValue(0, "RequestOwnershipNonNaturalID").ToInt32();
                    MasterOwnershipNonNaturalID = dt.GetDataCellValue(0, "MasterOwnershipNonNaturalID").ToInt32();
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    //TradingName = dt.GetDataCellValue(0, "TradingName");
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SharesInterestPercentage = decimal.Parse(dt.GetDataCellValue(0, "SharesInterestPercentage"));
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    //Added by CSD; Emmanuel
                    Supplier = dt.GetDataCellValue(0, "Supplier");
                    SupplierSubType = dt.GetDataCellValue(0, "SpplierSubType");
                    IdentificationType = dt.GetDataCellValue(0, "IdentificationType");
                    GovernmentType = dt.GetDataCellValue(0, "GovernmentType");

                    BusinessStatusID = int.TryParse(dt.GetDataCellValue(0, "GovernmentType"), out busiId) == false ? businessId : busiId;
                    int.TryParse(dt.GetDataCellValue(0, "SupplierClassificationID"), out supplierId);
                    int.TryParse(dt.GetDataCellValue(0, "SupplierSubClassificationID"), out subType);
                    int.TryParse(dt.GetDataCellValue(0, "IDTypeID"), out idType);
                    int.TryParse(dt.GetDataCellValue(0, "GovernmentTypeID"), out govTypeId);

                    SupplierClassificationID = supplierId;
                    SupplierSubClassificationID = subType;
                    IDTypeID = idType;
                    GovernmentTypeID = govTypeId;

                    ForeignCompanyRegistrationNumber = dt.GetDataCellValue(0, "ForeignCompanyRegistrationNumber");
                    InternationalSecuritiesIdentificationNumber = dt.GetDataCellValue(0, "InternationalSecuritiesIdentificationNumber");
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    SATrustRegistrationNumber = dt.GetDataCellValue(0, "SATrustRegistrationNumber");
                    SACompanyNumber = dt.GetDataCellValue(0, "SACompanyNumber");
                    ForeignTrustRegistrationNumber = dt.GetDataCellValue(0, "ForeignTrustRegistrationNumber");
                    AccountingOfficerInternalIdentificationNumber = dt.GetDataCellValue(0, "AccountingOfficerInternalIdentificationNumber");
                    NonProfitOrganisation = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipNonNatural.GetRequestOwnershipNonNaturalDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public List<RequestOwnershipNonNatural> GetOwnershipNonNaturalList()
        {
            List<RequestOwnershipNonNatural> list = new List<RequestOwnershipNonNatural>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOwnershipNonNaturalList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestOwnershipNonNatural
                            {
                                RequestOwnershipNonNaturalID = d.Field<int>("RequestOwnershipNonNaturalID"),
                                MasterOwnershipNonNaturalID = d.Field<int>("MasterOwnershipNonNaturalID"),

                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestStatus = d.Field<string>("RequestStatus"),

                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                //TradingName = d.Field<string>("TradingName"),
                                SharesInterestPercentage = d.Field<decimal>("SharesInterestPercentage"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsSupplierActive = d.Field<string>("IsSupplierActive")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipNonNatural.GetOwnershipNonNaturalList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RequestOwnershipNonNatural> GetRequestDetailRecords()
        {
            var list = new List<RequestOwnershipNonNatural>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipNonNaturalDetailRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestOwnershipNonNatural
                            {
                                RequestId = RequestId,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestOwnershipNonNaturalID = d.Field<int>("RequestOwnershipNonNaturalID"),
                                SubsetStateID = d.Field<int>("SubsetStateID")
                            }).ToList<RequestOwnershipNonNatural>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipNonNatural.GetRequestDetailRecords");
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
        /// 
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID),
                    SQL.SQLParameter("MasterOwnershipNonNaturalID", SqlDbType.Int, MasterOwnershipNonNaturalID),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    //SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("SharesInterestPercentage", SqlDbType.Float, SharesInterestPercentage),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("RequestOwnershipNonNaturalIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    //Added by CSD: Emmanuel
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("BusinessStatusID", SqlDbType.Int, BusinessStatusID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("ForeignCompanyRegistrationNumber", SqlDbType.VarChar, ForeignCompanyRegistrationNumber),
                    SQL.SQLParameter("InternationalSecuritiesIdentificationNumber", SqlDbType.VarChar, InternationalSecuritiesIdentificationNumber),
                    SQL.SQLParameter("SATrustRegistrationNumber", SqlDbType.VarChar, SATrustRegistrationNumber),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, SACompanyNumber),
                    SQL.SQLParameter("ForeignTrustRegistrationNumber", SqlDbType.VarChar, ForeignTrustRegistrationNumber),
                    SQL.SQLParameter("AccountingOfficerInternalIdentificationNumber", SqlDbType.VarChar, AccountingOfficerInternalIdentificationNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisation),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestOwnershipNonNaturalIDOut"].Value != DBNull.Value)
                    {
                        RequestOwnershipNonNaturalID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipNonNaturalIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipNonNatural.AddUpdateRequestOwnershipNonNatural");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods
        /// <summary>
        /// 
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestOwnershipNonNaturalRequest", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipNonNaturalID", SqlDbType.Int, RequestOwnershipNonNaturalID),
                    SQL.SQLParameter("RequestRemoved", SqlDbType.Bit, 1, ParameterDirection.Output)
                });

                if (sqlManager.CurrentCommand == null) return;
                if (sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value != DBNull.Value)
                {
                    RequestRemoved = (bool)sqlManager.CurrentCommand.Parameters["RequestRemoved"].Value;
                }
            }
            catch (Exception ex)
            {
                RequestRemoved = false;
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnershipNonNatural.DeleteRequestOwnershipNonNaturalRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
