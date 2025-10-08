using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDGovernmentType : EntityBase
    {
        #region Properties

        public int GovernmentTypeID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public string  Code { get; set; }
        public string OoSIDNumber { get; set; }
        public string DPSAdepartmentCode { get; set; }

        public bool RecordExists { get; set; }

        #endregion

        public MDGovernmentType()
        {

        }
        public MDGovernmentType(int id)
        {
            GovernmentTypeID = id;
            GetDetails();
        }

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                RecordExists = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
				});

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                    DPSAdepartmentCode = dt.GetDataCellValue(0, "DPSAdepartmentCode");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.GetMDGovernmentTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects the details for the specifiedMDGovernmentType
        /// </summary>
        /// <returns></returns>
        public void GetDetailsByOoS()
        {
            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentTypeDetailsByOoS", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    OoSIDNumber = dt.GetDataCellValue(0, "OoSIDNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.GetDetailsByOoS");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDGovernmentType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDGovernmentType> GetListSearch(string searchValue)
        {
            List<MDGovernmentType> list = new List<MDGovernmentType>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentType
                            {
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                Name = d.Field<string>("Name"),
                                OoSIDNumber = d.Field<string>("OoSIDNumber"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.GetMDGovernmentTypeListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        ///  Selects a list of all MDGovernmentType for the specified SupplierSubClassificationID
        /// </summary>
        /// <param name="SupplierSubClassificationID"></param>
        /// <returns>MDGovernmentType List</returns>
        public List<MDGovernmentType> GetListSupplierSubClassificationID(int SupplierSubClassificationID, int RoleID, int GovernmentTypeIDCurrent)
        {
            List<MDGovernmentType> list = new List<MDGovernmentType>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDGovernmentTypeListSupplierSubClassificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
                    SQL.SQLParameter("GovernmentTypeIDCurrent", SqlDbType.Int, GovernmentTypeIDCurrent)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentType
                            {
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                Name = d.Field<string>("Name"),
                                OoSIDNumber = d.Field<string>("OoSIDNumber"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.GetListSupplierSubClassificationID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDGovernmentType> MDAGetGovernmentTypeList(int SupplierSubClassificationID)
        {
            List<MDGovernmentType> list = new List<MDGovernmentType>();

            try
            {
                RecordExists = false;
                DataTable dt = sqlManager.ExcecuteDataTable("MDAGetMDGovernmentTypeListSupplierSubClassificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    list = (from d in dt.AsEnumerable()
                            select new MDGovernmentType
                            {
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                OoSIDNumber = d.Field<string>("OoSIDNumber"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.MDAGetListSupplierSubClassificationID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public string CheckDuplicateExist(out bool NameExist)
        {
            NameExist = false;
            string strMsg = string.Empty;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckGovernmentTypeExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("@GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    NameExist = dt.GetDataCellValue(0, "NameExist").ToBoolean();
                    strMsg = NameExist ? "Government breakdown with same Name already exist. " : string.Empty;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.CheckDuplicateExist");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }

        public string CheckDPSACodeDuplicateExist(out bool DPSACode)
        {
            DPSACode = false;
            string strMsg = string.Empty;
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckDPSACodeExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@DPSACode", SqlDbType.VarChar, DPSAdepartmentCode),
                    SQL.SQLParameter("@GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
                });

                if (dt.Rows.Count > 0)
                {
                    DPSACode = dt.GetDataCellValue(0, "DPSACodeExist").ToBoolean();
                    strMsg = DPSACode ? "Government breakdown with same DPSA Code already exist. " : string.Empty;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.CheckDuplicateExist");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }

        #endregion

        #region Insert Update Methods

        public void AddUpdate(int SupplierTypeID, int SupplierSubTypeID, bool IsEdit)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDGovernmentType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("SupplierClassificationID", SqlDbType.Int, SupplierTypeID),
                    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("IsEdit", SqlDbType.Bit, IsEdit),
                    SQL.SQLParameter("OoSIDNumber", SqlDbType.VarChar, OoSIDNumber),
                    SQL.SQLParameter("GovernmentTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("DPSAdepartmentCode",  SqlDbType.VarChar, DPSAdepartmentCode)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["GovernmentTypeIDOut"].Value != DBNull.Value)
                    {
                        GovernmentTypeID = (int)sqlManager.CurrentCommand.Parameters["GovernmentTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.Add");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateName()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateMDGovernmentTypeName", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("GovernmentTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["GovernmentTypeIDOut"].Value != DBNull.Value)
                    {
                        GovernmentTypeID = (int)sqlManager.CurrentCommand.Parameters["GovernmentTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.AddUpdateName");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDGovernmentType
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDGovernmentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDGovernmentType.DeleteMDGovernmentType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}