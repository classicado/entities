using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDBusinessStatus : EntityBase
    {
        #region Properties

        public int BusinessStatusID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specified MDBusinessStatus
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBusinessStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("BusinessStatusID", SqlDbType.Int, BusinessStatusID),
                    SQL.SQLParameter("Code", SqlDbType.Int, Code)
				});

                if (dt.Rows.Count > 0)
                {
                    BusinessStatusID = dt.GetDataCellValue(0, "BusinessStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBusinessStatus.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBusinessStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBusinessStatus> GetListSearch(string searchValue)
        {
            List<MDBusinessStatus> list = new List<MDBusinessStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBusinessStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBusinessStatus
                            {
                                BusinessStatusID = d.Field<int>("BusinessStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDBusinessStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBusinessStatus.GetListSearch");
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
        /// Inserts or updates the specified MDBusinessStatus
        /// </summary>
        public void AddUpdate()
        {
            throw new NotImplementedException();


            //try
            //{
            //    sqlManager.ExcecuteNonQuery("AddUpdateMDSupplierSubClassification", CommandType.StoredProcedure, new List<SqlParameter>()
            //    {
            //        SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.Int, SupplierSubClassificationID),
            //        SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
            //        SQL.SQLParameter("CIPCSuffix", SqlDbType.VarChar, CIPCSuffix),
            //        SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
            //        SQL.SQLParameter("CIPC", SqlDbType.Bit, CIPC),
            //        SQL.SQLParameter("SupplierSubClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
            //    });

            //    //Set output values
            //    if (sqlManager.CurrentCommand != null)
            //    {
            //        if (sqlManager.CurrentCommand.Parameters["SupplierSubClassificationIDOut"].Value != DBNull.Value)
            //        {
            //            SupplierSubClassificationID = (int)sqlManager.CurrentCommand.Parameters["SupplierSubClassificationIDOut"].Value;
            //        }
            //    }
            //}
            //catch (Exception ex)
            //{
            //    LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupplierSubClassification.AddUpdateMDSupplierSubClassification");
            //}
            //finally
            //{
            //    sqlManager.CloseConnectionNoTransaction();
            //}
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBusinessStatus
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
