using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDIDType : EntityBase
    {
        #region Properties

        public int IDTypeID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDIDType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDIDTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID)
				});

				if (dt.Rows.Count > 0)
				{
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIDType.GetMDIDTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDIDType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDIDType> GetListSearch(string searchValue)
        {
            List<MDIDType> list = new List<MDIDType>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDIDTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDIDType
							{
								IDTypeID = d.Field<int>("IDTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDIDType>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIDType.GetMDIDTypeListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<MDIDType> GetList(int SupplierClassificationID, int SupplierSubClassificationID, int GovernmentTypeID)
        {
            List<MDIDType> list = new List<MDIDType>();

            try
            {
                DataTable dt;
                if (SupplierClassificationID == 0 && SupplierSubClassificationID == 0 && GovernmentTypeID == 0)
                {
                    dt = sqlManager.ExcecuteDataTable("GetMDContactIDTypeList", CommandType.StoredProcedure, new List<SqlParameter>());
                }
                else
                {
                    dt = sqlManager.ExcecuteDataTable("GetMDIDTypeList", CommandType.StoredProcedure, new List<SqlParameter>() {
					    SQL.SQLParameter("SupplierClassificationID", SqlDbType.VarChar, SupplierClassificationID),
					    SQL.SQLParameter("SupplierSubClassificationID", SqlDbType.VarChar, SupplierSubClassificationID),
					    SQL.SQLParameter("GovernmentTypeID", SqlDbType.VarChar, GovernmentTypeID)
				    });
                }

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDIDType
                            {
                                IDTypeID = d.Field<int>("IDTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDIDType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIDType.GetMDIDTypeList");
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
        /// Inserts or updates the specified MDIDType
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateMDIDType", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IDTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["IDTypeIDOut"].Value != DBNull.Value)
					{
						IDTypeID = (int)sqlManager.CurrentCommand.Parameters["IDTypeIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIDType.AddUpdateMDIDType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDIDType
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}