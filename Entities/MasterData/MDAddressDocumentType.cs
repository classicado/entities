using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDAddressDocumentType : EntityBase
    {
        #region Properties

     
            public int AddressDocumentTypeID { get; set; }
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
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDAddressDocumentType", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("AddressDocumentTypeID", SqlDbType.Int, AddressDocumentTypeID)
				});

				if (dt.Rows.Count > 0)
				{
                    AddressDocumentTypeID = dt.GetDataCellValue(0, "AddressDocumentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAddressDocumentType.GetMDAddressDocumentType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDAddressDocumentType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAddressDocumentType> GetListSearch(string searchValue)
        {
            List<MDAddressDocumentType> list = new List<MDAddressDocumentType>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetMDAddressDocumentTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new MDAddressDocumentType
                            {
                                AddressDocumentTypeID = d.Field<int>("AddressDocumentTypeID"),
								Name = d.Field<string>("Name")
							}).ToList<MDAddressDocumentType>();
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