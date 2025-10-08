using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkRequestAccreditation : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestAccreditationID { get; set; }
        
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestAccreditation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestAccreditation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.AddUpdateLinkRequestAccreditation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}