using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQGoals : EntityBase
    {
        #region Properties

        public int GoalID { get; set; }
        public int RFQID { get; set; }
        public int Points { get; set; }
        public string Description { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }
        public bool Deleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQGoals
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQGoalsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GoalID", SqlDbType.Int, GoalID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    GoalID = dt.GetDataCellValue(0, "GoalID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    Points = dt.GetDataCellValue(0, "Points").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQGoals.SelectRFQGoalsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQGoals for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQGoals> GetListSearch(string searchValue)
        {
            List<RFQGoals> list = new List<RFQGoals>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQGoalsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQGoals
                            {
                                GoalID = d.Field<int>("GoalID"),
                                RFQID = d.Field<int>("RFQID"),
                                Points = d.Field<int>("Points"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<RFQGoals>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQGoals.SelectRFQGoalsListSearch");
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
        /// Inserts or updates the specified RFQGoals
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQGoals", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GoalID", SqlDbType.Int, GoalID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("Points", SqlDbType.Int, Points),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("GoalIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["GoalIDOut"].Value != DBNull.Value)
                        {
                            GoalID = (int)sqlManager.CurrentCommand.Parameters["GoalIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQGoals.InsertUpdateRFQGoals");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQGoals
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQGoals", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GoalID", SqlDbType.Int, GoalID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQGoals.DeleteRFQGoals");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}