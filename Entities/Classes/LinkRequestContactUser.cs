using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestContactUser : EntityBase
    {
        #region Properties

        public int RequestContactID { get; set; }
        public int UserID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestContactUser
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestContactUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
					UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContactUser.GetLinkRequestContactUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestContactUser for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestContactUser> GetListSearch(string searchValue)
        {
            List<LinkRequestContactUser> list = new List<LinkRequestContactUser>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestContactUserListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestContactUser
							{
								RequestContactID = d.Field<int>("RequestContactID"),
								UserID = d.Field<int>("UserID"),
								
							}).ToList<LinkRequestContactUser>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContactUser.GetLinkRequestContactUserListSearch");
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
        /// Inserts or updates the specified LinkRequestContactUser
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestContactUser", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
					SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContactUser.AddUpdateLinkRequestContactUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestContactUser
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestContactUser", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContactUser.DeleteLinkRequestContactUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}