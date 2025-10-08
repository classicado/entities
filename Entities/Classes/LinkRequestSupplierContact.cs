using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierContact : EntityBase
    {
        #region Properties

        public int RequestContactID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierContact
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestContactID = dt.GetDataCellValue(0, "RequestContactID").ToInt32();
					RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierContact.GetLinkRequestSupplierContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierContact for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierContact> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierContact> list = new List<LinkRequestSupplierContact>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierContactListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplierContact
							{
								RequestContactID = d.Field<int>("RequestContactID"),
								RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
								
							}).ToList<LinkRequestSupplierContact>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierContact.GetLinkRequestSupplierContactListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierContact
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierContact", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierContact.AddUpdateLinkRequestSupplierContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierContact
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierContact", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestContactID", SqlDbType.Int, RequestContactID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierContact.DeleteLinkRequestSupplierContact");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}