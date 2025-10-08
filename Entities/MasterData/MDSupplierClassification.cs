using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupplierClassification : EntityBase
    {
        #region Properties
        public int SupplierClassificationID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public string Code { get; set; }
        public DateTime EffectiveDate { get; set; }
   
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierClassification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    SupplierClassificationID = dt.GetDataCellValue(0, "SupplierClassificationID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierClassification.GetMDSupplierClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierClassification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierClassification> GetListSearch(string searchValue, int RoleID)
        {
            List<MDSupplierClassification> list = new List<MDSupplierClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierClassificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierClassification
                            {
                                SupplierClassificationID = d.Field<int>("SupplierClassificationID"),
                                Name = d.Field<string>("Name"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierClassification.GetMDSupplierClassificationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDSupplierClassification> MDAGetListSearch()
        {
            List<MDSupplierClassification> list = new List<MDSupplierClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDAGetMDSupplierClassificationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierClassification
                            {
                                SupplierClassificationID = d.Field<int>("SupplierClassificationID"),
                                Name = d.Field<string>("Name"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierClassification.GetMDSupplierClassificationListSearch");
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
        /// Inserts or updates the specified MDSupplierClassification
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierClassification", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
					SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
					SQL.SQLParameter("SupplierClassificationIDOut", SqlDbType.Int, 10, ParameterDirection.Output)
				});

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["SupplierClassificationIDOut"].Value != DBNull.Value)
                    {
                        SupplierClassificationID = (int)sqlManager.CurrentCommand.Parameters["SupplierClassificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierClassification.AddUpdateMDSupplierClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierClassification
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDSupplierClassification", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierClassification.DeleteMDSupplierClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}