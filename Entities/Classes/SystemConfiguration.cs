using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class SystemConfiguration : EntityBase
    {
        #region Properties

        public string Key { get; set; }
        public string Value { get; set; }
        public string ConfigBuild { get; set; }
        //Enums moved to publicEnums class in the models library

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedSystemConfiguration
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemConfigurationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Key", SqlDbType.VarChar, Key),
                    SQL.SQLParameter("ConfigBuild", SqlDbType.VarChar, ConfigBuild)
                });

                if (dt.Rows.Count > 0)
                {
                    Key = dt.GetDataCellValue(0, "Key");
                    Value = dt.GetDataCellValue(0, "Value");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemConfiguration.GetSystemConfigurationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all SystemConfiguration for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<SystemConfiguration> GetListSearch(string searchValue)
        {
            List<SystemConfiguration> list = new List<SystemConfiguration>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSystemConfigurationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("ConfigBuild", SqlDbType.VarChar, ConfigBuild)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SystemConfiguration
                            {
                                Key = d.Field<string>("Key"),
                                Value = d.Field<string>("Value"),

                            }).ToList<SystemConfiguration>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemConfiguration.GetSystemConfigurationListSearch");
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
        /// Inserts or updates the specified SystemConfiguration
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSystemConfiguration", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("Key", SqlDbType.VarChar, Key),
                    SQL.SQLParameter("Value", SqlDbType.VarChar, Value)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemConfiguration.AddUpdateSystemConfiguration");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        ///  Update multiple system configuration values at once
        /// </summary>
        public void UpdateMultipleConfigValues(SupportSystemConfigResponse SystemConfiguration)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateSystemConfigValues", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    GenerateTypedParameter(SystemConfiguration.SystemConfigList),
                    SQL.SQLParameter("configBuild", SqlDbType.VarChar, ConfigBuild)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemConfiguration.UpdateSystemConfigValues");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified SystemConfiguration
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSystemConfiguration", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Key", SqlDbType.VarChar, Key)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SystemConfiguration.DeleteSystemConfiguration");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        private SqlParameter GenerateTypedParameter(List<SupportSystemConfigResponseData> systemConfigList)
        {
            DataTable SystemConfigurationTable = new DataTable(); 

            // Adding Columns    
            DataColumn COLUMN = new DataColumn();
            COLUMN.ColumnName = "mkey";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            COLUMN = new DataColumn();
            COLUMN.ColumnName = "mvalue";
            COLUMN.DataType = typeof(string);
            SystemConfigurationTable.Columns.Add(COLUMN);

            foreach (var systemConfig in systemConfigList)
            {
                    DataRow DR = SystemConfigurationTable.NewRow();
                    DR[0] = systemConfig.Key;
                    DR[1] = systemConfig.Value;
                    SystemConfigurationTable.Rows.Add(DR);
            }

            return new SqlParameter
            {
                Direction = ParameterDirection.Input,
                ParameterName = "@TempTable",
                Value = SystemConfigurationTable,
                SqlDbType = SqlDbType.Structured
            };
        }
    }
}