using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RequestDetail : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int MasterDetailID { get; set; }
        public int RequestID { get; set; }
        public int RequestDetailActionID { get; set; }
        public int RequestStateID { get; set; }
        public int RequestAssociationID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int RequestBankAccountID { get; set; }
        public int MasterBankAccountID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestOwnershipID { get; set; }
        public string RequestState { get; set; }
        public bool AllowRemove { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SelectRequestDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID)
				});

				if (dt.Rows.Count > 0)
				{
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestDetailActionID = dt.GetDataCellValue(0, "RequestDetailActionID").ToInt32();
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    AllowRemove = dt.GetDataCellValue(0, "AllowRemove").ToBoolean();

                }
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.GetRequestDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RequestDetail> GetDetailsList(int RequestID)
        {
            List<RequestDetail> list = new List<RequestDetail>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestDetailListRequestID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestDetail
                            {
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestID = d.Field<int>("RequestID"),
                                RequestDetailActionID = d.Field<int>("RequestDetailActionID"),
                                RequestStateID = d.Field<int>("RequestStateID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                AllowRemove = d.Field<bool>("AllowRemove"),
                            }).ToList<RequestDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.GetRequestDetailListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetDetails(int requestID, int requestDetailActionID, int requestDetailID = 0)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestDetailDetailsRequestID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int, requestID),
					SQL.SQLParameter("RequestDetailActionID", SqlDbType.Int, requestDetailActionID),
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, requestDetailID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestDetailActionID = dt.GetDataCellValue(0, "RequestDetailActionID").ToInt32();
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    AllowRemove = dt.GetDataCellValue(0, "AllowRemove").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.GetRequestDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsBySIAndSupDetails(int requestSupplierIdentificationID, int requestSupplierDetailID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestDetailDetailsBySIAndDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
					SQL.SQLParameter("RequestSupplierDetailID", SqlDbType.Int, requestSupplierDetailID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    RequestDetailActionID = dt.GetDataCellValue(0, "RequestDetailActionID").ToInt32();
                    RequestStateID = dt.GetDataCellValue(0, "RequestStateID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    RequestState = dt.GetDataCellValue(0, "RequestState");
                    AllowRemove = dt.GetDataCellValue(0, "AllowRemove").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.GetRequestDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        
        /// <summary>
        /// Selects a list of all RequestDetail for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestDetail> GetListSearch(string searchValue)
        {
            List<RequestDetail> list = new List<RequestDetail>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetRequestDetailListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new RequestDetail
							{
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestID = d.Field<int>("RequestID"),
                                RequestDetailActionID = d.Field<int>("RequestDetailActionID"),
                                RequestStateID = d.Field<int>("RequestStateID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                AllowRemove = d.Field<bool>("AllowRemove"),
                            }).ToList<RequestDetail>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.GetRequestDetailListSearch");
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
        /// Inserts or updates the specified RequestDetail
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateRequestDetail", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestID),
                    SQL.SQLParameter("RequestDetailActionID", SqlDbType.Int, RequestDetailActionID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("AllowRemove", SqlDbType.Bit, AllowRemove),
                    SQL.SQLParameter("RequestDetailIDOut", SqlDbType.Int, 12, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["RequestDetailIDOut"].Value != DBNull.Value)
					{
						RequestDetailID = (int)sqlManager.CurrentCommand.Parameters["RequestDetailIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.AddUpdateRequestDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Update request detail state and edit particulars
        /// </summary>
        public void UpdateDetailState()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateDetailState", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, RequestStateID),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate)                    
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.RequestStateID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestDetail
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteRequestDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestDetail.DeleteRequestDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}