using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBBBEEVerificationRegulator : EntityBase
    {
        #region Properties

        public int BBBEEVerificationRegulatorID { get; set; }
        public string Code { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEEVerificationRegulator
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEVerificationRegulatorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BBBEEVerificationRegulatorID", SqlDbType.Int, BBBEEVerificationRegulatorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BBBEEVerificationRegulatorID = dt.GetDataCellValue(0, "BBBEEVerificationRegulatorID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEVerificationRegulator.SelectMDBBBEEVerificationRegulatorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBBBEEVerificationRegulator for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEEVerificationRegulator> GetListSearch(string searchValue)
        {
            List<MDBBBEEVerificationRegulator> list = new List<MDBBBEEVerificationRegulator>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEVerificationRegulatorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEEVerificationRegulator
                            {
                                BBBEEVerificationRegulatorID = d.Field<int>("BBBEEVerificationRegulatorID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDBBBEEVerificationRegulator>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEVerificationRegulator.SelectMDBBBEEVerificationRegulatorListSearch");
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
        /// Inserts or updates the specified MDBBBEEVerificationRegulator
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEEVerificationRegulator", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BBBEEVerificationRegulatorID", SqlDbType.Int, BBBEEVerificationRegulatorID),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("BBBEEVerificationRegulatorIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BBBEEVerificationRegulatorIDOut"].Value != DBNull.Value)
                        {
                            BBBEEVerificationRegulatorID = (int)sqlManager.CurrentCommand.Parameters["BBBEEVerificationRegulatorIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEVerificationRegulator.InsertUpdateMDBBBEEVerificationRegulator");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEEVerificationRegulator
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEEVerificationRegulator", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BBBEEVerificationRegulatorID", SqlDbType.Int, BBBEEVerificationRegulatorID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEVerificationRegulator.DeleteMDBBBEEVerificationRegulator");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}