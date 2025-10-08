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
    public class OrganOfStateContactDetails : EntityBase
    {
        #region Properties
        public int UserID { get; set; }
        public string Email { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string CellphoneNumber { get; set; }
        public int IDTypeID { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermit { get; set; }
        public int OrganOfStateID { get; set; }
        public string OoSEmailMismatchReasonID { get; set; }
        public string OoSEmailMismatchReason { get; set; }
        public bool HasPrimaryOoSRole { get; set; }
        #endregion

        #region Select
        public void GetOrganOfStateContactDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOrganOfStateContactDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    Email = dt.GetDataCellValue(0, "Email");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNumber = dt.GetDataCellValue(0, "ForeignIDNumber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermit = dt.GetDataCellValue(0, "WorkPermit");
                    OrganOfStateID = dt.GetDataCellValue(0, "OrganOfStateID").ToInt32();
                    OoSEmailMismatchReasonID = dt.GetDataCellValue(0, "OoSEmailMismatchReasonID");
                    OoSEmailMismatchReason = dt.GetDataCellValue(0, "OoSEmailMismatchReason");
                    HasPrimaryOoSRole = dt.GetDataCellValue(0, "HasPrimaryOoSRole").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.OrganOfStateContactDetails.GetOrganOfStateContactDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

    }
}
