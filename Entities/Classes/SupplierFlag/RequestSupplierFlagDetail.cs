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
    public class RequestSupplierFlagDetail : EntityBase
    {
        #region Properties

        public int RequestSupplierFlagDetailID { get; set; }
        public int RequestSupplierFlagID { get; set; }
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
                var dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagDetailDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagDetailID",SqlDbType.Int, RequestSupplierFlagDetailID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestSupplierFlagDetailID = dt.GetDataCellValue(0, "RequestSupplierFlagDetailID").ToInt32();
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlagDetail.GetDetails");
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
                var dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagDetailByTypeAndParent", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID",SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID",SqlDbType.Int, SupplierFlagDetailID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    RequestSupplierFlagDetailID = dt.GetDataCellValue(0, "RequestSupplierFlagDetailID").ToInt32();
                    RequestSupplierFlagID = dt.GetDataCellValue(0, "RequestSupplierFlagID").ToInt32();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlagDetail.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<RequestSupplierFlagDetail> GetList()
        {
            var list = new List<RequestSupplierFlagDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetRequestSupplierFlagDetailList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID",SqlDbType.Int, RequestSupplierFlagID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestSupplierFlagDetail
                            {
                                RequestSupplierFlagDetailID = d.Field<int>("RequestSupplierFlagID"),
                                RequestSupplierFlagID = d.Field<int>("RequestSupplierFlagID"),
                                SupplierFlagDetailID = d.Field<int>("SupplierFlagDetailID"),
                                Value = d.Field<string>("Value")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierFlagDetail.GetList");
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
                sqlManager.ExcecuteNonQuery("AddUpdateRequestSupplierFlagDetail", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestSupplierFlagDetailID", SqlDbType.Int, RequestSupplierFlagDetailID),
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID", SqlDbType.Int, SupplierFlagDetailID),
                    SQL.SQLParameter("Value", SqlDbType.VarChar, Value),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EditUser", SqlDbType.Int, EditUser),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("RequestSupplierFlagDetailIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestSupplierFlagDetailIDOut"].Value != DBNull.Value)
                    {
                        RequestSupplierFlagDetailID = (int)sqlManager.CurrentCommand.Parameters["RequestSupplierFlagDetailIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Classes.RequestSupplierFlagDetail.AddUpdateRequestSupplierFlagDetail");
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
                sqlManager.ExcecuteNonQuery("DeleteRequestSupplierFlagDetail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagDetailID", SqlDbType.Int, RequestSupplierFlagDetailID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierFlagDetail.DeleteRequestSupplierFlagDetail");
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
                sqlManager.ExcecuteNonQuery("DeleteRequestSupplierFlagDetailAll", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierFlagID", SqlDbType.Int, RequestSupplierFlagID),
                    SQL.SQLParameter("SupplierFlagDetailID", SqlDbType.Int, SupplierFlagDetailID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierFlagDetail.DeleteRequestSupplierFlagDetailAll");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
