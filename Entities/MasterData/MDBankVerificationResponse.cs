using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBankVerificationResponse : EntityBase
    {
        #region Properties

        public int BankVerificationResponseID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBankVerificationResponse
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationResponseDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankVerificationResponseID", SqlDbType.Int, BankVerificationResponseID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BankVerificationResponseID = dt.GetDataCellValue(0, "BankVerificationResponseID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationResponse.SelectMDBankVerificationResponseDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDBankVerificationResponse
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationResponseDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code)

                });

                if (dt.Rows.Count > 0)
                {
                    BankVerificationResponseID = dt.GetDataCellValue(0, "BankVerificationResponseID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationResponse.GetMDBankVerificationResponseDetailsByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBankVerificationResponse for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBankVerificationResponse> GetListSearch(string searchValue)
        {
            List<MDBankVerificationResponse> list = new List<MDBankVerificationResponse>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationResponseListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBankVerificationResponse
                            {
                                BankVerificationResponseID = d.Field<int>("BankVerificationResponseID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDBankVerificationResponse>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationResponse.SelectMDBankVerificationResponseListSearch");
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
        /// Inserts or updates the specified MDBankVerificationResponse
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBankVerificationResponse", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BankVerificationResponseID", SqlDbType.Int, BankVerificationResponseID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("BankVerificationResponseIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BankVerificationResponseIDOut"].Value != DBNull.Value)
                        {
                            BankVerificationResponseID = (int)sqlManager.CurrentCommand.Parameters["BankVerificationResponseIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationResponse.InsertUpdateMDBankVerificationResponse");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBankVerificationResponse
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBankVerificationResponse", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankVerificationResponseID", SqlDbType.Int, BankVerificationResponseID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationResponse.DeleteMDBankVerificationResponse");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}