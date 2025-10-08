using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class LinkRequestAssociation : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestAssociationID { get; set; }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestBankAccount
        /// </summary>
        public void AddUpdateLinkRequestAssociation()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestAssociation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestAssociationID", SqlDbType.Int, RequestAssociationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestBankAccount.AddUpdateLinkRequestAssociation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

    }
}
