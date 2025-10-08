using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using CentralSupplierDatabase.Framework;
using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierRequestIndustryClassification : EntityBase
    {
        #region Properties

        public int RequestIndustryClassificationId { get; set; }
        public int RequestSupplierIdentificationId { get; set; }
        public int MdIndustryClassificationId { get; set; }
        public decimal? PercentageRanking { get; set; }
        public bool? CoreIndustryIndicator { get; set; }
        public string IndustryClassification { get; set; }
        public int CreatedUserId { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserId { get; set; }
        public DateTime EditDate { get; set; }
        public int RequestDetailId { get; set; }
        public int RequestId { get; set; }
        public int RequestStateId { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestIndustryClassification
        /// </summary>
        /// <returns></returns>
        /// 

        /// <returns></returns>
        /// 

        public SupplierIndustryClassificationResponseDataList GetRequestIndustryClassification(string SupplierNumber)
        {
            SupplierIndustryClassificationResponseDataList response = new SupplierIndustryClassificationResponseDataList();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndustryClassificationByID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    response.IndustryClassification = dt.GetDataCellValue(0, "IndustryClassification");
                    response.PercentageRanking = decimal.Parse(dt.GetDataCellValue(0, "PercentageRanking"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.GetRequestIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return response;
        }


        public void GetRequestIndustryClassificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestIndustryClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestIndustryClassificationID", SqlDbType.Int, RequestIndustryClassificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestIndustryClassificationId = dt.GetDataCellValue(0, "RequestIndustryClassificationID").ToInt32();
                    RequestSupplierIdentificationId = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    MdIndustryClassificationId = dt.GetDataCellValue(0, "MDIndustryClassificationID").ToInt32();
                    IndustryClassification = dt.GetDataCellValue(0, "IndustryClassification");
                    PercentageRanking = dt.GetDataCellValue(0, "PercentageRanking").ToInt32();
                    CoreIndustryIndicator = dt.GetDataCellValue(0, "CoreIndustryIndicator").ToBoolean();
                    CreatedUserId = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserId = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.SelectRequestIndustryClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        ///// <summary>
        ///// Selects a list of all RequestIndustryClassification for the search criteria
        ///// </summary>
        ///// <returns></returns>
        public List<SupplierRequestIndustryClassification> GetRequestIndustryClassificationListSearch()
        {
            List<SupplierRequestIndustryClassification> list = new List<SupplierRequestIndustryClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestIndustryClassificationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRequestIndustryClassification
                            {
                                RequestIndustryClassificationId = d.Field<int>("RequestIndustryClassificationID"),
                                RequestSupplierIdentificationId = d.Field<int>("RequestSupplierIdentificationID"),
                                MdIndustryClassificationId = d.Field<int>("MDIndustryClassificationID"),
                                PercentageRanking = d.Field<decimal>("PercentageRanking"),
                                CoreIndustryIndicator = d.Field<bool>("CoreIndustryIndicator"),
                                CreatedUserId = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserId = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                RequestStateId = d.Field<int>("RequestStateID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.SelectRequestIndustryClassificationListSearch");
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
        /// Inserts or updates the specified RequestIndustryClassification
        /// </summary>
        public void AddUpdateRequestIndustryClassification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestIndustryClassification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestIndustryClassificationID", SqlDbType.Int, RequestIndustryClassificationId),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MDIndustryClassificationID", SqlDbType.Int, MdIndustryClassificationId),
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailId),
                    SQL.SQLParameter("PercentageRanking", SqlDbType.Decimal, PercentageRanking),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserId),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserId),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("RequestIndustryClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestIndustryClassificationIDOut"].Value != DBNull.Value)
                    {
                        RequestIndustryClassificationId = (int)sqlManager.CurrentCommand.Parameters["RequestIndustryClassificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.InsertUpdateRequestIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateCoreIndustryIndicator()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCoreIndustryIndicator", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.InsertUpdateRequestIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestIndustryClassification
        /// </summary>
        public void DeleteRequestIndustryClassification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestIndustryClassification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRequestIndustryClassification.DeleteRequestIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}