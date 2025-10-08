using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDCity : EntityBase
    {
        #region Properties

        public int CityID { get; set; }
        public int ProvinceID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDCityDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("CityID", SqlDbType.Int, CityID)
				});

				if (dt.Rows.Count > 0)
				{
                    CityID = dt.GetDataCellValue(0, "CityID").ToInt32();
                    //ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCity.GetMDCityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDCity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDCity> GetListSearch(string searchValue)
        {
            List<MDCity> list = new List<MDCity>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDCityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDCity
							{
								CityID = d.Field<int>("CityID"),
								Name = d.Field<string>("Name")
							}).ToList<MDCity>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCity.GetMDCityListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        /// <summary>
        /// Selects a list of all MDCity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDCity> GetListByMunic(int MunicipalityID)
        {
            List<MDCity> list = new List<MDCity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCityByMunicipality", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDCity
                            {
                                CityID = d.Field<int>("CityID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDCity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCity.GetListByMunic");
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
        /// Inserts or updates the specified MDCity
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDCity", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("CityIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["CityIDOut"].Value != DBNull.Value)
					{
						CityID = (int)sqlManager.CurrentCommand.Parameters["CityIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCity.AddUpdateMDCity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDCity
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}