using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBBBEEEnterpriseType : EntityBase
    {
        #region Properties

        public int EnterpriseTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public int NumberOfElementsRequired { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEEEnterpriseType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEEnterpriseTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EnterpriseTypeID", SqlDbType.Int, EnterpriseTypeID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    EnterpriseTypeID = dt.GetDataCellValue(0, "EnterpriseTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    NumberOfElementsRequired = dt.GetDataCellValue(0, "NumberOfElementsRequired").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEEnterpriseType.SelectMDBBBEEEnterpriseTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsByBBBEE(int requestBBBEEDetailsID, int masterBBBEEDetailsID, int supplierSubClassificationID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEEnterpriseTypeDetailsByBBBEE", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, requestBBBEEDetailsID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, masterBBBEEDetailsID),
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, supplierSubClassificationID)

                });

                if (dt.Rows.Count > 0)
                {
                    EnterpriseTypeID = dt.GetDataCellValue(0, "EnterpriseTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    NumberOfElementsRequired = dt.GetDataCellValue(0, "NumberOfElementsRequired").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEEnterpriseType.GetMDBBBEEEnterpriseTypeDetailsByBBBEESBD");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBBBEEEnterpriseType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEEEnterpriseType> GetListSearch(string searchValue)
        {
            List<MDBBBEEEnterpriseType> list = new List<MDBBBEEEnterpriseType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEEnterpriseTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEEEnterpriseType
                            {
                                EnterpriseTypeID = d.Field<int>("EnterpriseTypeID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDBBBEEEnterpriseType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEEnterpriseType.SelectMDBBBEEEnterpriseTypeListSearch");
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
        /// Inserts or updates the specified MDBBBEEEnterpriseType
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEEEnterpriseType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("EnterpriseTypeID", SqlDbType.Int, EnterpriseTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("EnterpriseTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["EnterpriseTypeIDOut"].Value != DBNull.Value)
                        {
                            EnterpriseTypeID = (int)sqlManager.CurrentCommand.Parameters["EnterpriseTypeIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEEnterpriseType.InsertUpdateMDBBBEEEnterpriseType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEEEnterpriseType
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEEEnterpriseType", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("EnterpriseTypeID", SqlDbType.Int, EnterpriseTypeID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEEnterpriseType.DeleteMDBBBEEEnterpriseType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}