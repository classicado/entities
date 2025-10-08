using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDProvince : EntityBase
    {
        #region Properties

        public int ProvinceID { get; set; }
        public int CountryID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string SupportEmail { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDProvince
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDProvinceDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID)
				});

				if (dt.Rows.Count > 0)
				{
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    SupportEmail = dt.GetDataCellValue(0, "SupportEmail");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvince.GetMDProvinceDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<MDProvince> GetListCountryID()
        {
            List<MDProvince> list = new List<MDProvince>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDProvinceListCountryID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("CountryID", SqlDbType.VarChar, CountryID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDProvince
                            {
                                ProvinceID = d.Field<int>("ProvinceID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDProvince>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvince.GetListCountryID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        /// <summary>
        /// Selects a list of all MDProvince for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDProvince> GetListSearch(string searchValue)
        {
            List<MDProvince> list = new List<MDProvince>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDProvinceListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDProvince
							{
								ProvinceID = d.Field<int>("ProvinceID"),
								Name = d.Field<string>("Name")
							}).ToList<MDProvince>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvince.GetMDProvinceListSearch");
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
        /// Inserts or updates the specified MDProvince
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDProvince", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("ProvinceIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["ProvinceIDOut"].Value != DBNull.Value)
					{
						ProvinceID = (int)sqlManager.CurrentCommand.Parameters["ProvinceIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvince.AddUpdateMDProvince");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDProvince
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}