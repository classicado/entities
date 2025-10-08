using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDAddressType : EntityBase
    {
        #region Properties

        public int AddressTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDAddressType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDAddressTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID)
				});

				if (dt.Rows.Count > 0)
				{
					AddressTypeID = dt.GetDataCellValue(0, "AddressTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAddressType.GetMDAddressTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDAddressType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAddressType> GetListSearch(string searchValue)
        {
            List<MDAddressType> list = new List<MDAddressType>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDAddressTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDAddressType
							{
								AddressTypeID = d.Field<int>("AddressTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDAddressType>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAddressType.GetMDAddressTypeListSearch");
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
        /// Inserts or updates the specified MDAddressType
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDAddressType", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("Code", SqlDbType.VarChar, Name),
					SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
					SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
					SQL.SQLParameter("AddressTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["AddressTypeIDOut"].Value != DBNull.Value)
					{
						AddressTypeID = (int)sqlManager.CurrentCommand.Parameters["AddressTypeIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAddressType.AddUpdateMDAddressType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDAddressType
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteMDAddressType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAddressType.DeleteMDAddressType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}