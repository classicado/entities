using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRFQInvitationRecipient : EntityBase
    {
        #region Properties

        public int LinkRFQInvitationRecipientID { get; set; }
        public int RFQID { get; set; }
        public int MasterContactID { get; set; }
        public DateTime EditDate { get; set; }
        public string SupplierNumber { get; set; }
        public bool UnInvited { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRFQInvitationRecipient
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQInvitationRecipientDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQInvitationRecipientID", SqlDbType.Int, LinkRFQInvitationRecipientID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LinkRFQInvitationRecipientID = dt.GetDataCellValue(0, "LinkRFQInvitationRecipientID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    MasterContactID = dt.GetDataCellValue(0, "MasterContactID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    UnInvited = dt.GetDataCellValue(0, "UnInvited").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQInvitationRecipient.SelectLinkRFQInvitationRecipientDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRFQInvitationRecipient for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRFQInvitationRecipient> GetListSearch(string searchValue)
        {
            List<LinkRFQInvitationRecipient> list = new List<LinkRFQInvitationRecipient>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQInvitationRecipientListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQInvitationRecipient
                            {
                                LinkRFQInvitationRecipientID = d.Field<int>("LinkRFQInvitationRecipientID"),
                                RFQID = d.Field<int>("RFQID"),
                                MasterContactID = d.Field<int>("MasterContactID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                UnInvited = d.Field<bool>("UnInvited"),
                                
                            }).ToList<LinkRFQInvitationRecipient>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQInvitationRecipient.SelectLinkRFQInvitationRecipientListSearch");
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
        /// Inserts or updates the specified LinkRFQInvitationRecipient
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRFQInvitationRecipient", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRFQInvitationRecipientID", SqlDbType.Int, LinkRFQInvitationRecipientID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("MasterContactID", SqlDbType.Int, MasterContactID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("UnInvited", SqlDbType.Bit, UnInvited),
                    SQL.SQLParameter("LinkRFQInvitationRecipientIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LinkRFQInvitationRecipientIDOut"].Value != DBNull.Value)
                        {
                            LinkRFQInvitationRecipientID = (int)sqlManager.CurrentCommand.Parameters["LinkRFQInvitationRecipientIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQInvitationRecipient.InsertUpdateLinkRFQInvitationRecipient");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRFQInvitationRecipient
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRFQInvitationRecipient", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQInvitationRecipientID", SqlDbType.Int, LinkRFQInvitationRecipientID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQInvitationRecipient.DeleteLinkRFQInvitationRecipient");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}