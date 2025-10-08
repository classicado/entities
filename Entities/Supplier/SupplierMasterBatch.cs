using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierMasterBatch: EntityBase
    {
        public string SupplierNumber { get; set; }

        public string SecurityNumber { get; set; }
        public bool VerifyCIPCEnt { get; set; }
        public bool VerifyCIPCDir { get; set; }
        public bool VerifyGovEmployee { get; set; }
        public bool VerifyRestrictedSupp { get; set; }
        public bool VerifyTax { get; set; }
        public bool VerifyOoS { get; set; }
        public bool VerifyAccreditations { get; set; }
        public bool VerifyDHA { get; set; }
        public bool VerifyCIPCBBBEEDetails { get; set; }

        /// <summary>
        /// Gets a list of master supplier records that require reverification
        /// </summary>
        /// <returns></returns>
        public void GetSupplierMasterRecordsRequireReverification(DateTime appServerDateTime)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("GetSupplierMasterRecordsRequireReverification", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AppServerDateTime", SqlDbType.DateTime, appServerDateTime)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Gets a list of master supplier records that require reverification
        /// </summary>
        /// <returns></returns>
        public void GetSupplierMasterRecordsRequireReverificationV2(DateTime appServerDateTime, string storeProcName)
        {
            try
            {
                sqlManager.ExcecuteNonQuery(storeProcName, CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AppServerDateTime", SqlDbType.DateTime, appServerDateTime)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverificationV2 - " + storeProcName);
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Gets a list of master supplier records that require reverification
        /// </summary>
        /// <returns></returns>
        public int GetSupplierMasterRecordsRequireReverificationTotal()
        {
            int response = 0;

            try
            {
                sqlManager.ExcecuteNonQuery("GetSupplierMasterRecordsRequireReverificationTotal", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("TotalRecords", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["TotalRecords"].Value != DBNull.Value)
                    {
                        response = (int)sqlManager.CurrentCommand.Parameters["TotalRecords"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverificationTotal");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }

        /// <summary>
        /// Gets a list of master supplier records that require reverification
        /// </summary>
        /// <returns></returns>
        public List<SupplierMasterBatch> GetSupplierMasterRecordsRequireReverificationPaging(int skip, int top)
        {
            List<SupplierMasterBatch> list = new List<SupplierMasterBatch>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierMasterRecordsRequireReverificationPaging", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Skip", SqlDbType.Int, skip),
                    SQL.SQLParameter("Top", SqlDbType.Int, top)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierMasterBatch
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SecurityNumber = d.Field<Guid>("SecurityNumber").ToString(),
                                VerifyCIPCDir = d.Field<bool>("VerifyCIPCDir"),
                                VerifyTax = d.Field<bool>("VerifyTax"),
                                VerifyRestrictedSupp = d.Field<bool>("VerifyRestrictedSupp"),
                                VerifyGovEmployee = d.Field<bool>("VerifyGovEmployee"),
                                VerifyCIPCEnt = d.Field<bool>("VerifyCIPCEnt"),
                                VerifyOoS = d.Field<bool>("VerifyOoS"),
                                VerifyAccreditations = d.Field<bool>("VerifyAccreditations"),
                                VerifyDHA = d.Field<bool>("VerifyDHA"),
                                VerifyCIPCBBBEEDetails = d.Field<bool>("VerifyCIPCBBBEEDetails"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverificationPaging");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierMasterBatch> GetSupplierMasterRecordsRequireReverificationPagingV2(int skip, int top, string procName)
        {
            List<SupplierMasterBatch> list = new List<SupplierMasterBatch>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable(procName, CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Skip", SqlDbType.Int, skip),
                    SQL.SQLParameter("Top", SqlDbType.Int, top)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierMasterBatch
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SecurityNumber = d.Field<Guid>("SecurityNumber").ToString(),
                                VerifyCIPCDir = d.Field<bool>("VerifyCIPCDir"),
                                VerifyTax = d.Field<bool>("VerifyTax"),
                                VerifyRestrictedSupp = d.Field<bool>("VerifyRestrictedSupp"),
                                VerifyGovEmployee = d.Field<bool>("VerifyGovEmployee"),
                                VerifyCIPCEnt = d.Field<bool>("VerifyCIPCEnt"),
                                VerifyOoS = d.Field<bool>("VerifyOoS"),
                                VerifyAccreditations = d.Field<bool>("VerifyAccreditations"),
                                VerifyDHA = d.Field<bool>("VerifyDHA"),
                                VerifyCIPCBBBEEDetails = d.Field<bool>("VerifyCIPCBBBEEDetails"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverificationPagingV2 - " + procName);
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public int GetSupplierMasterRecordsRequireReverificationTotalV2(string procName)
        {
            int response = 0;

            try
            {
                sqlManager.ExcecuteNonQuery(procName, CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("TotalRecords", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["TotalRecords"].Value != DBNull.Value)
                    {
                        response = (int)sqlManager.CurrentCommand.Parameters["TotalRecords"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetSupplierMasterRecordsRequireReverificationTotalV2 -" + procName);
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }
        public async Task<List<string>> GetAllCIPCNumbersRegistered()
        {
            List<string> list = new List<string>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAllCIPCNumbersRegistered", CommandType.StoredProcedure, null);

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select d.Field<string>("SACompanyNumber")).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierMasterBatch.GetAllCIPCNumbersRegistered");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
    }
}
