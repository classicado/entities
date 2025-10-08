using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using System.Runtime;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierTax : EntityBase
    {
        #region Properties

        public int MasterTaxID { get; set; }
        public int MasterSupplierID { get; set; }
        public bool LinkExists { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierTax
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierTaxDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
                    SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
				});

                if (dt.Rows.Count > 0)
                {
                    MasterTaxID = dt.GetDataCellValue(0, "MasterTaxID").ToInt32();
                    MasterSupplierID = dt.GetDataCellValue(0, "MasterSupplierID").ToInt32();
                    LinkExists = true;
                }
                else
                {
                    LinkExists = false;
                }
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierTax.GetLinkMasterSupplierTaxDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierTax for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierTax> GetListSearch(string searchValue)
        {
            List<LinkMasterSupplierTax> list = new List<LinkMasterSupplierTax>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierTaxListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new LinkMasterSupplierTax
							{
								MasterTaxID = d.Field<int>("MasterTaxID"),
								MasterSupplierID = d.Field<int>("MasterSupplierID"),
								
							}).ToList<LinkMasterSupplierTax>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierTax.GetLinkMasterSupplierTaxListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierTax
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierTax", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
					SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierTax.AddUpdateLinkMasterSupplierTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierTax
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierTax", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MasterTaxID", SqlDbType.Int, MasterTaxID),
					SQL.SQLParameter("MasterSupplierID", SqlDbType.Int, MasterSupplierID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierTax.DeleteLinkMasterSupplierTax");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}