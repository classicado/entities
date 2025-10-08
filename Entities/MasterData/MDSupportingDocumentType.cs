using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDSupportingDocumentType : EntityBase
    {
        #region Properties

     
            public int SupportingDocumentTypeID { get; set; }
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
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupportingDocumentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SupportingDocumentTypeID", SqlDbType.Int, SupportingDocumentTypeID)
				});

				if (dt.Rows.Count > 0)
				{
                    SupportingDocumentTypeID = dt.GetDataCellValue(0, "SupportingDocumentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDSupportingDocumentType.GetMDSupportingDocumentType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDSupportingDocumentType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDSupportingDocumentType> GetListSearch(string searchValue)
        {
            List<MDSupportingDocumentType> list = new List<MDSupportingDocumentType>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDSupportingDocumentTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDSupportingDocumentType
                            {
                                SupportingDocumentTypeID = d.Field<int>("SupportingDocumentTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDSupportingDocumentType>();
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