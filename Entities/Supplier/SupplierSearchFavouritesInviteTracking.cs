using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierSearchFavouritesInviteTracking : EntityBase
    {
        #region Properties

        public Guid SupplierSearchFavouritesInviteTrackingID { get; set; }
        public int FromMasterSupplierIdentificationID { get; set; }
        public int ToMasterSupplierIdentificationID { get; set; }
        public int ToMasterContactID { get; set; }
        public int FromMasterContactID { get; set; }
        public string TenderReferenceNumber { get; set; }
        public DateTime LastSendDate { get; set; }

        #endregion

        #region Get Methods

        public bool CheckSupplierAlreadyNotified()
        {
            bool returnValue = false;

            try
            {
                sqlManager.ExcecuteNonQuery("CheckSupplierSearchFavouritesInviteTrackingNotified", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("ToMasterSupplierIdentificationID", SqlDbType.Int, ToMasterSupplierIdentificationID),
                    SQL.SQLParameter("TenderReferenceNumber", SqlDbType.VarChar, TenderReferenceNumber),
                    SQL.SQLParameter("ConfigBuild", SqlDbType.VarChar, ConfigurationManager.AppSettings["ConfigBuild"]),
                    SQL.SQLParameter("CommsSent", SqlDbType.Bit, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["CommsSent"].Value != DBNull.Value)
                    {
                        returnValue = (bool)sqlManager.CurrentCommand.Parameters["CommsSent"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavouritesInviteTracking.CheckSupplierAlreadyNotified");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return returnValue;
        }

        #endregion

        #region Add Update Methods

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierSearchFavouritesInviteTracking", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSearchFavouritesInviteTrackingID", SqlDbType.UniqueIdentifier, SupplierSearchFavouritesInviteTrackingID),
                    SQL.SQLParameter("FromMasterSupplierIdentificationID", SqlDbType.Int, FromMasterSupplierIdentificationID),
                    SQL.SQLParameter("ToMasterSupplierIdentificationID", SqlDbType.Int, ToMasterSupplierIdentificationID),
                    SQL.SQLParameter("ToMasterContactID", SqlDbType.Int, ToMasterContactID),
                    SQL.SQLParameter("FromMasterContactID", SqlDbType.Int, FromMasterContactID),
                    SQL.SQLParameter("TenderReferenceNumber", SqlDbType.VarChar, TenderReferenceNumber),
                    SQL.SQLParameter("LastSendDate", SqlDbType.DateTime, LastSendDate),
                    SQL.SQLParameter("SupplierSearchFavouritesInviteTrackingIDOut", SqlDbType.UniqueIdentifier, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SupplierSearchFavouritesInviteTrackingIDOut"].Value != DBNull.Value)
                    {
                        SupplierSearchFavouritesInviteTrackingID = (Guid)sqlManager.CurrentCommand.Parameters["SupplierSearchFavouritesInviteTrackingIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavouritesInviteTracking.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
