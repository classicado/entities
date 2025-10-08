using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public partial class MDSystemNewsCategories : EntityBase
    {
        #region Properties

        public int SystemNewsCategoryID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string IconUrl { get; set; }
        public string IconColorCode { get; set; }
        public bool ShowFromAndToDate { get; set; }
        public bool PopulateSystemNotifications { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSystemNewsCategories
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSystemNewsCategoriesDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SystemNewsCategoryID", SqlDbType.Int, SystemNewsCategoryID)

                });

                if (dt.Rows.Count > 0)
                {
                    SystemNewsCategoryID = dt.GetDataCellValue(0, "SystemNewsCategoryID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IconUrl = dt.GetDataCellValue(0, "IconUrl");
                    IconColorCode = dt.GetDataCellValue(0, "IconColorCode");
                    ShowFromAndToDate = dt.GetDataCellValue(0, "ShowFromAndToDate").ToBoolean();
                    PopulateSystemNotifications = dt.GetDataCellValue(0, "PopulateSystemNotifications").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSystemNewsCategories.SelectMDSystemNewsCategoriesDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSystemNewsCategories for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSystemNewsCategories> GetListSearch(string searchValue)
        {
            List<MDSystemNewsCategories> list = new List<MDSystemNewsCategories>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSystemNewsCategoriesListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSystemNewsCategories
                            {
                                SystemNewsCategoryID = d.Field<int>("SystemNewsCategoryID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IconUrl = d.Field<string>("IconUrl"),
                                IconColorCode = d.Field<string>("IconColorCode"),
                                ShowFromAndToDate = d.Field<bool>("ShowFromAndToDate"),
                                PopulateSystemNotifications = d.Field<bool>("PopulateSystemNotifications"),

                            }).ToList<MDSystemNewsCategories>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSystemNewsCategories.SelectMDSystemNewsCategoriesListSearch");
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
        /// Inserts or updates the specified MDSystemNewsCategories
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSystemNewsCategories", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SystemNewsCategoryID", SqlDbType.Int, SystemNewsCategoryID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IconUrl", SqlDbType.VarChar, IconUrl),
                    SQL.SQLParameter("IconColorCode", SqlDbType.VarChar, IconColorCode),
                    SQL.SQLParameter("ShowFromAndToDate", SqlDbType.Bit, ShowFromAndToDate),
                    SQL.SQLParameter("PopulateSystemNotifications", SqlDbType.Bit, PopulateSystemNotifications),
                    SQL.SQLParameter("SystemNewsCategoryIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SystemNewsCategoryIDOut"].Value != DBNull.Value)
                    {
                        SystemNewsCategoryID = (int)sqlManager.CurrentCommand.Parameters["SystemNewsCategoryIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSystemNewsCategories.InsertUpdateMDSystemNewsCategories");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}