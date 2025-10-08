using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class RequestTax : EntityBase
    {
        #region Properties

        public int TaxID { get; set; }
        public int RequestTaxID { get; set; }
        public int MasterTaxID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestID { get; set; }

        public string TaxPinNumber { get; set; }
        public string SubsetStatus { get; set; }
        public bool IsRegistered { get; set; }
        public int? IncomeTaxStatusID { get; set; }
        public string IncomeTaxValidationResponse { get; set; }
        public string IncomeTaxNumber { get; set; }
        public int? PAYEStatusID { get; set; }
        public string PayeValidationResponse { get; set; }
        public string PAYENumber { get; set; }
        public string VatValidationResponse { get; set; }

        public int TaxResponseID { get; set; }
        public string TaxResponseName { get; set; }
        public string TaxOverallStatus { get; set; }

        public int? VATStatusID { get; set; }
        public string VATNumber { get; set; }
        public bool IsTaxDeclarationAccepted { get; set; }
        public bool DetailsChanged { get; set; }
        public DateTime LastValidationDate { get; set; }
        public DateTime NextValidationDate { get; set; }
        public bool IsTaxClearanceExemption { get; set; }
        public int TaxClearanceExemptionReasonID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public int? TaxStatusID { get; set; }
        public int? MasterTaxStatusID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsValidCertificate { get; set; }
        public bool IsNewTaxPayer { get; set; }
        public bool IsActive { get; set; }
        public string ValidationResponse { get; set; }
        public DateTime TaxClearanceCertificateExpiryDate { get; set; }
        public bool RecordExists { get; set; }
        public bool IsVATVendor { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestTax
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTaxDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    TaxID = dt.GetDataCellValue(0, "TaxID").ToInt32();
                    RequestTaxID = dt.GetDataCellValue(0, "RequestTaxID").ToInt32();
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    NextValidationDate = dt.GetDataCellValue(0, "NextValidationDate").ToDateTime();
                    TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    IncomeTaxStatusID = dt.Rows[0]["IncomeTaxStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "IncomeTaxStatusID").ToInt32() : (int?)null;
                    IncomeTaxValidationResponse = dt.GetDataCellValue(0, "IncomeTaxValidationResponse");
                    VATStatusID = dt.Rows[0]["VATStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "VATStatusID").ToInt32() : (int?)null;
                    VatValidationResponse = dt.GetDataCellValue(0, "VatValidationResponse");
                    PAYEStatusID = dt.Rows[0]["PAYEStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "PAYEStatusID").ToInt32() : (int?)null;
                    PayeValidationResponse = dt.GetDataCellValue(0, "PayeValidationResponse");
                    ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    SubsetStatus = dt.GetDataCellValue(0, "SubsetStatus");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                    TaxPinNumber = dt.GetDataCellValue(0, "TaxPinNumber");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    IsNewTaxPayer = dt.Rows[0]["IsNewTaxPayer"] != DBNull.Value ? dt.GetDataCellValue(0, "IsNewTaxPayer").ToBoolean() : false;
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetRequestTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedRequestTax
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByMasterID()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTaxDetailsByMasterID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    TaxID = dt.GetDataCellValue(0, "TaxID").ToInt32();
                    RequestTaxID = dt.GetDataCellValue(0, "RequestTaxID").ToInt32();
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    NextValidationDate = dt.GetDataCellValue(0, "NextValidationDate").ToDateTime();
                    TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    SubsetStatus = dt.GetDataCellValue(0, "SubsetStatus");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                    TaxPinNumber = dt.GetDataCellValue(0, "TaxPinNumber");
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetRequestTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public SupplierDetailsTax GetTaxDetailsBySupplierNumber(string MasterSupplierNumber)
        {

            SupplierDetailsTax response = new SupplierDetailsTax();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailsTax", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    response.IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    response.VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    response.PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    response.TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    response.IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    response.IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    response.LastVerificationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    response.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    response.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    response.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    response.ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    response.IsNewTaxPayer = dt.Rows[0]["IsNewTaxPayer"] != DBNull.Value ? dt.GetDataCellValue(0, "IsNewTaxPayer").ToBoolean() : false;
                    //response.IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetTaxDetailsBySupplierNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }

        public SupplierDetailsTaxV2 GetTaxDetailsBySupplierNumberV2(string MasterSupplierNumber)
        {
            SupplierDetailsTaxV2 response = new SupplierDetailsTaxV2();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("OOSGetMasterSupplierDetailsTaxV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, MasterSupplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    response.IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    response.IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                    response.IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    response.PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    response.VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    response.IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    response.ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    response.LastVerificationDate = dt.GetDataCellValue(0, "LastVerificationDate").ToDateTime();
                    response.Field1 = dt.GetDataCellValue(0, "Field1");
                    response.Field2 = dt.GetDataCellValue(0, "Field2");
                    response.Field3 = dt.GetDataCellValue(0, "Field3");
                    response.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    response.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetTaxDetailsBySupplierNumberV2");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }


        public void GetTaxRequestRecord()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTaxRequestRecord", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
                });

                if (dt.Rows.Count > 0)
                {
                    TaxID = dt.GetDataCellValue(0, "TaxID").ToInt32();
                    RequestTaxID = dt.GetDataCellValue(0, "RequestTaxID").ToInt32();
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    IncomeTaxStatusID = dt.Rows[0]["IncomeTaxStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "IncomeTaxStatusID").ToInt32() : (int?)null;
                    IncomeTaxNumber = dt.GetDataCellValue(0, "IncomeTaxNumber");
                    VATStatusID = dt.Rows[0]["VATStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "VATStatusID").ToInt32() : (int?)null;
                    VATNumber = dt.GetDataCellValue(0, "VATNumber");
                    PAYEStatusID = dt.Rows[0]["PAYEStatusID"] != DBNull.Value ? dt.GetDataCellValue(0, "PAYEStatusID").ToInt32() : (int?)null;
                    PAYENumber = dt.GetDataCellValue(0, "PAYENumber");
                    IsRegistered = dt.GetDataCellValue(0, "IsRegistered").ToBoolean();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    NextValidationDate = dt.GetDataCellValue(0, "NextValidationDate").ToDateTime();
                    TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    SubsetStatus = dt.GetDataCellValue(0, "SubsetStatus");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsVATVendor = dt.GetDataCellValue(0, "IsVATVendor").ToBoolean();
                    TaxPinNumber = dt.GetDataCellValue(0, "TaxPinNumber");
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                    IsNewTaxPayer = dt.Rows[0]["IsNewTaxPayer"] != DBNull.Value ? dt.GetDataCellValue(0, "IsNewTaxPayer").ToBoolean() : false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetRequestTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void GetMDTaxResponse(string searchString)
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMDTaxResponse", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SARSMessage", SqlDbType.VarChar, searchString),
                });

                if (dt.Rows.Count > 0)
                {
                    TaxResponseID = dt.GetDataCellValue(0, "TaxResponsesID").ToInt32();
                    TaxResponseName = dt.GetDataCellValue(0, "Name");
                    TaxOverallStatus = dt.GetDataCellValue(0, "OverallStatus");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetMDTaxResponse");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetTaxStatusDetails()
        {
            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetTaxStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestTaxStatusID", SqlDbType.Int, TaxStatusID??0),
                    SQL.SQLParameter("MasterTaxStatusID", SqlDbType.Int, MasterTaxStatusID??0)
                });

                if (dt.Rows.Count > 0)
                {
                    TaxStatusID = dt.GetDataCellValue(0, "TaxStatusID").ToInt32();
                    TaxClearanceCertificateExpiryDate = dt.GetDataCellValue(0, "TaxClearanceCertificateExpiryDate").ToDateTime();
                    IsValidCertificate = dt.GetDataCellValue(0, "IsValidCertificate").ToBoolean();
                    ValidationResponse = dt.GetDataCellValue(0, "ValidationResponse");
                    IsNewTaxPayer = dt.Rows[0]["IsNewTaxPayer"] != DBNull.Value ? dt.GetDataCellValue(0, "IsNewTaxPayer").ToBoolean() : false;
                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.GetRequestTaxStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestTax
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestTax", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestTaxID", SqlDbType.Int, RequestTaxID),
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
                    SQL.SQLParameter("IsRegistered", SqlDbType.Bit, IsRegistered),
                    SQL.SQLParameter("IncomeTaxStatusID", SqlDbType.Int, IncomeTaxStatusID),
                    SQL.SQLParameter("IncomeTaxNumber", SqlDbType.VarChar, IncomeTaxNumber),
                    SQL.SQLParameter("PAYEStatusID", SqlDbType.Int, PAYEStatusID),
                    SQL.SQLParameter("PAYENumber", SqlDbType.VarChar, PAYENumber),
                    SQL.SQLParameter("VATStatusID", SqlDbType.Int, VATStatusID),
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
                    SQL.SQLParameter("RequestTaxIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("IsVATVendor", SqlDbType.Bit, IsVATVendor),                    
                    SQL.SQLParameter("TaxPinNumber", SqlDbType.VarChar, !string.IsNullOrWhiteSpace(TaxPinNumber)?TaxPinNumber:null),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                    SQL.SQLParameter("IsNewTaxPayer", SqlDbType.Bit, IsNewTaxPayer),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestTaxIDOut"].Value != DBNull.Value)
                    {
                        RequestTaxID = (int)sqlManager.CurrentCommand.Parameters["RequestTaxIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.AddUpdateRequestTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateRequestTaxStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestTaxStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestTaxStatusID", SqlDbType.Int, TaxStatusID),
                    SQL.SQLParameter("TaxClearanceCertificateExpiryDate", SqlDbType.Date, TaxClearanceCertificateExpiryDate),
                    SQL.SQLParameter("IsValidCertificate", SqlDbType.Bit, IsValidCertificate),
                    SQL.SQLParameter("ValidationResponse", SqlDbType.VarChar, ValidationResponse),
                    SQL.SQLParameter("RequestTaxStatusIDOUT", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("IsNewTaxPayer", SqlDbType.Bit, IsNewTaxPayer),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestTaxStatusIDOUT"].Value != DBNull.Value)
                    {
                        TaxStatusID = (int)sqlManager.CurrentCommand.Parameters["RequestTaxStatusIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.AddUpdateRequestTaxStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddMasterTaxDetails()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterTax", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
                    SQL.SQLParameter("IsRegistered", SqlDbType.Bit, IsRegistered),
                    SQL.SQLParameter("IncomeTaxStatusID", SqlDbType.Int, IncomeTaxStatusID),
                    SQL.SQLParameter("IncomeTaxNumber", SqlDbType.VarChar, IncomeTaxNumber),
                    SQL.SQLParameter("PAYEStatusID", SqlDbType.Int, PAYEStatusID),
                    SQL.SQLParameter("PAYENumber", SqlDbType.VarChar, PAYENumber),
                    SQL.SQLParameter("VATStatusID", SqlDbType.Int, VATStatusID),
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
                    SQL.SQLParameter("MasterTaxIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("IsVATVendor", SqlDbType.Bit, IsVATVendor),
                    SQL.SQLParameter("TaxPinNumber", SqlDbType.VarChar, !string.IsNullOrWhiteSpace(TaxPinNumber)?TaxPinNumber:null),
                    SQL.SQLParameter("IsNewTaxPayer", SqlDbType.Bit, IsNewTaxPayer),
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
        #endregion

        #region Delete Methods

        public void DeleteRequestTaxStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestTaxStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestTaxID", SqlDbType.Int, RequestTaxID),
                    SQL.SQLParameter("RequestTaxStatusID", SqlDbType.Int, TaxStatusID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTax.DeleteRequestTaxStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion      
    }
}