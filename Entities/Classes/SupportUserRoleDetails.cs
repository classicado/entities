using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class SupportUserRoleDetails : EntityBase
    {
        #region Properties
        public int RoleID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string EventCode { get; set; }

        public bool IsAssigned { get; set; }
        public bool IsSupplierRole { get; set; }
        public int? LinkUserRoleID { get; set; }
        public bool IsOoSRole { get; set; }

        #endregion

        #region Select
        public List<SupportUserRoleDetails> GetAllUserRoleDetailsByUserID(int UserID)
        {
            List<SupportUserRoleDetails> list = new List<SupportUserRoleDetails>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAllUserRoleDetailsByUserID", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(d => new SupportUserRoleDetails
                    {
                        RoleID = d.Field<int>("RoleID"),
                        IsAssigned = d.Field<bool>("IsAssigned"),
                        LinkUserRoleID = d.Field<int?>("LinkUserRoleID"),
                        Description = d.Field<string>("Description"),
                        Name = d.Field<string>("Name"),
                        EventCode = d.Field<string>("EventCode"),
                        IsSupplierRole = d.Field<bool>("IsSupplierRole"), 
                        IsOoSRole = d.Field<bool>("IsOoSRole")
                    }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportUserRoleDetails.GetAllUserRoleDetailsByUserID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupportUserRoleDetails> GetOrganOfStateUserRoles(int UserID)
        {
            List<SupportUserRoleDetails> list = new List<SupportUserRoleDetails>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOrganOfStateUserRoles", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(d => new SupportUserRoleDetails
                    {
                        RoleID = d.Field<int>("RoleID"),
                        IsAssigned = d.Field<bool>("IsAssigned"),
                        LinkUserRoleID = d.Field<int?>("LinkUserRoleID"),
                        Description = d.Field<string>("Description"),
                        Name = d.Field<string>("Name"),
                        EventCode = d.Field<string>("EventCode"),
                        IsSupplierRole = d.Field<bool>("IsSupplierRole"),
                        IsOoSRole = d.Field<bool>("IsOoSRole")
                    }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportUserRoleDetails.GetOrganOfStateUserRoles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        #region Insert

        #endregion

        #region Delete

        #endregion
    }
}
