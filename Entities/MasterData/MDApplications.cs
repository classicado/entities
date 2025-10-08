using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDApplications : EntityBase
    {
        #region Properties

        public int MDApplicationsId { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool Active { get; set; }
        public DateTime DateCreated { get; set; }
        public Guid MDApplicationCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified MDGender
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDApplicationByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.UniqueIdentifier, MDApplicationCode)

                });

                if (dt.Rows.Count > 0)
                {
                    Code = dt.GetDataCellValue(0, "Code");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDApplications.GetMDApplicationByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
