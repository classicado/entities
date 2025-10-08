using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Entities;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace SomeNamespace.ModuleName
{
    public class RemoteServiceRequest : EntityBase
    {
        #region Properties

        public Int64 RemoteServiceRequestID { get; set; }
        public int RemoteServiceID { get; set; }
        public Guid RequestReference { get; set; }
        public string RequestMessage { get; set; }
        public string ResponseMessage { get; set; }
        public bool RequestFailed { get; set; }
        public string ExceptionMessage { get; set; }
        public DateTime RequestDate { get; set; }
        public string ServiceURL { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRemoteServiceRequest
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRemoteServiceRequestDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    RemoteServiceRequestID = Int64.Parse(dt.GetDataCellValue(0, "RemoteServiceRequestID"));
                    RemoteServiceID = dt.GetDataCellValue(0, "RemoteServiceID").ToInt32();
                    RequestReference = Guid.Parse(dt.GetDataCellValue(0, "RequestReference"));
                    RequestMessage = dt.GetDataCellValue(0, "RequestMessage");
                    ResponseMessage = dt.GetDataCellValue(0, "ResponseMessage");
                    RequestFailed = dt.GetDataCellValue(0, "RequestFailed").ToBoolean();
                    ExceptionMessage = dt.GetDataCellValue(0, "ExceptionMessage");
                    RequestDate = dt.GetDataCellValue(0, "RequestDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RemoteServiceRequest.SelectRemoteServiceRequestDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RemoteServiceRequest for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RemoteServiceRequest> GetListSearch(string searchValue)
        {
            List<RemoteServiceRequest> list = new List<RemoteServiceRequest>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRemoteServiceRequestListSearch", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RemoteServiceRequest
                            {
                                RemoteServiceRequestID = d.Field<Int64>("RemoteServiceRequestID"),
                                RemoteServiceID = d.Field<int>("RemoteServiceID"),
                                RequestReference = d.Field<Guid>("RequestReference"),
                                RequestMessage = d.Field<string>("RequestMessage"),
                                ResponseMessage = d.Field<string>("ResponseMessage"),
                                RequestFailed = d.Field<bool>("RequestFailed"),
                                ExceptionMessage = d.Field<string>("ExceptionMessage"),
                                RequestDate = d.Field<DateTime>("RequestDate")
                            }).ToList<RemoteServiceRequest>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RemoteServiceRequest.SelectRemoteServiceRequestListSearch");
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
        /// Inserts or updates the specified RemoteServiceRequest
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRemoteServiceRequest", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RemoteServiceRequestID", SqlDbType.BigInt, RemoteServiceRequestID),
                    SQL.SQLParameter("RemoteServiceID", SqlDbType.Int, RemoteServiceID),
                    SQL.SQLParameter("RequestReference", SqlDbType.UniqueIdentifier, RequestReference),
                    SQL.SQLParameter("RequestMessage", SqlDbType.Text, RequestMessage),
                    SQL.SQLParameter("ResponseMessage", SqlDbType.Text, ResponseMessage),
                    SQL.SQLParameter("RequestFailed", SqlDbType.Bit, RequestFailed),
                    SQL.SQLParameter("ExceptionMessage", SqlDbType.Text, ExceptionMessage),
                    SQL.SQLParameter("RequestDate", SqlDbType.DateTime, RequestDate),
                    SQL.SQLParameter("ServiceURL", SqlDbType.VarChar,255, ServiceURL),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("RemoteServiceRequestIDOut", SqlDbType.BigInt, 8, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RemoteServiceRequestIDOut"].Value != DBNull.Value)
                    {
                        RemoteServiceRequestID = (Int64)sqlManager.CurrentCommand.Parameters["RemoteServiceRequestIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RemoteServiceRequest.InsertUpdateRemoteServiceRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods
        /// <summary>
        /// Deletes the specified RemoteServiceRequest
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRemoteServiceRequest", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "SomeNamespace.ModuleName.RemoteServiceRequest.DeleteRemoteServiceRequest");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}