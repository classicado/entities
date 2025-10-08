using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkRequestSupplierAccreditation : EntityBase
    {
        #region Properties

        public int RequestSupplierIdentificationID { get; set; }
        public int RequestAccreditationID { get; set; }
        
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestSupplierAccreditation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierAccreditation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierAccreditation.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}