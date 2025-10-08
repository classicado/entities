using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkSystemVerification : EntityBase
    {
        #region Properties

        public int SystemVerificationID { get; set; }
        public int SystemSubsetID { get; set; }
        public bool IsRequired { get; set; }
        public bool OnFailContinue { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSubsetVerification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemVerificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemVerificationID", SqlDbType.Int, SystemVerificationID),
					SQL.SQLParameter("SystemSubsetID", SqlDbType.Int, SystemSubsetID)
				});

				if (dt.Rows.Count > 0)
				{
                    SystemVerificationID = dt.GetDataCellValue(0, "SystemVerificationID").ToInt32();
                    SystemSubsetID = dt.GetDataCellValue(0, "SystemSubsetID").ToInt32();
					IsRequired = Convert.ToBoolean(dt.GetDataCellValue(0, "IsRequired"));
					OnFailContinue = Convert.ToBoolean(dt.GetDataCellValue(0, "OnFailContinue"));
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSubsetVerification.GetLinkSystemVerificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSubsetVerification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkSystemVerification> GetListSearch(string searchValue)
        {
            List<LinkSystemVerification> list = new List<LinkSystemVerification>();

			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkSystemVerificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkSystemVerification
							{
                                SystemVerificationID = d.Field<int>("SystemVerificationID"),
                                SystemSubsetID = d.Field<int>("SystemSubsetID"),
								IsRequired = d.Field<bool>("IsRequired"),
								OnFailContinue = d.Field<bool>("OnFailContinue"),
								
							}).ToList<LinkSystemVerification>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSubsetVerification.GetLinkSystemVerificationListSearch");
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
        /// Inserts or updates the specified LinkRequestSubsetVerification
        /// </summary>
        public void AddUpdate()
        {
			try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkSystemVerification", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SystemVerificationID", SqlDbType.Int, SystemVerificationID),
					SQL.SQLParameter("SystemSubsetID", SqlDbType.Int,SystemSubsetID),
					SQL.SQLParameter("IsRequired", SqlDbType.Bit, IsRequired),
					SQL.SQLParameter("OnFailContinue", SqlDbType.Bit, OnFailContinue)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSubsetVerification.AddUpdateLinkSystemVerification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSubsetVerification
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}