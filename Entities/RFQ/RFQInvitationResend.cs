using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQInvitationResend : EntityBase
    {
        #region Properties

        public int RFQInvitationResendID { get; set; }
        public int LinkSupplierRFQID { get; set; }
        public int MasterContactID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQInvitationResend
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQInvitationResendDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQInvitationResendID", SqlDbType.Int, RFQInvitationResendID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQInvitationResendID = dt.GetDataCellValue(0, "RFQInvitationResendID").ToInt32();
                    LinkSupplierRFQID = dt.GetDataCellValue(0, "LinkSupplierRFQID").ToInt32();
                    MasterContactID = dt.GetDataCellValue(0, "MasterContactID").ToInt32();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQInvitationResend.SelectRFQInvitationResendDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQInvitationResend for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQInvitationResend> GetListSearch(string searchValue)
        {
            List<RFQInvitationResend> list = new List<RFQInvitationResend>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQInvitationResendListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQInvitationResend
                            {
                                RFQInvitationResendID = d.Field<int>("RFQInvitationResendID"),
                                LinkSupplierRFQID = d.Field<int>("LinkSupplierRFQID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                
                            }).ToList<RFQInvitationResend>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQInvitationResend.SelectRFQInvitationResendListSearch");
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
        /// Inserts or updates the specified RFQInvitationResend
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQInvitationResend", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQInvitationResendID", SqlDbType.Int, RFQInvitationResendID),
                    SQL.SQLParameter("LinkSupplierRFQID", SqlDbType.Int, LinkSupplierRFQID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("RFQInvitationResendIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQInvitationResendIDOut"].Value != DBNull.Value)
                        {
                            RFQInvitationResendID = (int)sqlManager.CurrentCommand.Parameters["RFQInvitationResendIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQInvitationResend.InsertUpdateRFQInvitationResend");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQInvitationResend
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQInvitationResend", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQInvitationResendID", SqlDbType.Int, RFQInvitationResendID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQInvitationResend.DeleteRFQInvitationResend");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}