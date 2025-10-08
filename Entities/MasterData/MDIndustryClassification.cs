using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDIndustryClassification : EntityBase
    {
        #region Properties

        public int IndustryClassificationId { get; set; }
        public string Code { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDIndustryClassification
        /// </summary>
        /// <returns></returns>
        public void GetMDIndustryClassificationDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDIndustryClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IndustryClassificationID", SqlDbType.Int, IndustryClassificationId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    IndustryClassificationId = dt.GetDataCellValue(0, "IndustryClassificationID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIndustryClassification.GetMDIndustryClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDIndustryClassification for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDIndustryClassification> GetMDIndustryClassificationListSearch(string searchValue)
        {
            List<MDIndustryClassification> list = new List<MDIndustryClassification>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDIndustryClassificationListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDIndustryClassification
                            {
                                IndustryClassificationId = d.Field<int>("IndustryClassificationID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                IsActive = d.Field<bool>("IsActive")
                            }).ToList<MDIndustryClassification>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIndustryClassification.GetMDIndustryClassificationListSearch");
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
        /// Inserts or updates the specified MDIndustryClassification
        /// </summary>
        public void AddUpdateMDIndustryClassification()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDIndustryClassification", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("IndustryClassificationID", SqlDbType.Int, IndustryClassificationId),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("IndustryClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["IndustryClassificationIDOut"].Value != DBNull.Value)
                    {
                        IndustryClassificationId = (int)sqlManager.CurrentCommand.Parameters["IndustryClassificationIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDIndustryClassification.AddUpdateMDIndustryClassification");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDIndustryClassification
        /// </summary>
        public void DeleteMDIndustryClassification()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}