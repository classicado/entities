using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBankVerificationStatus : EntityBase
    {
        #region Properties

        public int BankVerificationStatusID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBankVerificationStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BankVerificationStatusID = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationStatus.SelectMDBankVerificationStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDBankVerificationStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByCode()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationStatusDetailsByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode)

                });

                if (dt.Rows.Count <= 0) return;
                BankVerificationStatusID = dt.GetDataCellValue(0, "BankVerificationStatusID").ToInt32();
                Name = dt.GetDataCellValue(0, "Name");
                Description = dt.GetDataCellValue(0, "Description");
                IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                EventCode = dt.GetDataCellValue(0, "EventCode");
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationStatus.SelectMDBankVerificationStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBankVerificationStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBankVerificationStatus> GetListSearch(string searchValue)
        {
            List<MDBankVerificationStatus> list = new List<MDBankVerificationStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankVerificationStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBankVerificationStatus
                            {
                                BankVerificationStatusID = d.Field<int>("BankVerificationStatusID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                EventCode = d.Field<string>("EventCode"),
                                
                            }).ToList<MDBankVerificationStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationStatus.SelectMDBankVerificationStatusListSearch");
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
        /// Inserts or updates the specified MDBankVerificationStatus
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBankVerificationStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
                    SQL.SQLParameter("BankVerificationStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BankVerificationStatusIDOut"].Value != DBNull.Value)
                        {
                            BankVerificationStatusID = (int)sqlManager.CurrentCommand.Parameters["BankVerificationStatusIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationStatus.InsertUpdateMDBankVerificationStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBankVerificationStatus
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBankVerificationStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BankVerificationStatusID", SqlDbType.Int, BankVerificationStatusID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankVerificationStatus.DeleteMDBankVerificationStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}