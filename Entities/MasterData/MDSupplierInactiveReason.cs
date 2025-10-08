using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDSupplierInactiveReason : EntityBase
    {
        #region Properties

        public int SupplierInactiveReasonID { get; set; }
        public string Name { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierInactiveReason
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierInactiveReasonDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierInactiveReasonID", SqlDbType.Int, SupplierInactiveReasonID)
				});

				if (dt.Rows.Count > 0)
				{
					SupplierInactiveReasonID = dt.GetDataCellValue(0, "SupplierInactiveReasonID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierInactiveReason.GetMDSupplierInactiveReasonDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierInactiveReason for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierInactiveReason> GetListSearch(string searchValue)
        {
            List<MDSupplierInactiveReason> list = new List<MDSupplierInactiveReason>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierInactiveReasonListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDSupplierInactiveReason
							{
								SupplierInactiveReasonID = d.Field<int>("SupplierInactiveReasonID"),
								Name = d.Field<string>("Name"),
								
							}).ToList<MDSupplierInactiveReason>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierInactiveReason.GetMDSupplierInactiveReasonListSearch");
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
        /// Inserts or updates the specified MDSupplierInactiveReason
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierInactiveReason", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SupplierInactiveReasonID", SqlDbType.Int, SupplierInactiveReasonID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("SupplierInactiveReasonIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["SupplierInactiveReasonIDOut"].Value != DBNull.Value)
					{
						SupplierInactiveReasonID = (int)sqlManager.CurrentCommand.Parameters["SupplierInactiveReasonIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierInactiveReason.AddUpdateMDSupplierInactiveReason");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierInactiveReason
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteMDSupplierInactiveReason", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierInactiveReasonID", SqlDbType.Int, SupplierInactiveReasonID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierInactiveReason.DeleteMDSupplierInactiveReason");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}