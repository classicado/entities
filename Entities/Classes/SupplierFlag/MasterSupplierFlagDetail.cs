using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Classes.SupplierFlag
{
    public class MasterSupplierFlagDetail : EntityBase
    {
        #region Properties

        public int MasterSupplierFlagDetailID { get; set; }
        public int MasterSupplierFlagID { get; set; }
        public int SupplierFlagDetailID { get; set; }
        public string Value { get; set; }
        public bool IsActive { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUser { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public bool RecordExists { get; set; }

        #endregion

        #region Select Methods

        public void GetDetails()
        {
            RecordExists = false;

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlagDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagDetailID",SqlDbType.Int, MasterSupplierFlagDetailID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    MasterSupplierFlagDetailID = dt.GetDataCellValue(0, "MasterSupplierFlagDetailID").ToInt32();
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    SupplierFlagDetailID = dt.GetDataCellValue(0, "SupplierFlagDetailID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlagDetail.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsByTypeAndParent()
        {
            RecordExists = false;

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlagDetailByTypeAndParent", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID",SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID",SqlDbType.Int, SupplierFlagDetailID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    MasterSupplierFlagDetailID = dt.GetDataCellValue(0, "MasterSupplierFlagDetailID").ToInt32();
                    MasterSupplierFlagID = dt.GetDataCellValue(0, "MasterSupplierFlagID").ToInt32();
                    SupplierFlagDetailID = dt.GetDataCellValue(0, "SupplierFlagDetailID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlagDetail.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<MasterSupplierFlagDetail> GetList()
        {
            var list = new List<MasterSupplierFlagDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierFlagDetailList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID",SqlDbType.Int, MasterSupplierFlagID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterSupplierFlagDetail
                            {
                                MasterSupplierFlagDetailID = d.Field<int>("MasterSupplierFlagID"),
                                MasterSupplierFlagID = d.Field<int>("MasterSupplierFlagID"),
                                SupplierFlagDetailID = d.Field<int>("SupplierFlagDetailID"),
                                Value = d.Field<string>("Value")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierFlagDetail.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Add Update Methods

        /// <summary>
        /// Inserts or updates the specified MasterSupplierFlag
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterSupplierFlagDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterSupplierFlagDetailID", SqlDbType.Int, MasterSupplierFlagDetailID),
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID", SqlDbType.Int, SupplierFlagDetailID),
                    SQL.SQLParameter("Value", SqlDbType.VarChar, Value),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("MasterSupplierFlagDetailIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterSupplierFlagDetailIDOut"].Value != DBNull.Value)
                    {
                        MasterSupplierFlagDetailID = (int)sqlManager.CurrentCommand.Parameters["MasterSupplierFlagDetailIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.MasterSupplierFlagDetail.AddUpdateMasterSupplierFlagDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDSupplierFlagDetail
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterSupplierFlagDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagDetailID", SqlDbType.Int, MasterSupplierFlagDetailID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierFlagDetail.DeleteMasterSupplierFlagDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Deletes the specified MDSupplierFlagDetail
        /// </summary>
        public void DeleteAll()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterSupplierFlagDetailAll", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierFlagID", SqlDbType.Int, MasterSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID", SqlDbType.Int, SupplierFlagDetailID)                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterSupplierFlagDetail.DeleteMasterSupplierFlagDetailAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
