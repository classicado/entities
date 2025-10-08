using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class UserRole : EntityBase
    {
        #region Properties

        public int RoleID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public bool IsActive { get; set; }
        public string EventCode { get; set; }
        public int PasswordExpDay { get; set; }
        public bool IsSupplierRole { get; set; }
        public bool IsOoSRole { get; set; }

        public UserRole()
        {
            sqlManager = new SqlDataManager("DBAuthentication", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }

        #endregion

        #region Select Methods

        public List<UserRole> GetUserRoleList()
        {
            List<UserRole> list = new List<UserRole>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MURGetUserRoleList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(r => new UserRole
                    {
                        RoleID = r.Field<int>("RoleID"),
                        Name = r.Field<string>("Name"),
                        Description = r.Field<string>("Description"),
                        IsActive = r.Field<bool>("IsActive"),
                        EventCode = r.Field<string>("EventCode"),
                        PasswordExpDay = r.Field<int>("PasswordExpDay"),
                        IsSupplierRole = r.Field<bool>("IsSupplierRole"),
                        IsOoSRole = r.Field<bool>("IsOoSRole")
                    }).ToList();
                }
                
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<UserRole> GetWorkflowGroupList()
        {
            List<UserRole> list = new List<UserRole>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetWorkflowRoleList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(r => new UserRole
                    {
                        RoleID = r.Field<int>("RoleID"),
                        Name = r.Field<string>("Name"),
                        Description = r.Field<string>("Description"),
                        IsActive = r.Field<bool>("IsActive"),
                        EventCode = r.Field<string>("EventCode"),
                        IsOoSRole = r.Field<bool>("IsOoSRole")
                    }).ToList();
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetWorkflowGroupList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        /// <summary>
        /// Selects the details for the specifiedUserRole
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
				});

				if (dt.Rows.Count > 0)
				{
					RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
					Name = dt.GetDataCellValue(0, "Name");
					Description = dt.GetDataCellValue(0, "Description");
					IsActive = Convert.ToBoolean(dt.GetDataCellValue(0, "IsActive"));
					EventCode = dt.GetDataCellValue(0, "EventCode");
                    PasswordExpDay = dt.GetDataCellValue(0, "PasswordExpDay").ToInt32();
                    IsSupplierRole = dt.GetDataCellValue(0, "IsSupplierRole").ToBoolean();
                    IsOoSRole = dt.GetDataCellValue(0, "IsOoSRole").ToBoolean();
                }
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        
        public void GetDetailsByUser(int userID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleDetailsByUser", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, userID)
				});

                if (dt.Rows.Count > 0)
                {
                    RoleID = dt.GetDataCellValue(0, "RoleID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    IsActive = Convert.ToBoolean(dt.GetDataCellValue(0, "IsActive"));
                    EventCode = dt.GetDataCellValue(0, "EventCode");
                    PasswordExpDay = dt.GetDataCellValue(0, "PasswordExpDay").ToInt32();
                    IsSupplierRole = dt.GetDataCellValue(0, "IsSupplierRole").ToBoolean();
                    IsOoSRole = dt.GetDataCellValue(0, "IsOoSRole").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleDetailsByUser");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all UserRole for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<UserRole> GetListSearch(string searchValue)
        {
            List<UserRole> list = new List<UserRole>();

			try
            {
				DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

				if (dt.Rows.Count > 0)
				{
					list = (from d in dt.AsEnumerable()
							select new UserRole
							{
								RoleID = d.Field<int>("RoleID"),
								Name = d.Field<string>("Name"),
								Description = d.Field<string>("Description"),
								IsActive = d.Field<bool>("IsActive"),
								EventCode = d.Field<string>("EventCode"),
                                PasswordExpDay = d.Field<int>("PasswordExpDay"),
                                IsSupplierRole = d.Field<bool>("IsSupplierRole"),
                                IsOoSRole = d.Field<bool>("IsOoSRole")
                            }).ToList<UserRole>();
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all UserRole for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<UserRole> GetListSearchForSupplier(string searchValue)
        {
            List<UserRole> list = new List<UserRole>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleListSearchForSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue),
                    SQL.SQLParameter("IsSupplierRole", SqlDbType.Bit, IsSupplierRole),
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UserRole
                            {
                                RoleID = d.Field<int>("RoleID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive"),
                                EventCode = d.Field<string>("EventCode"),
                                PasswordExpDay = d.Field<int>("PasswordExpDay"),
                                IsSupplierRole = d.Field<bool>("IsSupplierRole"),
                                IsOoSRole = d.Field<bool>("IsOoSRole"),
                            }).ToList<UserRole>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public DataTable GetUserRoleViews(int userID)
        {
            DataTable list = new DataTable();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleViews", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, userID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = dt;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleViews");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public DataTable GetUserRoleViewsBySupplier(int userID, int supplierIdentificationID)
        {
            DataTable list = new DataTable();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleViewsBySupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("SupplierIdentificationID", SqlDbType.Int, supplierIdentificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = dt;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleViewsBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public DataTable GetUserRoleViewsBySupplier(int userID, int RequestSupplierIdentificationID, int MasterSupplierIdentificationID)
        {
            DataTable list = new DataTable();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleViewsBySupplierRequestOrMaster", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("UserID", SqlDbType.Int, userID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = dt;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetUserRoleViewsBySupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<UserRole> GetRoleByUser(int userId)
        {
            List<UserRole> list = new List<UserRole>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetUserRoleList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new UserRole
                            {
                                RoleID = d.Field<int>("RoleID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                EventCode = d.Field<string>("EventCode"),
                                IsActive = d.Field<bool>("IsActive"),
                                PasswordExpDay = d.Field<int>("PasswordExpDay"),
                                IsSupplierRole = d.Field<bool>("IsSupplierRole"),
                                IsOoSRole = d.Field<bool>("IsOoSRole"),
                            }).ToList<UserRole>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.GetRoleByUser");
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
        /// Inserts or updates the specified UserRole
        /// </summary>
        public void AddUpdate()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("AddUpdateUserRole", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID),
					SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
					SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
					SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
					SQL.SQLParameter("EventCode", SqlDbType.VarChar, EventCode),
                    SQL.SQLParameter("PasswordExpDay", SqlDbType.Int, PasswordExpDay),
                    SQL.SQLParameter("IsSupplierRole", SqlDbType.Bit, IsSupplierRole),
                    SQL.SQLParameter("IsOoSRole", SqlDbType.Bit, IsOoSRole),
                    SQL.SQLParameter("RoleIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
				});

				//Set output values
				if (sqlManager.CurrentCommand != null)
				{
					if (sqlManager.CurrentCommand.Parameters["RoleIDOut"].Value != DBNull.Value)
					{
						RoleID = (int)sqlManager.CurrentCommand.Parameters["RoleIDOut"].Value;
					}
				}
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.AddUpdateUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified UserRole
        /// </summary>
        public void Delete()
        {
			try
            {
				sqlManager.ExcecuteNonQuery("DeleteUserRole", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
				});
			}
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.UserRole.DeleteUserRole");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}