using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDRFQDocumentTypeEntity : EntityBase
    {
        #region Properties

     
            public int MDRFQDocumentTypeID { get; set; }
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
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQDocumentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("MDRFQDocumentTypeID", SqlDbType.Int, MDRFQDocumentTypeID)
				});

				if (dt.Rows.Count > 0)
				{
                    MDRFQDocumentTypeID = dt.GetDataCellValue(0, "MDRFQDocumentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQDocumentType.GetMDRFQDocumentType");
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
        public List<MDRFQDocumentTypeEntity> GetListSearch(string searchValue)
        {
            List<MDRFQDocumentTypeEntity> list = new List<MDRFQDocumentTypeEntity>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQDocumentTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDRFQDocumentTypeEntity
                            {
                                MDRFQDocumentTypeID = d.Field<int>("MDRFQDocumentTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDRFQDocumentTypeEntity>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDCity.GetMDCityListSearch");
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