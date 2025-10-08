using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDDistrict : EntityBase
    {
        #region Properties

        public int DistrictID { get; set; }
        public int ProvinceID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDMunicipality
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDistrictDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID)
				});

				if (dt.Rows.Count > 0)
				{
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDistrict.GetMDDistrictDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<MDDistrict> GetListSearch(string searchValue)
        {
            List<MDDistrict> list = new List<MDDistrict>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDistrictListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDistrict
                            {
                                DistrictID = d.Field<int>("DistrictID"),
                                Name = d.Field<string>("Name"),

                            }).ToList<MDDistrict>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDistrict.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        /// <summary>
        /// Selects a list of all MDMunicipality for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDDistrict> GetListProvinceID(int ProvinceID)
        {
            List<MDDistrict> list = new List<MDDistrict>();

			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDistrictListProvinceID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("ProvinceID", SqlDbType.VarChar, ProvinceID)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
                            select new MDDistrict
							{
                                DistrictID = d.Field<int>("DistrictID"),
								Name = d.Field<string>("Name")
                            }).ToList<MDDistrict>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDistrict.GetListProvinceID");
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
        /// Inserts or updates the specified MDMunicipality
        /// </summary>
        public void AddUpdate()
        {
			try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDDistrict", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("MunicipalityIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
                    if (sqlManager.CurrentCommand.Parameters["DistrictIDOut"].Value != DBNull.Value)
					{
                        DistrictID = (int)sqlManager.CurrentCommand.Parameters["DistrictIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDistrict.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDMunicipality
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}