using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBankAccountType : EntityBase
    {
        #region Properties

        public int BankAccountTypeID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBankAccountType
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankAccountTypeDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("BankAccountTypeID", SqlDbType.Int, BankAccountTypeID)
				});

                if (dt.Rows.Count > 0)
                {
                    BankAccountTypeID = dt.GetDataCellValue(0, "BankAccountTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankAccountType.GetMDBankAccountTypeDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBankAccountType for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBankAccountType> GetListSearch(string searchValue)
        {
            List<MDBankAccountType> list = new List<MDBankAccountType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBankAccountTypeListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBankAccountType
                            {
                                BankAccountTypeID = d.Field<int>("BankAccountTypeID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code")
                            }).ToList<MDBankAccountType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankAccountType.GetMDBankAccountTypeListSearch");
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
        /// Inserts or updates the specified MDBankAccountType
        /// </summary>
        public void AddUpdateMDBankAccountType()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBankAccountType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BankAccountTypeID", SqlDbType.Int, BankAccountTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("BankAccountTypeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["BankAccountTypeIDOut"].Value != DBNull.Value)
                    {
                        BankAccountTypeID = (int)sqlManager.CurrentCommand.Parameters["BankAccountTypeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBankAccountType.InsertUpdateMDBankAccountType");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBankAccountType
        /// </summary>
        public void Delete()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}