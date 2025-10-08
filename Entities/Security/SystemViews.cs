using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class SystemViews : EntityBase
    {
        #region Properties

        public int SystemViewID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string EventCode { get; set; }

        //Enums in PublicEnums class

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemViews
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemViewsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemViewID", SqlDbType.Int, SystemViewID)
				});

				if (dt.Rows.Count > 0)
				{
					SystemViewID = dt.GetDataCellValue(0, "SystemViewID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					Description = dt.GetDataCellValue(0, "Description");
					EventCode = dt.GetDataCellValue(0, "EventCode");
					
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemViews.GetSystemViewsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SystemViews for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemViews> GetListSearch(string searchValue)
        {
            List<SystemViews> list = new List<SystemViews>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetSystemViewsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new SystemViews
							{
								SystemViewID = d.Field<int>("SystemViewID"),
								Name = d.Field<string>("Name"),
								Description = d.Field<string>("Description"),
								EventCode = d.Field<string>("EventCode"),
								
							}).ToList<SystemViews>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemViews.GetSystemViewsListSearch");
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
        /// Inserts or updates the specified SystemViews
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateSystemViews", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SystemViewID", SqlDbType.Int, SystemViewID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
					SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
					SQL.SQLParameter("SystemViewIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["SystemViewIDOut"].Value != DBNull.Value)
					{
						SystemViewID = (int)sqlManager.CurrentCommand.Parameters["SystemViewIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemViews.AddUpdateSystemViews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemViews
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteSystemViews", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SystemViewID", SqlDbType.Int, SystemViewID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemViews.DeleteSystemViews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}