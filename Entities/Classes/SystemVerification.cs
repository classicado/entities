using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SystemVerification : EntityBase
    {
        #region Properties

        public int SystemVerificationID { get; set; }
        public string Name { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestVerification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemVerificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemVerificationID", SqlDbType.Int, SystemVerificationID)
				});

				if (dt.Rows.Count > 0)
				{
                    SystemVerificationID = dt.GetDataCellValue(0, "SystemVerificationID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestVerification.GetSystemVerificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestVerification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemVerification> GetListSearch(string searchValue)
        {
            List<SystemVerification> list = new List<SystemVerification>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemVerificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new SystemVerification
							{
								SystemVerificationID = d.Field<int>("SystemVerificationID"),
								Name = d.Field<string>("Name"),
								
							}).ToList<SystemVerification>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestVerification.GetSystemVerificationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestVerification
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateSystemVerification", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SystemVerificationID", SqlDbType.Int, SystemVerificationID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("SystemVerificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
                    if (sqlManager.CurrentCommand.Parameters["SystemVerificationIDOut"].Value != DBNull.Value)
					{
                        SystemVerificationID = (int)sqlManager.CurrentCommand.Parameters["SystemVerificationIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestVerification.AddUpdateSystemVerification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestVerification
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}