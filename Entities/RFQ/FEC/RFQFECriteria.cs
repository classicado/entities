using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQFECriteria : EntityBase
    {
        #region Properties

        public int RFQFECriteriaID { get; set; }
        public int RFQID { get; set; }
        public string CriteriaDescription { get; set; }
        public int Weight { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditedUserID { get; set; }
        public DateTime EditedDate { get; set; }
        public bool Deleted { get; set; }
        public string CreatedByUserEmail { get; set; }
        public string EditedByUserEmail { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }

        #endregion


        public RFQFECriteria()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null); 
        }


        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQFECriteria
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaID", SqlDbType.Int, RFQFECriteriaID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQFECriteriaID = dt.GetDataCellValue(0, "RFQFECriteriaID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    CriteriaDescription = dt.GetDataCellValue(0, "CriteriaDescription");
                    Weight = dt.GetDataCellValue(0, "Weight").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditedUserID = dt.GetDataCellValue(0, "EditedUserID").ToInt32();
                    EditedDate = dt.GetDataCellValue(0, "EditedDate").ToDateTime();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteria.SelectRFQFECriteriaDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQFECriteria for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQFECriteria> GetListSearch(string searchValue)
        {
            List<RFQFECriteria> list = new List<RFQFECriteria>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQFECriteriaListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQFECriteria
                            {
                                RFQFECriteriaID = d.Field<int>("RFQFECriteriaID"),
                                RFQID = d.Field<int>("RFQID"),
                                CriteriaDescription = d.Field<string>("CriteriaDescription"),
                                Weight = d.Field<int>("Weight"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQFECriteria>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteria.SelectRFQFECriteriaListSearch");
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
        /// Inserts or updates the specified RFQFECriteria
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQFECriteria", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQFECriteriaID", SqlDbType.Int, RFQFECriteriaID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("CriteriaDescription", SqlDbType.VarChar, CriteriaDescription),
                    SQL.SQLParameter("Weight", SqlDbType.Int, Weight),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQFECriteriaIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQFECriteriaIDOut"].Value != DBNull.Value)
                        {
                            RFQFECriteriaID = (int)sqlManager.CurrentCommand.Parameters["RFQFECriteriaIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteria.InsertUpdateRFQFECriteria");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQFECriteria
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQFECriteria", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQFECriteriaID", SqlDbType.Int, RFQFECriteriaID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQFECriteria.DeleteRFQFECriteria");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}