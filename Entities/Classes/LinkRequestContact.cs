using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestContact : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int RequestContactID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestContact
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
					RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContact.GetLinkRequestContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestContact for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestContact> GetListSearch(string searchValue)
        {
            List<LinkRequestContact> list = new List<LinkRequestContact>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestContactListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestContact
							{
								RequestDetailID = d.Field<int>("RequestDetailID"),
								RequestContactID = d.Field<int>("RequestContactID"),
								
							}).ToList<LinkRequestContact>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContact.GetLinkRequestContactListSearch");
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
        /// Inserts or updates the specified LinkRequestContact
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestContact", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContact.AddUpdateLinkRequestContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestContact
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestContact", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestContact.DeleteLinkRequestContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}