using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBanks : EntityBase
    {
        #region Properties

        public int BankID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string DefaultBranchCode { get; set; }
        public string ShortCode { get; set; }
        public int RequiredMaxLenth { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBanks
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBanksDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BankID = dt.GetDataCellValue(0, "BankID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    DefaultBranchCode = dt.GetDataCellValue(0, "DefaultBranchCode");
                    ShortCode = dt.GetDataCellValue(0, "ShortCode");
                    RequiredMaxLenth = dt.GetDataCellValue(0, "RequiredMaxLenth").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBanks.SelectMDBanksDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDBanks
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByShortCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBanksDetailsByShortCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("ShortCode", SqlDbType.VarChar, ShortCode)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BankID = dt.GetDataCellValue(0, "BankID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    DefaultBranchCode = dt.GetDataCellValue(0, "DefaultBranchCode");
                    ShortCode = dt.GetDataCellValue(0, "ShortCode");
                    RequiredMaxLenth = dt.GetDataCellValue(0, "RequiredMaxLenth").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBanks.GetMDBanksDetailsByShortCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBanks for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBanks> GetListSearch(string searchValue)
        {
            List<MDBanks> list = new List<MDBanks>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBanksListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBanks
                            {
                                BankID = d.Field<int>("BankID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                DefaultBranchCode = d.Field<string>("DefaultBranchCode"),
                                ShortCode = d.Field<string>("ShortCode"),
                                RequiredMaxLenth = d.Field<int>("RequiredMaxLenth"),
                            }).ToList<MDBanks>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBanks.SelectMDBanksListSearch");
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
        /// Inserts or updates the specified MDBanks
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBanks", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("DefaultBranchCode", SqlDbType.VarChar, DefaultBranchCode),
                    SQL.SQLParameter("BankIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("ShortCode", SqlDbType.VarChar, ShortCode),
                    SQL.SQLParameter("RequiredMaxLenth", SqlDbType.Int, RequiredMaxLenth),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BankIDOut"].Value != DBNull.Value)
                        {
                            BankID = (int)sqlManager.CurrentCommand.Parameters["BankIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBanks.InsertUpdateMDBanks");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBanks
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBanks", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankID", SqlDbType.Int, BankID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBanks.DeleteMDBanks");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}