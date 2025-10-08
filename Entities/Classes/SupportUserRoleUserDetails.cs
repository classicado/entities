using KooBoo.Framework;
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
    public class SupportUserRoleUserDetails : EntityBase
    {
        #region Properties
        public int UserID { get; set; }
        public string IdentificationNumber { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string Email { get; set; }
        public string ContactNumber { get; set; }
        public int OrganOfStateID { get; set; }
        public string OrganOfState { get; set; }
        public string WorkflowGroupIds { get; set; }
        
        public string UserRoles { get; set; }
        public string WorkflowGroups { get; set; }
        #endregion

        #region Select
        public List<SupportUserRoleUserDetails> MURGetUserDetails(string SearchValue, int OoSID, int RoleID)
        {
            List<SupportUserRoleUserDetails> list = new List<SupportUserRoleUserDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MURGetUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, SearchValue),
                    SQL.SQLParameter("OrganOfStateID", SqlDbType.Int, OoSID),
                    SQL.SQLParameter("RoleID", SqlDbType.Int, RoleID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = dt.AsEnumerable().Select(d => new SupportUserRoleUserDetails
                    {
                        ContactNumber = d.Field<string>("ContactNumber"),
                        Name = d.Field<string>("Name"),
                        Surname = d.Field<string>("Surname"),
                        Email = d.Field<string>("Email"),
                        IdentificationNumber = d.Field<string>("IdentificationNumber"),
                        UserID = d.Field<int>("UserID"),
                        OrganOfState = d.Field<string>("OrganOfState"),
                        UserRoles = d.Field<string>("UserRoles"),
                        WorkflowGroups = d.Field<string>("GroupNames")
                    }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportUserRoleUserDetails.MURGetUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public SupportUserRoleUserDetails MURGetUserDetailsByID(int UserID)
        {
            SupportUserRoleUserDetails userInfo = new SupportUserRoleUserDetails();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("MURGetUserDetailsByID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    userInfo = new SupportUserRoleUserDetails
                    {
                        ContactNumber = dt.GetDataCellValue(0, "ContactNumber").ToString(),
                        Name = dt.GetDataCellValue(0, "Name").ToString(),
                        Surname = dt.GetDataCellValue(0, "Surname").ToString(),
                        Email = dt.GetDataCellValue(0, "Email").ToString(),
                        IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber").ToString(),
                        UserID = dt.GetDataCellValue(0, "UserID").ToInt32(),
                        OrganOfStateID = dt.GetDataCellValue(0, "OrganOfStateID").ToInt32(),
                        WorkflowGroupIds = (dt.Rows[0]["WorkflowGroupIds"] == DBNull.Value) ? "" : dt.GetDataCellValue(0, "WorkflowGroupIds").ToString()
                    };
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportUserRoleUserDetails.MURGetUserDetailsByID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return userInfo;
        }
        #endregion
    }
}
