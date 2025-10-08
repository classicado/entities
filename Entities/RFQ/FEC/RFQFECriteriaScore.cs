using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFECriteriaScore : EntityBase
    {

        public RFQFECriteriaScore()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
        }

        #region Properties

        public int RFQFECriteriaScoreID { get; set; }
        public int RFQID { get; set; }
        public string Description { get; set; }
        public int Value { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditedDate { get; set; }
        public int CreatedUserID { get; set; }
        public int EditedUserID { get; set; }
        public int RFQFECriteriaID { get; set; }
        public bool Deleted { get; set; }
        public string CreatedByUserEmail { get; set; }
        public string EditedByUserEmail { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFECriteriaScore
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaScoreDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaScoreID", SqlDbType.Int, RFQFECriteriaScoreID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFECriteriaScoreID = dt.GetDataCellValue(0, "RFQFECriteriaScoreID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    Value = dt.GetDataCellValue(0, "Value").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    RFQFECriteriaID = dt.GetDataCellValue(0, "RFQFECriteriaID").ToInt32();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CreatedByUserEmail = dt.GetDataCellValue(0, "CreatedByUserEmail");
                    EditedByUserEmail = dt.GetDataCellValue(0, "EditedByUserEmail");
                    DeletedByUserEmail = dt.GetDataCellValue(0, "DeletedByUserEmail");
                    DeletedDate = dt.GetDataCellValue(0, "DeletedDate").ToDateTime();
                    IsDeleted = dt.GetDataCellValue(0, "IsDeleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaScore.SelectRFQFECriteriaScoreDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFECriteriaScore for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFECriteriaScore> GetListSearch(string searchValue)
        {
            List<RFQFECriteriaScore> list = new List<RFQFECriteriaScore>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaScoreListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFECriteriaScore
                            {
                                RFQFECriteriaScoreID = d.Field<int>("RFQFECriteriaScoreID"),
                                RFQID = d.Field<int>("RFQID"),
                                Description = d.Field<string>("Description"),
                                Value = d.Field<int>("Value"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                RFQFECriteriaID = d.Field<int>("RFQFECriteriaID"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQFECriteriaScore>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaScore.SelectRFQFECriteriaScoreListSearch");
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
        /// Inserts or updates the specified RFQFECriteriaScore
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFECriteriaScore", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFECriteriaScoreID", SqlDbType.Int, RFQFECriteriaScoreID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("Value", SqlDbType.Int, Value),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("RFQFECriteriaID", SqlDbType.Int, RFQFECriteriaID),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQFECriteriaScoreIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFECriteriaScoreIDOut"].Value != DBNull.Value)
                        {
                            RFQFECriteriaScoreID = (int)sqlManager.CurrentCommand.Parameters["RFQFECriteriaScoreIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaScore.InsertUpdateRFQFECriteriaScore");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFECriteriaScore
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFECriteriaScore", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaScoreID", SqlDbType.Int, RFQFECriteriaScoreID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteriaScore.DeleteRFQFECriteriaScore");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}