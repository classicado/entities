using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class LinkMasterSupplierIdentification : EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public int MasterSupplierDetailID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkMasterSupplierBankAccount
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierDetailID", SqlDbType.Int, MasterSupplierDetailID)
				});

                if (dt.Rows.Count > 0)
                {
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    MasterSupplierDetailID = dt.GetDataCellValue(0, "MasterSupplierDetailID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierIdentification.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all LinkMasterSupplierIdentification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<LinkMasterSupplierIdentification> GetListSearch(string searchValue)
        {
            List<LinkMasterSupplierIdentification> list = new List<LinkMasterSupplierIdentification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierIdentificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierIdentification
                            {
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                MasterSupplierDetailID = d.Field<int>("MasterSupplierDetailID"),

                            }).ToList<LinkMasterSupplierIdentification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierIdentification.GetListSearch");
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
        /// Inserts or updates the specified LinkMasterSupplierIdentification
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierIdentification", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
					SQL.SQLParameter("MasterSupplierDetailID", SqlDbType.Int, MasterSupplierDetailID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierIdentification.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified LinkMasterSupplierIdentification
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
