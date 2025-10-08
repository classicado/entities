using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDPreferredCommunicationMethod : EntityBase
    {
        #region Properties

        public int PreferredCommunicationMethodID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDPreferredCommunicationMethod
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreferredCommunicationMethodDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("PreferredCommunicationMethodID", SqlDbType.Int, PreferredCommunicationMethodID)
				});

				if (dt.Rows.Count > 0)
				{
                    PreferredCommunicationMethodID = dt.GetDataCellValue(0, "PreferredCommunicationMethodID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreferredCommunicationMethod.GetMDPreferredCommunicationMethodDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDPreferredCommunicationMethod for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDPreferredCommunicationMethod> GetListSearch(string searchValue)
        {
            List<MDPreferredCommunicationMethod> list = new List<MDPreferredCommunicationMethod>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreferredCommunicationMethodListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDPreferredCommunicationMethod
							{
                                PreferredCommunicationMethodID = d.Field<int>("PreferredCommunicationMethodID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate")
							}).ToList<MDPreferredCommunicationMethod>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreferredCommunicationMethod.GetMDPreferredCommunicationMethodListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDPreferredCommunicationMethod> GetList()
        {
            List<MDPreferredCommunicationMethod> list = new List<MDPreferredCommunicationMethod>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDPreferredCommunicationMethodList", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDPreferredCommunicationMethod
                            {
                                PreferredCommunicationMethodID = d.Field<int>("PreferredCommunicationMethodID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate")
                            }).ToList<MDPreferredCommunicationMethod>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreferredCommunicationMethod.GetMDPreferredCommunicationMethodListSearch");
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
        /// Inserts or updates the specified MDPreferredCommunicationMethod
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDPreferredCommunicationMethod", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("PreferredCommunicationMethodID", SqlDbType.Int, PreferredCommunicationMethodID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("PreferredCommunicationMethodIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["PreferredCommunicationMethodIDOut"].Value != DBNull.Value)
					{
						PreferredCommunicationMethodID = (int)sqlManager.CurrentCommand.Parameters["PreferredCommunicationMethodIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDPreferredCommunicationMethod.AddUpdateMDPreferredCommunicationMethod");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDPreferredCommunicationMethod
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}