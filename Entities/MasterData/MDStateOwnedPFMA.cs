using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDStateOwnedPFMA : EntityBase
    {
        #region Properties

        public int StateOwnedPFMAID { get; set; }
        public int ProvinceID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public string PFMASchedule { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDStateOwnedPFMA
        /// </summary>
        /// <returns></returns>
        public void SelectMDStateOwnedPFMADetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDStateOwnedPFMADetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("StateOwnedPFMAID", SqlDbType.Int, StateOwnedPFMAID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    StateOwnedPFMAID = dt.GetDataCellValue(0, "StateOwnedPFMAID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    PFMASchedule = dt.GetDataCellValue(0, "PFMASchedule");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDStateOwnedPFMA.SelectMDStateOwnedPFMADetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDStateOwnedPFMA for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDStateOwnedPFMA> SelectMDStateOwnedPFMAListSearch(string searchValue)
        {
            List<MDStateOwnedPFMA> list = new List<MDStateOwnedPFMA>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDStateOwnedPFMAListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDStateOwnedPFMA
                            {
                                StateOwnedPFMAID = d.Field<int>("StateOwnedPFMAID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDStateOwnedPFMA>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDStateOwnedPFMA.SelectMDStateOwnedPFMAListSearch");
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
        /// Inserts or updates the specified MDStateOwnedPFMA
        /// </summary>
        public void InsertUpdateMDStateOwnedPFMA()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDStateOwnedPFMA", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("StateOwnedPFMAID", SqlDbType.Int, StateOwnedPFMAID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("PFMASchedule", SqlDbType.VarChar, PFMASchedule),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("StateOwnedPFMAIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["StateOwnedPFMAIDOut"].Value != DBNull.Value)
                    {
                        StateOwnedPFMAID = (int)sqlManager.CurrentCommand.Parameters["StateOwnedPFMAIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDStateOwnedPFMA.InsertUpdateMDStateOwnedPFMA");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDStateOwnedPFMA
        /// </summary>
        public void DeleteMDStateOwnedPFMA()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
