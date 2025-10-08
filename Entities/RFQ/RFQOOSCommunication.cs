using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;


namespace CentralSupplierDatabase.Entities
{
    public class RFQOOSCommunication : EntityBase
    {
        #region Properties

        public int RFQOOSCommunicationID { get; set; }
        public int RFQID { get; set; }
        public string Description { get; set; }
        public int CreatedUserID { get; set; }
        public int EditedUserID { get; set; }
        public string CreatedByUserEmail { get; set; }
        public DateTime CreatedDate { get; set; }
        public string EditedByUserEmail { get; set; }
        public DateTime EditedDate { get; set; }
        public string DeletedByUserEmail { get; set; }
        public DateTime DeletedDate { get; set; }
        public bool IsDeleted { get; set; }

        #endregion

        #region Select Methods
        public RFQOOSCommunication()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
        }
        /// <summary>
        /// Selects the details for the specifiedRFQOOSCommunication
        /// </summary>
        /// <returns></returns>
        public List<RFQOOSCommunication> GetDetails()
        {
            List<RFQOOSCommunication> list = new List<RFQOOSCommunication>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQOOSCommunicationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID)
                    
                });
                           

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQOOSCommunication
                            {
                                RFQOOSCommunicationID = d.Field<int>("RFQOOSCommunicationID"),
                                RFQID = d.Field<int>("RFQID"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),

                            }).ToList<RFQOOSCommunication>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQOOSCommunication.SelectRFQOOSCommunicationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        /// <summary>
        /// Selects a list of all RFQOOSCommunication for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQOOSCommunication> GetListSearch(string searchValue)
        {
            List<RFQOOSCommunication> list = new List<RFQOOSCommunication>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQOOSCommunicationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQOOSCommunication
                            {
                                RFQOOSCommunicationID = d.Field<int>("RFQOOSCommunicationID"),
                                RFQID = d.Field<int>("RFQID"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditedUserID = d.Field<int>("EditedUserID"),
                                CreatedByUserEmail = d.Field<string>("CreatedByUserEmail"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditedByUserEmail = d.Field<string>("EditedByUserEmail"),
                                EditedDate = d.Field<DateTime>("EditedDate"),
                                DeletedByUserEmail = d.Field<string>("DeletedByUserEmail"),
                                DeletedDate = d.Field<DateTime>("DeletedDate"),
                                IsDeleted = d.Field<bool>("IsDeleted"),
                                
                            }).ToList<RFQOOSCommunication>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQOOSCommunication.SelectRFQOOSCommunicationListSearch");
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
        /// Inserts or updates the specified RFQOOSCommunication
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQOOSCommunication", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQOOSCommunicationID", SqlDbType.Int, RFQOOSCommunicationID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditedUserID", SqlDbType.Int, EditedUserID),
                    SQL.SQLParameter("CreatedByUserEmail", SqlDbType.VarChar, CreatedByUserEmail),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditedByUserEmail", SqlDbType.VarChar, EditedByUserEmail),
                    SQL.SQLParameter("EditedDate", SqlDbType.DateTime, EditedDate),
                    SQL.SQLParameter("DeletedByUserEmail", SqlDbType.VarChar, DeletedByUserEmail),
                    SQL.SQLParameter("DeletedDate", SqlDbType.DateTime, DeletedDate),
                    SQL.SQLParameter("IsDeleted", SqlDbType.Bit, IsDeleted),
                    SQL.SQLParameter("RFQOOSCommunicationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQOOSCommunicationIDOut"].Value != DBNull.Value)
                        {
                            RFQOOSCommunicationID = (int)sqlManager.CurrentCommand.Parameters["RFQOOSCommunicationIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQOOSCommunication.InsertUpdateRFQOOSCommunication");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQOOSCommunication
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQOOSCommunication", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQOOSCommunicationID", SqlDbType.Int, RFQOOSCommunicationID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQOOSCommunication.DeleteRFQOOSCommunication");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}