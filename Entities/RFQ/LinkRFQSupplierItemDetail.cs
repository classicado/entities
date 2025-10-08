using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRFQSupplierItemDetail : EntityBase
    {
        #region Properties

        public int LinkRFQSupplierItemDetailID { get; set; }
        public int LinkRFQItemDetailID { get; set; }
        public int RFQID { get; set; }
        public string SupplierNumber { get; set; }
        public Decimal ItemDetailUnitPrice { get; set; }
        public int MDRFQItemDetailQuotationStatusID { get; set; }
        public int CreateUserID { get; set; }
        public DateTime CreateDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsActive { get; set; }
        public bool Deleted { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRFQSupplierItemDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQSupplierItemDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQSupplierItemDetailID", SqlDbType.Int, LinkRFQSupplierItemDetailID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LinkRFQSupplierItemDetailID = dt.GetDataCellValue(0, "LinkRFQSupplierItemDetailID").ToInt32();
                    LinkRFQItemDetailID = dt.GetDataCellValue(0, "LinkRFQItemDetailID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    ItemDetailUnitPrice = Convert.ToDecimal(dt.GetDataCellValue(0, "ItemDetailUnitPrice"));
                    MDRFQItemDetailQuotationStatusID = dt.GetDataCellValue(0, "MDRFQItemDetailQuotationStatusID").ToInt32();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQSupplierItemDetail.SelectLinkRFQSupplierItemDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRFQSupplierItemDetail for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRFQSupplierItemDetail> GetListSearch(string searchValue)
        {
            List<LinkRFQSupplierItemDetail> list = new List<LinkRFQSupplierItemDetail>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQSupplierItemDetailListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQSupplierItemDetail
                            {
                                LinkRFQSupplierItemDetailID = d.Field<int>("LinkRFQSupplierItemDetailID"),
                                LinkRFQItemDetailID = d.Field<int>("LinkRFQItemDetailID"),
                                RFQID = d.Field<int>("RFQID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                ItemDetailUnitPrice = d.Field<Decimal>("ItemDetailUnitPrice"),
                                MDRFQItemDetailQuotationStatusID = d.Field<int>("MDRFQItemDetailQuotationStatusID"),
                                CreateUserID = d.Field<int>("CreateUserID"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                Deleted = d.Field<bool>("Deleted"),
                                
                            }).ToList<LinkRFQSupplierItemDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQSupplierItemDetail.SelectLinkRFQSupplierItemDetailListSearch");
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
        /// Inserts or updates the specified LinkRFQSupplierItemDetail
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRFQSupplierItemDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRFQSupplierItemDetailID", SqlDbType.Int, LinkRFQSupplierItemDetailID),
                    SQL.SQLParameter("LinkRFQItemDetailID", SqlDbType.Int, LinkRFQItemDetailID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("ItemDetailUnitPrice", SqlDbType.Decimal, ItemDetailUnitPrice),
                    SQL.SQLParameter("MDRFQItemDetailQuotationStatusID", SqlDbType.Int, MDRFQItemDetailQuotationStatusID),
                    SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreateUserID),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("LinkRFQSupplierItemDetailIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LinkRFQSupplierItemDetailIDOut"].Value != DBNull.Value)
                        {
                            LinkRFQSupplierItemDetailID = (int)sqlManager.CurrentCommand.Parameters["LinkRFQSupplierItemDetailIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQSupplierItemDetail.InsertUpdateLinkRFQSupplierItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRFQSupplierItemDetail
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRFQSupplierItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQSupplierItemDetailID", SqlDbType.Int, LinkRFQSupplierItemDetailID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQSupplierItemDetail.DeleteLinkRFQSupplierItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}