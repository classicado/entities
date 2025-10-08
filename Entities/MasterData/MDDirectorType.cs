using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDDirectorType : EntityBase
    {
        #region Properties

        public int DirectorTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDDirectorType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code)
				});

				if (dt.Rows.Count > 0)
				{
                    DirectorTypeID = dt.GetDataCellValue(0, "DirectorTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorType.GetMDDirectorTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDDirectorType
        /// </summary>
        /// <returns></returns>
        public List<MDDirectorType> GetList()
        {
            List<MDDirectorType> list = new List<MDDirectorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorTypeList", CommandType.StoredProcedure, new List<SqlParameter>() {
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDirectorType
                            {
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorType.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDDirectorType> GetListFull()
        {
            List<MDDirectorType> list = new List<MDDirectorType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDDirectorTypeListFull", CommandType.StoredProcedure, new List<SqlParameter>(){});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDDirectorType
                            {
                                DirectorTypeID = d.Field<int>("DirectorTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorType.GetList");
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
        /// Inserts or updates the specified MDDirectorType
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDDirectorType", CommandType.StoredProcedure, new List<SqlParameter>()
				{
				    SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("DirectorTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["DirectorTypeIDOut"].Value != DBNull.Value)
					{
						DirectorTypeID = (int)sqlManager.CurrentCommand.Parameters["DirectorTypeIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDDirectorType.AddUpdateMDDirectorType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDDirectorType
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}