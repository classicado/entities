using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierUser : EntityBase
    {
        #region Properties

        public int UserID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public int RoleID { get; set; }
        public bool IsActive { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierUser
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
                else
                {
                    RecordExists = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierUser.SelectLinkRequestSupplierUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierUser
        /// </summary>
        /// <returns></returns>
        public void GetDetailsBySIAndMainUser()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierUserDetailsBySIAndMainUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierUser.SelectLinkRequestSupplierUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestSupplierUser
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddLinkRequestSupplierUser", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierUser.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        public void Delete()
        {
            throw new NotImplementedException();
        }
    }
}
