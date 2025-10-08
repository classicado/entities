using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class GovernmentEmployeeVerification : EntityBase
    {
        #region Properties

        public int GovernmentEmployeeVerificationID { get; set; }
        public string IdentificationNumber { get; set; }
        public string DepartmentName { get; set; }
        public int MDGovernmentEmployeeSystemSourceID { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedGovernmentEmployeeVerification
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeVerificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GovernmentEmployeeVerificationID", SqlDbType.Int, GovernmentEmployeeVerificationID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    GovernmentEmployeeVerificationID = dt.GetDataCellValue(0, "GovernmentEmployeeVerificationID").ToInt32();
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber");
                    DepartmentName = dt.GetDataCellValue(0, "DepartmentName");
                    MDGovernmentEmployeeSystemSourceID = dt.GetDataCellValue(0, "MDGovernmentEmployeeSystemSourceID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GovernmentEmployeeVerification.SelectGovernmentEmployeeVerificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all GovernmentEmployeeVerification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<GovernmentEmployeeVerification> GetListByIDNumber()
        {
            List<GovernmentEmployeeVerification> list = new List<GovernmentEmployeeVerification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetGovernmentEmployeeVerificationListByIDNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new GovernmentEmployeeVerification
                            {
                                GovernmentEmployeeVerificationID = d.Field<int>("GovernmentEmployeeVerificationID"),
                                IdentificationNumber = d.Field<string>("IdentificationNumber"),
                                DepartmentName = d.Field<string>("DepartmentName"),
                                MDGovernmentEmployeeSystemSourceID = d.Field<int>("MDGovernmentEmployeeSystemSourceID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),                                
                            }).ToList<GovernmentEmployeeVerification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.GovernmentEmployeeVerification.GetGovernmentEmployeeVerificationListByIDNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}