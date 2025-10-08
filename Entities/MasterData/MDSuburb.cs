using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class MDSuburb : EntityBase
    {
        #region Properties

        public int SuburbID { get; set; }
        public int ProvinceID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specified MDSuburb, using Suburb Id
        /// </summary>
        /// <returns></returns>
        public void GetMDSuburb()
        {
            MDSuburb suburb = new MDSuburb();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSuburbDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@SuburbID", SqlDbType.Int, SuburbID)
                });

                if (dt.Rows.Count > 0)
                {
                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSuburb.GetMDSuburb");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Selects the details for the specifiedMDSuburb
        /// </summary>
        /// <returns></returns>
        public List<MDSuburb> GetMDSuburbByCity(int CityID)
        {
            List<MDSuburb> list = new List<MDSuburb>();

            try
            {


                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSuburbByCity", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("CityID", SqlDbType.Int, CityID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSuburb
                            {
                                SuburbID = d.Field<int>("SuburbID"),
                                Name = d.Field<string>("Name"),
                            }).ToList<MDSuburb>();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSuburb.GetMDSuburbByCity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        /// <summary>
        /// Selects a list of all MDSuburb for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSuburb> SelectMDSuburbListSearch(string searchValue)
        {
            List<MDSuburb> list = new List<MDSuburb>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSuburbListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSuburb
                            {
                                SuburbID = d.Field<int>("SuburbID"),
                                Name = d.Field<string>("Name"),
                            }).ToList<MDSuburb>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSuburb.SelectMDSuburbListSearch");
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
        /// Inserts or updates the specified MDSuburb
        /// </summary>
        public void InsertUpdateMDSuburb()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSuburb", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("SuburbIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SuburbIDOut"].Value != DBNull.Value)
                    {
                        SuburbID = (int)sqlManager.CurrentCommand.Parameters["SuburbIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSuburb.InsertUpdateMDSuburb");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSuburb
        /// </summary>
        public void DeleteMDSuburb()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}