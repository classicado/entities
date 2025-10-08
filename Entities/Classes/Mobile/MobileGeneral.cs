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
    public class MobileGeneral: EntityBase
    {
        #region Properties

        public string Input { get; set; }
        public string Output { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Calls the general mobile procedure. Note: Needs to be removed at some point
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MOBGeneral", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MOBInput", SqlDbType.VarChar, Input)
                });

                if (dt.Rows.Count > 0)
                {
                    Output = dt.Rows[0][0].ToString();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MobileGeneral.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
