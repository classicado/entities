using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQComment : EntityBase
    {
        #region Properties

        public int RFQCommentID { get; set; }
        public int CreatedUserId { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsActive { get; set; }
        public bool Deleted { get; set; }
        public string Comment { get; set; }
        public Guid CSDRFQCode { get; set; }
        public int RFQID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQComment
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommentDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQCommentID", SqlDbType.Int, RFQCommentID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQCommentID = dt.GetDataCellValue(0, "RFQCommentID").ToInt32();
                    CreatedUserId = dt.GetDataCellValue(0, "CreatedUserId").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    Comment = dt.GetDataCellValue(0, "Comment");
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQComment.SelectRFQCommentDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQComment for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQComment> GetListSearch(string searchValue)
        {
            List<RFQComment> list = new List<RFQComment>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQCommentListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQComment
                            {
                                RFQCommentID = d.Field<int>("RFQCommentID"),
                                CreatedUserId = d.Field<int>("CreatedUserId"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                Deleted = d.Field<bool>("Deleted"),
                                Comment = d.Field<string>("Comment"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                RFQID = d.Field<int>("RFQID"),
                                
                            }).ToList<RFQComment>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQComment.SelectRFQCommentListSearch");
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
        /// Inserts or updates the specified RFQComment
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQComment", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQCommentID", SqlDbType.Int, RFQCommentID),
                    SQL.SQLParameter("CreatedUserId", SqlDbType.Int, CreatedUserId),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("Comment", SqlDbType.Text, Comment),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("RFQCommentIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQCommentIDOut"].Value != DBNull.Value)
                        {
                            RFQCommentID = (int)sqlManager.CurrentCommand.Parameters["RFQCommentIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQComment.InsertUpdateRFQComment");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQComment
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQComment", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQCommentID", SqlDbType.Int, RFQCommentID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQComment.DeleteRFQComment");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}