using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDProvincialContacts : EntityBase
    {
        #region Properties

        public int ProvincialContactID { get; set; }
        public int ProvinceID { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string TelephoneNumber { get; set; }
        public string FaxNumber { get; set; }
        public string CellphoneNumber { get; set; }
        public string Description { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool IsActive { get; set; }
        public string ProvinceName { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDProvincialContacts
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDProvincialContactsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("ProvincialContactID", SqlDbType.Int, ProvincialContactID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    ProvincialContactID = dt.GetDataCellValue(0, "ProvincialContactID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Email = dt.GetDataCellValue(0, "Email");
                    TelephoneNumber = dt.GetDataCellValue(0, "TelephoneNumber");
                    FaxNumber = dt.GetDataCellValue(0, "FaxNumber");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    Description = dt.GetDataCellValue(0, "Description");
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvincialContacts.SelectMDProvincialContactsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDProvincialContacts for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDProvincialContacts> GetListSearch(string searchValue)
        {
            List<MDProvincialContacts> list = new List<MDProvincialContacts>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDProvincialContactsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDProvincialContacts
                            {
                                ProvincialContactID = d.Field<int>("ProvincialContactID"),
                                ProvinceID = d.Field<int>("ProvinceID"),
                                Name = d.Field<string>("Name"),
                                Email = d.Field<string>("Email"),
                                TelephoneNumber = d.Field<string>("TelephoneNumber"),
                                FaxNumber = d.Field<string>("FaxNumber"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                Description = d.Field<string>("Description"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                ProvinceName = d.Field<string>("ProvinceName"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvincialContacts.SelectMDProvincialContactsListSearch");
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
        /// Inserts or updates the specified MDProvincialContacts
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDProvincialContacts", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("ProvincialContactID", SqlDbType.Int, ProvincialContactID),
                    SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("TelephoneNumber", SqlDbType.VarChar, TelephoneNumber),
                    SQL.SQLParameter("FaxNumber", SqlDbType.VarChar, FaxNumber),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("ProvincialContactIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["ProvincialContactIDOut"].Value != DBNull.Value)
                        {
                            ProvincialContactID = (int)sqlManager.CurrentCommand.Parameters["ProvincialContactIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvincialContacts.InsertUpdateMDProvincialContacts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDProvincialContacts
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDProvincialContacts", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("ProvincialContactID", SqlDbType.Int, ProvincialContactID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDProvincialContacts.DeleteMDProvincialContacts");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}