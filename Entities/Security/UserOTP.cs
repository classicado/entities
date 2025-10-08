using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class UserOTP : EntityBase
    {
        #region Properties

        public int UserID { get; set; }
        public int OTP { get; set; }
        public DateTime OTPCreatedDateTime { get; set; }
        public DateTime OTPExpireDateTime { get; set; }
        public DateTime OTPRenewAfterDateTime { get; set; }
        public int MDOTPTypeID { get; set; }

        public UserOTP()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedUserOTP
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetUserOTPDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MDOTPTypeID", SqlDbType.Int, MDOTPTypeID)
				});

				if (dt.Rows.Count > 0)
				{
					UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
					OTP = dt.GetDataCellValue(0, "OTP").ToInt32();
					OTPCreatedDateTime = dt.GetDataCellValue(0, "OTPCreatedDateTime").ToDateTime();
					OTPExpireDateTime = dt.GetDataCellValue(0, "OTPExpireDateTime").ToDateTime();
                    MDOTPTypeID = dt.GetDataCellValue(0, "MDOTPTypeID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserOTP.GetUserOTPDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified UserOTP
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateUserOTP", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
					SQL.SQLParameter("OTP", SqlDbType.Int, OTP),
					SQL.SQLParameter("OTPCreatedDateTime", SqlDbType.DateTime, OTPCreatedDateTime),
					SQL.SQLParameter("OTPExpireDateTime", SqlDbType.DateTime, OTPExpireDateTime),
                    SQL.SQLParameter("MDOTPTypeID", SqlDbType.Int, MDOTPTypeID),
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserOTP.AddUpdateUserOTP");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}