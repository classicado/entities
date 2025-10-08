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
    public class BBBEEbyBlackOwned: EntityBase
    {
        #region Properties
        public string BlackOwned { get; set; }
        public int Numbers { get; set; }
        #endregion

        #region Select Methods
        public List<BBBEEbyBlackOwned> GetBBBEEBlackOwnedList()
        {
            List<BBBEEbyBlackOwned> BBBEEBlackOwnedList = new List<BBBEEbyBlackOwned>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetBBBEEbyBlackOwned", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    BBBEEBlackOwnedList = (from d in dt.AsEnumerable()
                               select new BBBEEbyBlackOwned
                               {
                                   BlackOwned = d.Field<string>("BlackOwned"),
                                   Numbers = d.Field<int>("Numbers"),
                               }).ToList<BBBEEbyBlackOwned>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEbyBlackOwned.GetBBBEEBlackOwnedList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return BBBEEBlackOwnedList;
        }
        #endregion
    }
}
