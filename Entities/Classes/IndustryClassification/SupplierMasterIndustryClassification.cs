using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SupplierMasterIndustryClassification : EntityBase
    {
        #region Properties

        public int MasterIndustryClassificationId { get; set; }
        public int RequestSupplierIdentificationId { get; set; }
        public int MasterSupplierIdentificationId { get; set; }
        public int MdIndustryClassificationId { get; set; }
        public decimal? PercentageRanking { get; set; }
        public bool? CoreIndustryIndicator { get; set; }
        public int CreatedUserId { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserId { get; set; }
        public DateTime EditDate { get; set; }
        public int IndustryClassificationId { get; set; }
        public int RequestDetailId { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterIndustryClassification
        /// </summary>
        /// <returns></returns>
        public void SelectMasterIndustryClassificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterIndustryClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterIndustryClassificationID", SqlDbType.Int, MasterIndustryClassificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    MasterIndustryClassificationId = dt.GetDataCellValue(0, "MasterIndustryClassificationID").ToInt32();
                    MasterSupplierIdentificationId = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MdIndustryClassificationId = dt.GetDataCellValue(0, "MDIndustryClassificationID").ToInt32();
                    PercentageRanking = dt.GetDataCellValue(0, "PercentageRanking").ToInt32();
                    CoreIndustryIndicator = dt.GetDataCellValue(0, "CoreIndustryIndicator").ToBoolean();
                    CreatedUserId = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserId = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierMasterIndustryClassification.SelectMasterIndustryClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterIndustryClassification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SupplierMasterIndustryClassification> GetIndustryClassificationOverviewList()
        {
            List<SupplierMasterIndustryClassification> list = new List<SupplierMasterIndustryClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndustryClassicficationOverviewList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationId", SqlDbType.Int, RequestSupplierIdentificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationId", SqlDbType.Int, MasterSupplierIdentificationId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierMasterIndustryClassification
                            {
                                IndustryClassificationId = d.Field<int>("IndustryClassificationId"),
                                PercentageRanking = d.Field<decimal>("PercentageRanking"),
                                CoreIndustryIndicator = d.Field<bool>("CoreIndustryIndicator"),
                                RequestDetailId = d.Field<int>("RequestDetailID"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierMasterIndustryClassification.SelectMasterIndustryClassificationListSearch");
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
        /// Inserts or updates the specified MasterIndustryClassification
        /// </summary>
        public void AddUpdateMasterIndustryClassification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterIndustryClassification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterIndustryClassificationID", SqlDbType.Int, MasterIndustryClassificationId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId),
                    SQL.SQLParameter("MDIndustryClassificationID", SqlDbType.Int, MdIndustryClassificationId),
                    SQL.SQLParameter("PercentageRanking", SqlDbType.Decimal, Convert.ToDecimal(PercentageRanking)),
                    SQL.SQLParameter("CoreIndustryIndicator", SqlDbType.Bit, CoreIndustryIndicator),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserId),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserId),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterIndustryClassificationIDOut", SqlDbType.Int, 16, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterIndustryClassificationIDOut"].Value != DBNull.Value)
                    {
                        MasterIndustryClassificationId = (int)sqlManager.CurrentCommand.Parameters["MasterIndustryClassificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierMasterIndustryClassification.InsertUpdateMasterIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterIndustryClassification
        /// </summary>
        public void DeleteMasterIndustryClassification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterIndustryClassification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierMasterIndustryClassification.DeleteMasterIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}