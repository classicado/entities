using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class UserSupplierLimit : EntityBase
    {
        #region Properties

        public int? UserSupplierLimitID { get; set; }
        public int UserID { get; set; }
        public string SupplierIDNumber { get; set; }
        public int FinalActiveSupplierLimit { get; set; }
        public int FinalInactiveSupplierLimit { get; set; }
        public bool IsSubmit { get; set; }

        public int TotalActiveSupplierCount { get; set; }
        public int TotalInactiveSupplierCount { get; set; }

        public int CreatedUserID { get; set; }

        public string TFSNumber { get; set; }
        #endregion

        #region Select Methods

        public bool UserSupplierLimitCheck()
        {
            bool canAddSupplierOut = false;

            try
            {
                //if IsSubmit=1 it means this function is called to submit a supplier record, hense GetUserSupplierCount will do a count of active suppliers.
                //if IsSubmit=0 it means this function is called to delete a supplier record, hense GetUserSupplierCount will do a count of inactive suppliers.
                    sqlManager.ExcecuteNonQuery("CheckUserSupplierCount", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("IsActiveSupplier", SqlDbType.VarChar, IsSubmit),
                    SQL.SQLParameter("SupplierIDNumber", SqlDbType.VarChar, SupplierIDNumber),
                    SQL.SQLParameter("ConfigBuild", SqlDbType.VarChar, System.Configuration.ConfigurationManager.AppSettings["ConfigBuild"]),
                    SQL.SQLParameter("CanAddSupplierOut", SqlDbType.Bit,4,ParameterDirection.Output)
                });

                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["CanAddSupplierOut"].Value != DBNull.Value)
                    {
                        canAddSupplierOut = (bool)sqlManager.CurrentCommand.Parameters["CanAddSupplierOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserSupplierLimit.UserSupplierLimitCheck");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return canAddSupplierOut;
        }


        public void GetUserSupplierLimit()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserSupplierLimit", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("ConfigBuild", SqlDbType.VarChar, System.Configuration.ConfigurationManager.AppSettings["ConfigBuild"])
                });

                if (dt.Rows.Count > 0)
                {
                    FinalActiveSupplierLimit  = dt.GetDataCellValue(0, "FinalActiveSupplierLimit").ToInt32();
                    FinalInactiveSupplierLimit = dt.GetDataCellValue(0, "FinalInactiveSupplierLimit").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserSupplierLimit.GetUserSupplierCount");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }



        public bool SetUserSupplierLimit()
        {
            bool success = false;

            try
            {
                //if IsSubmit=1 it means this function is called to submit a supplier record, hense GetUserSupplierCount will do a count of active suppliers.
                //if IsSubmit=0 it means this function is called to delete a supplier record, hense GetUserSupplierCount will do a count of inactive suppliers.
                sqlManager.ExcecuteNonQuery("SetUserSupplierLimit", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("userid", SqlDbType.Int, UserID),
                    SQL.SQLParameter("FinalActiveSupplierLimit", SqlDbType.Int, FinalActiveSupplierLimit),
                    SQL.SQLParameter("FinalInactiveSupplierLimit", SqlDbType.Int, FinalInactiveSupplierLimit),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("TFSNumber",SqlDbType.VarChar,TFSNumber)                    
                });

                success = true;
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserSupplierLimit.SetUserSupplierLimit");
                success = false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return success;
        }

        #endregion
    }
}