using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDRFQEvaluationSupportDocumentTypeEntity : EntityBase
    {
        #region Properties

     
            public int MDRFQEvaluationSupportDocumentTypeID { get; set; }
            public string Name { get; set; }
            public bool IsActive { get; set; }
            public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDCity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQEvaluationSupportDocumentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MDRFQEvaluationSupportDocumentTypeID", SqlDbType.Int, MDRFQEvaluationSupportDocumentTypeID)
				});

				if (dt.Rows.Count > 0)
				{
                    MDRFQEvaluationSupportDocumentTypeID = dt.GetDataCellValue(0, "MDRFQEvaluationSupportDocumentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQEvaluationSupportDocumentType.GetMDRFQEvaluationSupportDocumentType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDRFQDocumentType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRFQEvaluationSupportDocumentTypeEntity> GetListSearch(string searchValue)
        {
            List<MDRFQEvaluationSupportDocumentTypeEntity> list = new List<MDRFQEvaluationSupportDocumentTypeEntity>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQEvaluationSupportDocumentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDRFQEvaluationSupportDocumentTypeEntity
                            {
                                MDRFQEvaluationSupportDocumentTypeID = d.Field<int>("MDRFQEvaluationSupportDocumentTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDRFQEvaluationSupportDocumentTypeEntity>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQEvaluationSupportDocumentType.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


      


        #endregion

      

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDCity
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}