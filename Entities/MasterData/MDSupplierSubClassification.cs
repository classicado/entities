using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupplierSubClassification : EntityBase
    {
        #region Properties

        public int SupplierSubClassificationID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string EventCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDSupplierSubClassification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierSubClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierSubClassificationID = dt.GetDataCellValue(0, "SupplierSubClassificationID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.GetMDSupplierSubClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupplierSubClassification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupplierSubClassification> GetListSearch(string searchValue)
        {
            List<MDSupplierSubClassification> list = new List<MDSupplierSubClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierSubClassificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierSubClassification
                            {
                                SupplierSubClassificationID = d.Field<int>("SupplierSubClassificationID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDSupplierSubClassification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.GetMDSupplierSubClassificationListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDSupplierSubClassification> GetListClassificationID(int SupplierClassificationID, int RoleID)
        {
            List<MDSupplierSubClassification> list = new List<MDSupplierSubClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupplierSubClassificationClassificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierSubClassification
                            {
                                SupplierSubClassificationID = d.Field<int>("SupplierSubClassificationID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.GetListClassificationID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDSupplierSubClassification> MDAGetListClassificationID(int SupplierClassificationID)
        {
            List<MDSupplierSubClassification> list = new List<MDSupplierSubClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MDAGetMDSupplierSubClassificationClassificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierClassificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDSupplierSubClassification
                            {
                                SupplierSubClassificationID = d.Field<int>("SupplierSubClassificationID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.MDAGetListClassificationID");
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
        /// Inserts or updates the specified MDSupplierSubClassification
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierSubClassification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("SupplierSubClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["SupplierSubClassificationIDOut"].Value != DBNull.Value)
                    {
                        SupplierSubClassificationID = (int)sqlManager.CurrentCommand.Parameters["SupplierSubClassificationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.AddUpdateMDSupplierSubClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierSubClassification
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDSupplierSubClassification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.DeleteMDSupplierSubClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}