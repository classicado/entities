using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterTax : EntityBase
    {
        #region Properties

        public int MasterTaxID { get; set; }
        public int? MasterTaxStatusID { get; set; }
        public bool IsRegistered { get; set; }
        public int? IncomeTaxStatusID { get; set; }
        public string IncomeTaxNumber { get; set; }
        public int? PAYEStatusID { get; set; }
        public string PAYENumber { get; set; }
        public int? VATStatusID { get; set; }
        public string VATNumber { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public DateTime TaxClearanceCertificateExpiryDate { get; set; }
        public bool IsValidCertificate { get; set; }
        public string ValidationResponse { get; set; }
        public string TaxPinNumber { get; set; }
        public bool IsVATVendor { get; set; }

        public DateTime EditDate { get; set; }

        public int EditUserID { get; set; }

        public DateTime CreatedDate { get; set; }

        public int CreatedUserID { get; set; }

        public DateTime NextValidationDate { get; set; }

        public DateTime LastValidationDate { get; set; }
        public bool IsNewTaxPayer { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterTax
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterTaxDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    IsRegistered = Convert.ToBoolean(dt.GetDataCellValue(0, "IsRegistered"));
                    IncomeTaxStatusID = dt.Rows[0]["IncomeTaxStatusID"] !=DBNull.Value? dt.GetDataCellValue(0, "IncomeTaxStatusID").ToInt32():(int?)null;
                    IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    PAYEStatusID = dt.Rows[0]["PAYEStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "PAYEStatusID").ToInt32() : (int?)null;
                    PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    VATStatusID = dt.Rows[0]["VATStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "VATStatusID").ToInt32() : (int?)null;
                    VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    IsVATVendor = Convert.ToBoolean(dt.GetDataCellValue(0, "IsVATVendor"));
                    TaxPinNumber = dt.GetDataCellValue(0, "TaxPinNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTax.GetMasterTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsBySI()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterTaxDetailsBySI", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    IsRegistered = Convert.ToBoolean(dt.GetDataCellValue(0, "IsRegistered"));
                    IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    IncomeTaxStatusID  = dt.Rows[0]["IncomeTaxStatusID"] != DBNull.Value? dt.GetDataCellValue(0, "IncomeTaxStatusID").ToInt32(): (int?)null;
                    PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    PAYEStatusID  = dt.Rows[0]["PAYEStatusID"] != DBNull.Value? dt.GetDataCellValue(0, "PAYEStatusID").ToInt32(): (int?)null;
                    VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    VATStatusID  = dt.Rows[0]["VATStatusID"] != DBNull.Value? dt.GetDataCellValue(0, "VATStatusID").ToInt32(): (int?)null;
                    TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    NextValidationDate = dt.GetDataCellValue(0, "NextValidationDate").ToDateTime();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    IsVATVendor = Convert.ToBoolean(dt.GetDataCellValue(0, "IsVATVendor"));
                    TaxPinNumber = dt.GetDataCellValue(0, "TaxPinNumber");

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTax.GetMasterTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterTax for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterTax> GetListSearch(string searchValue)
        {
            List<MasterTax> list = new List<MasterTax>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterTaxListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterTax
                            {
                                MasterTaxID = d.Field<int>("MasterTaxID"),
                                IsRegistered = d.Field<bool>("IsRegistered"),
                                IncomeTaxNumber = d.Field<string>("IncomeTaxNumber"),
                                PAYENumber = d.Field<string>("PAYENumber"),
                                VATNumber = d.Field<string>("VATNumber"),
                                IsVATVendor = d.Field<bool>("IsVATVendor"),

                            }).ToList<MasterTax>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTax.GetMasterTaxListSearch");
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
        /// Inserts or updates the specified MasterTax
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterTax", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
                    SQL.SQLParameter("IsRegistered", SqlDbType.Bit, IsRegistered),
                    SQL.SQLParameter("IsVATVendor", SqlDbType.Bit, IsVATVendor),
                    SQL.SQLParameter("IncomeTaxNumber", SqlDbType.VarChar, IncomeTaxNumber),
                    SQL.SQLParameter("PAYENumber", SqlDbType.VarChar, PAYENumber),
                    SQL.SQLParameter("VATNumber", SqlDbType.VarChar, VATNumber),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("NextValidationDate", SqlDbType.DateTime, NextValidationDate),
                    SQL.SQLParameter("TaxClearanceCertificateExpiryDate", SqlDbType.DateTime, TaxClearanceCertificateExpiryDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsValidCertificate", SqlDbType.Bit, IsValidCertificate),
                    SQL.SQLParameter("ValidationResponse", SqlDbType.VarChar, ValidationResponse),
                    SQL.SQLParameter("TaxPinNumber", SqlDbType.VarChar, !string.IsNullOrWhiteSpace(TaxPinNumber)?TaxPinNumber:null),
                    SQL.SQLParameter("MasterTaxIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterTaxIDOut"].Value != DBNull.Value)
                    {
                        MasterTaxID = (int)sqlManager.CurrentCommand.Parameters["MasterTaxIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.AddUpdateMasterTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void AddUpdateMasterTaxStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterTaxStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterTaxStatusID", SqlDbType.Int, MasterTaxStatusID??0),
                    SQL.SQLParameter("TaxClearanceCertificateExpiryDate", SqlDbType.Date, TaxClearanceCertificateExpiryDate),
                    SQL.SQLParameter("IsValidCertificate", SqlDbType.Bit, IsValidCertificate),
                    SQL.SQLParameter("ValidationResponse", SqlDbType.VarChar, ValidationResponse),
                    SQL.SQLParameter("MasterTaxStatusIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterTaxStatusIDOUT"].Value != DBNull.Value)
                    {
                        MasterTaxStatusID = (int)sqlManager.CurrentCommand.Parameters["MasterTaxStatusIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.AddUpdateMasterTaxStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterTax
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterTax", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTax.DeleteMasterTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteMasterTaxStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterTaxStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
                    SQL.SQLParameter("MasterTaxStatusID", SqlDbType.Int, MasterTaxStatusID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.DeleteMasterTaxStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}