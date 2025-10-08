using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public partial class MDSystemNewsCategories : EntityBase
    {
        #region Properties

        public int Count { get; set; }

        #endregion

        #region Select Methods

        public List<MDSystemNewsCategories> GetSystemNewsCategoryCounts(int userID)
        {
            List<MDSystemNewsCategories> list = new List<MDSystemNewsCategories>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemNewsCategoryCounts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID)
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
                                Count = d.Field<int>("Count"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSystemNewsCategories.GetSystemNewsCategoryCounts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}
