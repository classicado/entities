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
    public class TotalNumberOfUsers: EntityBase
    {
        #region Properties
        public int Users { get; set; }
        #endregion

        #region
        public int GetTotalUsers()
        {

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGetTotalNumberOfUsers", CommandType.StoredProcedure, new List<SqlParameter>() { });

                if (dt.Rows.Count <= 0) return 0;
                else
                { 
                Users = dt.GetDataCellValue(0, "Users").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.TotalNumberOfUsers.GetTotalUsers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return Users;
        }
        #endregion
    }
}
