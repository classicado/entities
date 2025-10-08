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
    public class BBBEEbyStatusLevel: EntityBase
    {
        #region Properties
        public string StatusLevel { get; set; }
        public int Numbers { get; set; }
        #endregion

        #region Select Methods
        public List<BBBEEbyStatusLevel> GetBBBEEStatusLevel()
        {
            List<BBBEEbyStatusLevel> BBBEEStatusLevelList = new List<BBBEEbyStatusLevel>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetBBBEEbyStatusLevel", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    BBBEEStatusLevelList = (from d in dt.AsEnumerable()
                                           select new BBBEEbyStatusLevel
                                           {
                                               StatusLevel = d.Field<string>("StatusLevel"),
                                               Numbers = d.Field<int>("Numbers"),
                                           }).ToList<BBBEEbyStatusLevel>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEbyStatusLevel.GetBBBEEStatusLevel");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return BBBEEStatusLevelList;
        }
        #endregion
    }
}
