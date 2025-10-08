using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;
using CentralSupplierDatabase.Models;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class MasterOwnershipNonNatural: EntityBase
    {
        #region Properties
        
        public int MasterOwnershipNonNaturalID { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public bool IsActive { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public decimal SharesInterestPercentage { get; set; }
        public string SupplierNumber { get; set; }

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
        public string ForeignCompanyRegistrationNumber { get; set; }
        public string InternationalSecuritiesIdentificationNumber { get; set; }
        public string SATrustRegistrationNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string SACompanyNumber { get; set; }
        public string ForeignTrustRegistrationNumber { get; set; }
        public string AccountingOfficerInternalIdentificationNumber { get; set; }
        public string SAIDNmber { get; set; }
        public string NonProfitOrganisation { get; set; }
        public string OoSIDNumber { set; get; }

        #endregion

        #region Select Methods

        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipNonNaturalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipNonNaturalID", SqlDbType.Int, MasterOwnershipNonNaturalID)
                });

                if (dt.Rows.Count > 0)
                {
                    int supplierId = 0;
                    int subType = 0;
                    int idType = 0;
                    int govTypeId = 0;
                    int? businessId = null;
                    int busiId = 0;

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
                    BusinessStatusID = int.TryParse(dt.GetDataCellValue(0, "BusinessStatusID"), out busiId) == false ? businessId : busiId;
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipNonNatural.GetMasterOwnershipNonNaturalDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public List<OwnershipNonNaturalV2> GetOwnershipNonNaturalBySupplierNumberV2(string supplierNumber)
        {
            List<OwnershipNonNaturalV2> list = new List<OwnershipNonNaturalV2>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetOwnershipNonNaturalBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new OwnershipNonNaturalV2
                            {
                                OwnershipNonNaturalID = d.Field<int>("OwnershipNonNaturalID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                SharesInterestPercentage = d.Field<decimal>("SharesInterestPercentage"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterOwnershipNonNatural.GetOwnershipNonNaturalBySupplierNumberV2");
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
                sqlManager.ExcecuteNonQuery("AddUpdateMasterOwnershipNonNatural", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipNonNaturalID", SqlDbType.Int, MasterOwnershipNonNaturalID),

                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    //SQL.SQLParameter("TradingName", SqlDbType.VarChar, TradingName),
                    SQL.SQLParameter("SharesInterestPercentage", SqlDbType.Float, SharesInterestPercentage),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterOwnershipNonNaturalIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("BusinessStatusID", SqlDbType.Int, BusinessStatusID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("ForeignCompanyRegistrationNumber", SqlDbType.VarChar, ForeignCompanyRegistrationNumber),
                    SQL.SQLParameter("InternationalSecuritiesIdentificationNumber", SqlDbType.VarChar, InternationalSecuritiesIdentificationNumber),
                    SQL.SQLParameter("SATrustRegistrationNumber", SqlDbType.VarChar, SATrustRegistrationNumber),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNmber),
                    SQL.SQLParameter("SACompanyNumber", SqlDbType.VarChar, SACompanyNumber),
                    SQL.SQLParameter("ForeignTrustRegistrationNumber", SqlDbType.VarChar, ForeignTrustRegistrationNumber),
                    SQL.SQLParameter("AccountingOfficerInternalIdentificationNumber", SqlDbType.VarChar, AccountingOfficerInternalIdentificationNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisation),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterOwnershipNonNaturalIDOut"].Value != DBNull.Value)
                    {
                        MasterOwnershipNonNaturalID = (int)sqlManager.CurrentCommand.Parameters["MasterOwnershipNonNaturalIDOut"].Value;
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
    }
}
