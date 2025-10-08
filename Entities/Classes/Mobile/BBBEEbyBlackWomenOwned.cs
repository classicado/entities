using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Classes.Mobile
{
    public class BBBEEbyBlackWomenOwned : EntityBase
    {
        #region Properties
        public string Demographics { get; set; }
        public  int Numbers { get; set; }
        #endregion

        #region Select Methods
        public List<BBBEEbyBlackWomenOwned> GetBBBEEBlackWomenOwnedList()
        {
            List<BBBEEbyBlackWomenOwned> BBBBlackWomenList = new List<BBBEEbyBlackWomenOwned>();
            
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetBBBEEbyBlackWomenOwned", CommandType.StoredProcedure, new List<SqlParameter>() {});
                
               if(dt.Rows.Count > 0)
                {
                    BBBBlackWomenList = (from w in dt.AsEnumerable()
                                         select new BBBEEbyBlackWomenOwned
                                         {
                                             Demographics = w.Field<string>("Demographics"),
                                             Numbers = w.Field<int>("Numbers"),
                                         }).ToList<BBBEEbyBlackWomenOwned>();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEbyBlackWomenOwned.GetBBBEEBlackWomenOwnedList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return BBBBlackWomenList;
        }
        #endregion
    }
}