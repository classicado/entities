using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkRequestSupplierDirector : EntityBase
    {
        #region Properties

        public int? RequestDirectorID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestSupplierOwnership
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierOwnershipDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});

				if (dt.Rows.Count > 0)
				{
					RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
					RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnership.GetLinkRequestSupplierOwnershipDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkRequestSupplierOwnership for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkRequestSupplierDirector> GetListSearch(string searchValue)
        {
            List<LinkRequestSupplierDirector> list = new List<LinkRequestSupplierDirector>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierOwnershipListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkRequestSupplierDirector
							{
								RequestDirectorID = d.Field<int>("RequestOwnershipID"),
								RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
								
							}).ToList<LinkRequestSupplierDirector>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnership.GetLinkRequestSupplierOwnershipListSearch");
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
        /// Inserts or updates the specified LinkRequestSupplierOwnership
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnership.AddUpdateLinkRequestSupplierOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkRequestSupplierOwnership
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID),
					SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestSupplierOwnership.DeleteLinkRequestSupplierOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}