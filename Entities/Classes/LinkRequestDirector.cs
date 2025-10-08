using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestDirector : EntityBase
    {
        #region Properties

        public int RequestDetailID { get; set; }
        public int? RequestDirectorID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestOwnership
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestOwnershipDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
					RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnership.GetLinkRequestOwnershipDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestOwnership for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestDirector> GetListSearch(string searchValue)
        {
            List<LinkRequestDirector> list = new List<LinkRequestDirector>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestOwnershipListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestDirector
							{
								RequestDetailID = d.Field<int>("RequestDetailID"),
								RequestDirectorID = d.Field<int>("RequestOwnershipID"),
								
							}).ToList<LinkRequestDirector>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnership.GetLinkRequestOwnershipListSearch");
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
        /// Inserts or updates the specified LinkRequestOwnership
        /// </summary>
        public void AddUpdateLinkRequestDirector()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnership.AddUpdateLinkRequestOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestOwnership
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestDetailID", SqlDbType.Int, RequestDetailID),
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestOwnership.DeleteLinkRequestOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}