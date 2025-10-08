using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MDBBBEESectorCharter : EntityBase
    {
        #region Properties

        public int SectorCharterID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }
        public bool Revised { get; set; }
        public DateTime RevisedEffectiveDate { get; set; }
        public bool Repealed { get; set; }
        public DateTime RepealedEffectiveDate { get; set; }
        public int ParentSectorCharterID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDBBBEESectorCharter
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESectorCharterDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    SectorCharterID = dt.GetDataCellValue(0, "SectorCharterID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();
                    Revised = dt.GetDataCellValue(0, "Revised").ToBoolean();
                    RevisedEffectiveDate = dt.GetDataCellValue(0, "RevisedEffectiveDate").ToDateTime();
                    Repealed = dt.GetDataCellValue(0, "Repealed").ToBoolean();
                    RepealedEffectiveDate = dt.GetDataCellValue(0, "RepealedEffectiveDate").ToDateTime();
                    ParentSectorCharterID = dt.GetDataCellValue(0, "ParentSectorCharterID").ToInt32();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEESectorCharter.SelectMDBBBEESectorCharterDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public bool GetContributionLevelByInterfaceValue(string interfaceValue)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESectorCharterByInterfaceName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("InterfaceValue", SqlDbType.VarChar, interfaceValue)

                });

                if (dt.Rows.Count > 0)
                {
                    SectorCharterID = dt.GetDataCellValue(0, "SectorCharterID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Code = dt.GetDataCellValue(0, "Code");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEESectorCharter.GetMDBBBEESectorCharterByInterfaceValue");
                return false;
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return true;
        }

        /// <summary>
        /// Selects a list of all MDBBBEESectorCharter for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDBBBEESectorCharter> GetListSearch(string searchValue)
        {
            List<MDBBBEESectorCharter> list = new List<MDBBBEESectorCharter>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDBBBEESectorCharterListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDBBBEESectorCharter
                            {
                                SectorCharterID = d.Field<int>("SectorCharterID"),
                                Name = d.Field<string>("Name"),
                                Code = d.Field<string>("Code"),
                                IsActive = d.Field<bool>("IsActive"),
                                EffectiveDate = d.Field<DateTime>("EffectiveDate"),
                                Revised = d.Field<bool>("Revised"),
                                RevisedEffectiveDate = d.Field<DateTime>("RevisedEffectiveDate"),
                                Repealed = d.Field<bool>("Repealed"),
                                RepealedEffectiveDate = d.Field<DateTime>("RepealedEffectiveDate"),
                                ParentSectorCharterID = d.Field<int>("ParentSectorCharterID"),
                            }).ToList<MDBBBEESectorCharter>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEESectorCharter.SelectMDBBBEESectorCharterListSearch");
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
        /// Inserts or updates the specified MDBBBEESectorCharter
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDBBBEESectorCharter", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Code", SqlDbType.VarChar, Code),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("SectorCharterIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["SectorCharterIDOut"].Value != DBNull.Value)
                        {
                            SectorCharterID = (int)sqlManager.CurrentCommand.Parameters["SectorCharterIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEESectorCharter.InsertUpdateMDBBBEESectorCharter");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDBBBEESectorCharter
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMDBBBEESectorCharter", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SectorCharterID", SqlDbType.Int, SectorCharterID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDBBBEESectorCharter.DeleteMDBBBEESectorCharter");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}