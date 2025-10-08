using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQItemDetail : EntityBase
    {
        #region Properties

        public int RFQItemDetailId { get; set; }
        public int OoSId { get; set; }
        public string ItemCode { get; set; }
        public string Description { get; set; }
        public bool IsActive { get; set; }
        public int CreateUserId { get; set; }
        public DateTime CreateDate { get; set; }
        public int EditUserId { get; set; }
        public DateTime EditDate { get; set; }
        public bool Deleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQItemDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQItemDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQItemDetailId", SqlDbType.Int, RFQItemDetailId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQItemDetailId = dt.GetDataCellValue(0, "RFQItemDetailId").ToInt32();
                    OoSId = dt.GetDataCellValue(0, "OoSId").ToInt32();
                    ItemCode = dt.GetDataCellValue(0, "ItemCode");
                    Description = dt.GetDataCellValue(0, "Description");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    CreateUserId = dt.GetDataCellValue(0, "CreateUserId").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserId = dt.GetDataCellValue(0, "EditUserId").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQItemDetail.SelectRFQItemDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQItemDetail for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQItemDetail> GetListSearch(string searchValue)
        {
            List<RFQItemDetail> list = new List<RFQItemDetail>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQItemDetailListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQItemDetail
                            {
                                RFQItemDetailId = d.Field<int>("RFQItemDetailId"),
                                OoSId = d.Field<int>("OoSId"),
                                ItemCode = d.Field<string>("ItemCode"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreateUserId = d.Field<int>("CreateUserId"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditUserId = d.Field<int>("EditUserId"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<RFQItemDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQItemDetail.SelectRFQItemDetailListSearch");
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
        /// Inserts or updates the specified RFQItemDetail
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQItemDetailId", SqlDbType.Int, RFQItemDetailId),
                    SQL.SQLParameter("OoSId", SqlDbType.Int, OoSId),
                    SQL.SQLParameter("ItemCode", SqlDbType.VarChar, ItemCode),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CreateUserId", SqlDbType.Int, CreateUserId),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditUserId", SqlDbType.Int, EditUserId),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("RFQItemDetailIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQItemDetailIdOut"].Value != DBNull.Value)
                        {
                            RFQItemDetailId = (int)sqlManager.CurrentCommand.Parameters["RFQItemDetailIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQItemDetail.InsertUpdateRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQItemDetail
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQItemDetailId", SqlDbType.Int, RFQItemDetailId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQItemDetail.DeleteRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}