using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class FeedbackDetail : EntityBase
    {
        #region Properties

        public int FeedbackId { get; set; }
        public DateTime CreateDate { get; set; }
        public string EmailAddress { get; set; }
        public string Source { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string ContactNumber { get; set; }
        public string Description { get; set; }
        public string SupplierNumber { get; set; }
        public int ProvinceID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedFeedback
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetFeedbackDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Id", SqlDbType.Int, FeedbackId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    FeedbackId = dt.GetDataCellValue(0, "Id").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    ContactNumber = dt.GetDataCellValue(0, "ContactNumber");
                    EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                    Source = dt.GetDataCellValue(0, "Source");
                    Description = dt.GetDataCellValue(0, "Description");
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "Entities.Classes.FeedbackDetail.SelectFeedbackDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified FeedbackDetail
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateFeedback", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("FeedbackId", SqlDbType.Int, FeedbackId),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress.ToLower()),
                    SQL.SQLParameter("Source", SqlDbType.VarChar, Source),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("ContactNumber", SqlDbType.VarChar, ContactNumber),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("FeedbackIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["FeedbackIdOut"].Value != DBNull.Value)
                        {
                            FeedbackId = (int)sqlManager.CurrentCommand.Parameters["FeedbackIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "Entities.Classes.FeedbackDetail.InsertFeedback");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified FeedbackDetail
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteFeedback", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Id", SqlDbType.Int, FeedbackId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "Entities.Classes.FeedbackDetail.DeleteFeedback");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}