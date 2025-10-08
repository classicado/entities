using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities.Supplier.IndustryClassicfication
{
    public class SupplierIndustryClassificationDetails : EntityBase
    {
        #region Properties

        public int? RequestSupplierIdentificationId { get; set; }
        public int? MasterSupplierIdentificationId { get; set; }
        public string MainGroup { get; set; }
        public int DivisionsSelected { get; set; }
        public string Status { get; set; }
        public int IndustryClassificationId { get; set; }
        public string IndustryClassification { get; set; }
        public int? ParentIndustryClassificationId { get; set; }
        public decimal? PercentageRanking { get; set; }
        public bool? CoreIndustryIndicator { get; set; }

        #endregion

        #region Select Methods

        public List<SupplierIndustryClassificationDetails> GetSupplierIndustryClassificationList()
        {
            List<SupplierIndustryClassificationDetails> list = new List<SupplierIndustryClassificationDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndustryClassicficationList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                        select new SupplierIndustryClassificationDetails
                        {
                            MainGroup = d.Field<string>("MainGroup"),
                            DivisionsSelected = d.Field<int>("DivisionsSelected"),
                            Status = d.Field<string>("Status")
                        }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndustryClassificationDetails.GetSupplierIndustryClassificationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        public List<SupplierIndustryClassificationDetails> GetSupplierIndustryClassificationDetailsList()
        {
            List<SupplierIndustryClassificationDetails> list = new List<SupplierIndustryClassificationDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndustryClassicficationDetailsList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierIndustryClassificationDetails
                            {
                                IndustryClassificationId = d.Field<int>("IndustryClassificationID"),
                                IndustryClassification = d.Field<string>("IndustryClassification"),
                                ParentIndustryClassificationId = d.Field<int?>("ParentIndustryClassificationID"),
                                PercentageRanking = d.Field<decimal?>("PercentageRanking"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndustryClassificationDetails.GetSupplierIndustryClassificationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        public SupplierIndustryClassificationListResponseV2 GetIndustryClassificationBySupplierNumberV2(string SupplierNumber)
        {
           SupplierIndustryClassificationListResponseV2 list =new SupplierIndustryClassificationListResponseV2();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndustryClassificationBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                 
                });

                if (dt.Rows.Count > 0)
                {
                    list.supplierIndustryClassificationListResponseV2 = (from d in dt.AsEnumerable()
                                                                         select new SupplierIndustryClassificationResponseV2
                                                                         {
                                                                            IndustryClassificationCode = d.Field<string>("Code"),
                                                                            PercentageRanking = d.Field<decimal>("PercentageRanking"),
                                                                            CoreIndustryIndicator = d.Field<bool>("CoreIndustryIndicator"),
                                                                          }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndustryClassificationDetails.GetIndustryClassificationBySupplierNumberV2");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        #endregion
    }
}
