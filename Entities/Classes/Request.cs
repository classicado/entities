using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class Request : EntityBase
    {
        #region Properties

        public int RequestID { get; set; }
        public int RequestActionID { get; set; }
        public int RequestStateID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestSupplierDetailID { get; set; }
        public int RequestDetailID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int SubsetCount { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequest
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestActionID = dt.GetDataCellValue(0, "RequestActionID").ToInt32();
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetRequestDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetBySupplierID(int supplierIdentificationId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestBySupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierIdentificationID", SqlDbType.Int, supplierIdentificationId)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestActionID = dt.GetDataCellValue(0, "RequestActionID").ToInt32();
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetRequestDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all Request for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<Request> GetListSearch(string searchValue)
        {
            throw new NotImplementedException();
            
            //List<Request> list = new List<Request>();

            //try
            //{
            //    DataTable dt = sqlManager.ExcecuteDataTable("GetRequestListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
            //        SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
            //    });

            //    if (dt.Rows.Count > 0)
            //    {
            //        list = (from d in dt.AsEnumerable()
            //                select new Request
            //                {
            //                    RequestID = d.Field<int>("RequestID"),
            //                    RequestActionID = d.Field<int>("RequestActionID"),
            //                    RequestStateID = d.Field<int>("RequestStateID"),

            //                }).ToList<Request>();
            //    }
            //}
            //catch (Exception ex)
            //{
            //    LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetRequestListSearch");
            //}
            //finally
            //{
            //    sqlManager.CloseConnectionNoTransaction();
            //}

            //return list;
        }

        public void GetRequestState(Request request)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestState", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, request.RequestID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetRequestState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetByMasterSupplierId()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestByMasterSupplierID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetByMasterSupplierID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetRequestSupplierIdentificationId()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRequestDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    SubsetCount = dt.GetDataCellValue(0, "SubsetCount").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.GetRequestSupplierIdentificationId");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified Request
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequest", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
                    SQL.SQLParameter("RequestActionID", SqlDbType.Int, RequestActionID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("RequestIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestIDOut"].Value != DBNull.Value)
                    {
                        RequestID = (int)sqlManager.CurrentCommand.Parameters["RequestIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.AddUpdateRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Update request state and edit particulars
        /// </summary>
        public void UpdateRequestState()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRequestState", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, DateTime.Now),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.UpdateRequestState");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified Request
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequest", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.DeleteRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Deletes the specified master supplier: NOTE - This is a dangerous method, use lightly
        /// </summary>
        public void DeleteMasterSupplier(string supplierNumber)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Request.DeleteMasterSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }

    #region Enums

    public enum RequestState
    {
        Created = 1,
        Submitted = 2,
        Approved = 3,
        Authorised = 4,
        Closed = 5,
        VerificationRequired = 6,
        VerificationNotRequired = 7,
        VerificationSucceeded = 8,
        VerificationFailedContinue = 9,
        VerificationFailed = 10,
        TechnicalFailure = 11,
        Verification_Succeeded_Pending_BankVerification = 12,
        Bank_Account_Deactivated_Pending_Ack = 13,
        Verification_Succeeded_Pending_Acknowledgement = 14, //MUNSUP - STATUS_VERIFIED_MUNSUP_PENDING
        Verification_Succeeded_PENDING_VERIFICARION_NEW_IDENTIFIER = 15,
        Bank_Account_Deactivated = 16,
        No_Bank_Status_Change_Made = 17
    }

    public enum RequestAssociationStatus
    {
        Pending  =	1,
        Approved =	2,
        Declined = 3,
        Disassociated = 4
    }

    public enum RequestSubState
    {
        Created = 1,
        Verification_Required = 6,
        Verification_Not_Required = 7,
        Verification_Succeeded = 8,
        Verification_Failed_Continue = 9,
        Verification_Failed = 10,
        Verification_Failed_Technical = 11,
        Verification_Succeeded_Pending_BankVerification = 12,
        Bank_Account_Deactivated_Pending_Ack = 13,
        Verification_Succeeded_Pending_Acknowledgement = 14,  //MUNSUP - STATUS_VERIFIED_MUNSUP_PENDING
        Bank_Account_Deactivated = 16
    }

    public enum RequestAction
    {
        AddSupplierRequest = 1,
        EditSupplierRequest = 2,
        AddBankAccount = 3,
        EditBankAccount = 4,
        AddSupplierIdentification = 5,
        EditSupplierIdentification = 6,
        AddAddress = 7,
        EditAddress = 8,
        AddBBBEE = 9,
        EditBBBEE = 10,
        AddContact = 11,
        EditContact = 12,
        AddOwnership = 13,
        EditOwnership = 14,
        AddSupplierDetail = 15,
        EditSupplierDetail = 16,
        AddTax = 17,
        EditTax = 18,
        AddAssociation = 20,
	    EditAssociation = 21,
 	    RemoveAssociation = 22,
        AddEditCommodity = 23,
        AddEditNotification = 24,
        AddAccreditation = 25,
        EditAccreditation = 26,
        AddSupplierFlag = 27,
        EditSupplierFlag = 28,
        AddSupplierIndustryClassification = 29,
        EditSupplierIndustryClassification = 30,
        AddEditOwnershipNonNatural = 31
    }

    #endregion
}