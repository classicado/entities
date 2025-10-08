using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDMunicipality : EntityBase
    {
        #region Properties

        public int MunicipalityID { get; set; }
        public int DistrictID { get; set; }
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
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDMunicipalityDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID)
				});

				if (dt.Rows.Count > 0)
				{
                    MunicipalityID = dt.GetDataCellValue(0, "MunicipalityID").ToInt32();
                    DistrictID = dt.GetDataCellValue(0, "DistrictID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMunicipality.GetMDMunicipalityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<MDMunicipality> GetListSearch(string searchValue)
        {
            List<MDMunicipality> list = new List<MDMunicipality>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMunicipalityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDMunicipality
                            {
                                MunicipalityID = d.Field<int>("MunicipalityID"),
                                Name = d.Field<string>("Name"),

                            }).ToList<MDMunicipality>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMunicipality.GetMDMunicipalityListSearch");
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
        public List<MDMunicipality> GetListDistrictID(int DistrictID)
        {
            List<MDMunicipality> list = new List<MDMunicipality>();

			try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDMunicipalityListDistrictID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("DistrictID", SqlDbType.VarChar, DistrictID)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDMunicipality
							{
								MunicipalityID = d.Field<int>("MunicipalityID"),
								Name = d.Field<string>("Name")
							}).ToList<MDMunicipality>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMunicipality.GetListProviceID");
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
				sqlManager.ExcecuteNonQuery("AddUpdateMDMunicipality", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
                    SQL.SQLParameter("DistrictID", SqlDbType.Int, DistrictID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("MunicipalityIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["MunicipalityIDOut"].Value != DBNull.Value)
					{
						MunicipalityID = (int)sqlManager.CurrentCommand.Parameters["MunicipalityIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDMunicipality.AddUpdateMDMunicipality");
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