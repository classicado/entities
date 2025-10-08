using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAccreditationBody : EntityBase
    {
        #region Properties

        public int AccreditationBodyID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public bool IsVerificationNeeded { get; set; }
        public string ServiceURL { get; set; }
        public bool IsActive { get; set; }
        public int ParentAccreditationBodyID { get; set; }
        public bool Selectable { get; set; }
        public string Code { get; set; }
        public string AccreditationNumberLabel { get; set; }
        public string AccreditationBodyParentName { get; private set; }
        public string TFSTaskNumber { get; set; }
        public bool IsSelectable { get; set; }
        public string AccreditationBodyChildName { get; private set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDAccreditationBody for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAccreditationBody> GetList()
        {
            List<MDAccreditationBody> list = new List<MDAccreditationBody>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationBodies", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AccreditationBodyID", SqlDbType.Int, AccreditationBodyID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationBody
                            {
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsVerificationNeeded = d.Field<bool>("IsVerificationNeeded"),
                                ServiceURL = d.Field<string>("ServiceURL"),
                                IsActive = d.Field<bool>("IsActive"),
                                ParentAccreditationBodyID = d.Field<int>("ParentAccreditationBodyID"),
                                Selectable = d.Field<bool>("Selectable"),
                                AccreditationNumberLabel = d.Field<string>("AccreditationNumberLabel"),

                            }).ToList<MDAccreditationBody>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.SelectMDAccreditationBodyListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAccreditationBodyDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AccreditationBodyID", SqlDbType.Int, AccreditationBodyID)
                });

                if (dt.Rows.Count > 0)
                {

                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code");
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    IsVerificationNeeded = dt.GetDataCellValue(0, "IsVerificationNeeded").ToBoolean();
                    ServiceURL = dt.GetDataCellValue(0, "ServiceURL");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    ParentAccreditationBodyID = dt.GetDataCellValue(0, "ParentAccreditationBodyID").ToInt32();
                    Selectable = dt.GetDataCellValue(0, "Selectable").ToBoolean();
                    AccreditationNumberLabel = dt.GetDataCellValue(0, "AccreditationNumberLabel");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Selects the details for the specifiedMasterAccreditation
        /// </summary>
        /// <returns></returns>
        public void GetAccreditationBodyByCode(string Code)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAccreditationBodyByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AccreditationBody", SqlDbType.VarChar, Code),
                });

                if (dt.Rows.Count > 0)
                {
                    AccreditationBodyID = dt.GetDataCellValue(0, "AccreditationBodyID").ToInt32();
                    ParentAccreditationBodyID = dt.GetDataCellValue(0, "ParentAccreditationBodyID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    IsSelectable = dt.GetDataCellValue(0, "Selectable").ToBoolean();
                    TFSTaskNumber = dt.GetDataCellValue(0, "TFSTaskNumber");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetAccreditationBodyByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Selects a list of all MasterAccreditation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAccreditationBody> GetListSearch(string Code)
        {
            List<MDAccreditationBody> list = new List<MDAccreditationBody>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAccreditationBodyByCode", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("AccreditationBody", SqlDbType.VarChar, Code),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationBody
                            {
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDAccreditationBody>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        /// <summary>
        /// Selects a list of all MasterAccreditation for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAccreditationBody> GetParentAccreditationBodyList()
        {
            List<MDAccreditationBody> list = new List<MDAccreditationBody>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetParentAccreditationBody", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationBody
                            {
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                AccreditationBodyParentName = d.Field<string>("Name")
                            }).ToList<MDAccreditationBody>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetParentAccreditationBodyList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public List<MDAccreditationBody> GetChildAccreditationBodyList(int ParentAccreditationBodyID)
        {
            List<MDAccreditationBody> list = new List<MDAccreditationBody>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetChildAccreditationBody", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                   SQL.SQLParameter("ParentAccreditationBodyID", SqlDbType.Int, ParentAccreditationBodyID),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationBody
                            {
                                AccreditationBodyID = d.Field<int>("AccreditationBodyID"),
                                AccreditationBodyChildName = d.Field<string>("Name")
                            }).ToList<MDAccreditationBody>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetParentAccreditationBodyList");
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
        /// Inserts or updates the specified MasterAccreditation
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDAccreditationBody", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("AccreditationBodyID", SqlDbType.Int, AccreditationBodyID),
                    SQL.SQLParameter("ParentAccreditationBodyID", SqlDbType.Int, ParentAccreditationBodyID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("Selectable", SqlDbType.Bit, IsSelectable),
                    SQL.SQLParameter("TFSTaskNumber", SqlDbType.VarChar, TFSTaskNumber),
                    SQL.SQLParameter("MDAccreditationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MDAccreditationIDOut"].Value != DBNull.Value)
                    {
                        AccreditationBodyID = (int)sqlManager.CurrentCommand.Parameters["MDAccreditationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.AddUpdate");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion


    }
}