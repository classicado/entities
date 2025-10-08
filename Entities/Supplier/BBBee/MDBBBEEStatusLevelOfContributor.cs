using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBBBEEStatusLevelOfContributor : EntityBase
    {
        #region Properties

        public int BBBEEStatusLevelOfContributorID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEEStatusLevelOfContributor
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEStatusLevelOfContributorDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BBBEEStatusLevelOfContributorID", SqlDbType.Int, BBBEEStatusLevelOfContributorID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BBBEEStatusLevelOfContributorID = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEStatusLevelOfContributor.SelectMDBBBEEStatusLevelOfContributorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDBBBEEStatusLevelOfContributor for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEEStatusLevelOfContributor> GetListSearch(string searchValue)
        {
            List<MDBBBEEStatusLevelOfContributor> list = new List<MDBBBEEStatusLevelOfContributor>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEStatusLevelOfContributorListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEEStatusLevelOfContributor
                            {
                                BBBEEStatusLevelOfContributorID = d.Field<int>("BBBEEStatusLevelOfContributorID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                
                            }).ToList<MDBBBEEStatusLevelOfContributor>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEStatusLevelOfContributor.SelectMDBBBEEStatusLevelOfContributorListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public bool GetContributionLevelByInterfaceValue(string interfaceValue)
        {
            MDBBBEEStatusLevelOfContributor levelContributor = new MDBBBEEStatusLevelOfContributor();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEEStatusLevelOfContributorByInterfaceName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("InterfaceValue", SqlDbType.VarChar, interfaceValue)
                });

                if (dt.Rows.Count > 0)
                {

                    BBBEEStatusLevelOfContributorID = dt.GetDataCellValue(0, "BBBEEStatusLevelOfContributorID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEStatusLevelOfContributor.GetMDBBBEEStatusLevelOfContributorByInterfaceName");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return true;
        }
        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified MDBBBEEStatusLevelOfContributor
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEEStatusLevelOfContributor", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BBBEEStatusLevelOfContributorID", SqlDbType.Int, BBBEEStatusLevelOfContributorID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("BBBEEStatusLevelOfContributorIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BBBEEStatusLevelOfContributorIDOut"].Value != DBNull.Value)
                        {
                            BBBEEStatusLevelOfContributorID = (int)sqlManager.CurrentCommand.Parameters["BBBEEStatusLevelOfContributorIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEStatusLevelOfContributor.InsertUpdateMDBBBEEStatusLevelOfContributor");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEEStatusLevelOfContributor
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEEStatusLevelOfContributor", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BBBEEStatusLevelOfContributorID", SqlDbType.Int, BBBEEStatusLevelOfContributorID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEEStatusLevelOfContributor.DeleteMDBBBEEStatusLevelOfContributor");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}