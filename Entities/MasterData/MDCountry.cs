using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDCountry : EntityBase
    {
        #region Properties

        public int CountryID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string CIPCName { get; set; }
        public string CIPCCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCountry
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDCountryDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID)
				});

				if (dt.Rows.Count > 0)
				{
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    CIPCCode = dt.GetDataCellValue(0, "CIPCCode");
                    CIPCName = dt.GetDataCellValue(0, "CIPCName");
                }
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCountry.GetMDCountryDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDCountry for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDCountry> GetListSearch(string searchValue)
        {
            List<MDCountry> list = new List<MDCountry>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDCountryListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDCountry
							{
								CountryID = d.Field<int>("CountryID"),
								Name = d.Field<string>("Name")
							}).ToList<MDCountry>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCountry.GetMDCountryListSearch");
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
        /// Inserts or updates the specified MDCountry
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDCountry", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("CIPCName", SqlDbType.VarChar, CIPCName),
                    SQL.SQLParameter("CIPCCode", SqlDbType.VarChar, CIPCCode),
                    SQL.SQLParameter("CountryIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["CountryIDOut"].Value != DBNull.Value)
					{
						CountryID = (int)sqlManager.CurrentCommand.Parameters["CountryIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCountry.AddUpdateMDCountry");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDCountry
        /// </summary>
        public void Delete()
        {
			throw new NotImplementedException();
        }

        #endregion
    }
}