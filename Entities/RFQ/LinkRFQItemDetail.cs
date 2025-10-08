using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRFQItemDetail : EntityBase
    {
        #region Properties

        public int LinkRFQItemDetailId { get; set; }
        public int CommodityId { get; set; }
        public int RFQItemDetailId { get; set; }
        public int UnitMeasureId { get; set; }
        public Decimal Quantity { get; set; }
        public Guid CSDRFQCode { get; set; }
        public int CreatedBy { get; set; }
        public int EditedBy { get; set; }
        public bool Deleted { get; set; }
        public string CommodityClassCode { get; set; }
        public Decimal RFQItemDetailUnitPrice { get; set; }
        public int RFQID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRFQItemDetail
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQItemDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQItemDetailId", SqlDbType.Int, LinkRFQItemDetailId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    LinkRFQItemDetailId = dt.GetDataCellValue(0, "LinkRFQItemDetailId").ToInt32();
                    CommodityId = dt.GetDataCellValue(0, "CommodityId").ToInt32();
                    RFQItemDetailId = dt.GetDataCellValue(0, "RFQItemDetailId").ToInt32();
                    UnitMeasureId = dt.GetDataCellValue(0, "UnitMeasureId").ToInt32();
                    Quantity = Convert.ToDecimal(dt.GetDataCellValue(0, "Quantity"));
                    CSDRFQCode = Guid.Parse(dt.GetDataCellValue(0, "CSDRFQCode"));
                    CreatedBy = dt.GetDataCellValue(0, "CreatedBy").ToInt32();
                    EditedBy = dt.GetDataCellValue(0, "EditedBy").ToInt32();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    CommodityClassCode = dt.GetDataCellValue(0, "CommodityClassCode");
                    RFQItemDetailUnitPrice = Convert.ToDecimal(dt.GetDataCellValue(0, "RFQItemDetailUnitPrice"));
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQItemDetail.SelectLinkRFQItemDetailDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRFQItemDetail for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRFQItemDetail> GetListSearch(string searchValue)
        {
            List<LinkRFQItemDetail> list = new List<LinkRFQItemDetail>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRFQItemDetailListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRFQItemDetail
                            {
                                LinkRFQItemDetailId = d.Field<int>("LinkRFQItemDetailId"),
                                CommodityId = d.Field<int>("CommodityId"),
                                RFQItemDetailId = d.Field<int>("RFQItemDetailId"),
                                UnitMeasureId = d.Field<int>("UnitMeasureId"),
                                Quantity = d.Field<Decimal>("Quantity"),
                                CSDRFQCode = d.Field<Guid>("CSDRFQCode"),
                                CreatedBy = d.Field<int>("CreatedBy"),
                                EditedBy = d.Field<int>("EditedBy"),
                                Deleted = d.Field<bool>("Deleted"),
                                CommodityClassCode = d.Field<string>("CommodityClassCode"),
                                RFQItemDetailUnitPrice = d.Field<Decimal>("RFQItemDetailUnitPrice"),
                                RFQID = d.Field<int>("RFQID"),
                                
                            }).ToList<LinkRFQItemDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQItemDetail.SelectLinkRFQItemDetailListSearch");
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
        /// Inserts or updates the specified LinkRFQItemDetail
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRFQItemDetailId", SqlDbType.Int, LinkRFQItemDetailId),
                    SQL.SQLParameter("CommodityId", SqlDbType.Int, CommodityId),
                    SQL.SQLParameter("RFQItemDetailId", SqlDbType.Int, RFQItemDetailId),
                    SQL.SQLParameter("UnitMeasureId", SqlDbType.Int, UnitMeasureId),
                    SQL.SQLParameter("Quantity", SqlDbType.Decimal, Quantity),
                    SQL.SQLParameter("CSDRFQCode", SqlDbType.UniqueIdentifier, CSDRFQCode),
                    SQL.SQLParameter("CreatedBy", SqlDbType.Int, CreatedBy),
                    SQL.SQLParameter("EditedBy", SqlDbType.Int, EditedBy),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("CommodityClassCode", SqlDbType.VarChar, CommodityClassCode),
                    SQL.SQLParameter("RFQItemDetailUnitPrice", SqlDbType.Decimal, RFQItemDetailUnitPrice),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("LinkRFQItemDetailIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["LinkRFQItemDetailIdOut"].Value != DBNull.Value)
                        {
                            LinkRFQItemDetailId = (int)sqlManager.CurrentCommand.Parameters["LinkRFQItemDetailIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQItemDetail.InsertUpdateLinkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRFQItemDetail
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRFQItemDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRFQItemDetailId", SqlDbType.Int, LinkRFQItemDetailId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRFQItemDetail.DeleteLinkRFQItemDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}