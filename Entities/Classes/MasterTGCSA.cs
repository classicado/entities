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
    public class MasterTGCSA : EntityBase
    {
        public int MasterTGCSAID { get; set; }
        public int MasterAccreditationID { get; set; }
        public string StatusText { get; set; }
        public int StarGrading { get; set; }
        public string Category { get; set; }
        public string SubCategory { get; set; }
        public string Url { get; set; }
        public DateTime? AssessmentDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public DateTime? EditDate { get; set; }
        public DateTime CreateDate { get; set; }
        public int CreateUserID { get; set; }
        public int EditUserID { get; set; }
        public bool ResultsReturned { get; set; }
        public string MemberID { get; set; }
        public string IdentificationNumber { get; set; }

        public void GetDetailtsByAccreditationID()
        {
            try
            {
                ResultsReturned = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterTGCSAByIDNumberMemberID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsReturned = true;

                    MasterTGCSAID = dt.GetDataCellValue(0, "MasterTGCSAID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    StatusText = dt.GetDataCellValue(0, "StatusText").ToString();
                    StarGrading = dt.GetDataCellValue(0, "StarGrading").ToInt32();
                    Category = dt.GetDataCellValue(0, "Category").ToString();
                    SubCategory = dt.GetDataCellValue(0, "SubCategory").ToString();
                    Url = dt.GetDataCellValue(0, "Url").ToString();
                    AssessmentDate = dt.GetDataCellValue(0, "AssessmentDate").ToDateTime();
                    ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber").ToString();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTGCSA.GetDetailtsByAccreditationID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdate()
        {
            try
            {
                if (CreateDate < DateTime.Parse("1900/01/01"))
                {
                    CreateDate = DateTime.Parse("1900/01/01");
                }
                if (EditDate < DateTime.Parse("1900/01/01"))
                {
                    EditDate = DateTime.Parse("1900/01/01");
                }

                sqlManager.ExcecuteNonQuery("AddUpdateMasterTGCSA", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterTGCSAID", SqlDbType.Int, MasterTGCSAID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                    SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreateUserID),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("StatusText", SqlDbType.VarChar, StatusText),
                    SQL.SQLParameter("StarGrading", SqlDbType.Int, StarGrading),
                    SQL.SQLParameter("Category", SqlDbType.VarChar, Category),
                    SQL.SQLParameter("SubCategory", SqlDbType.VarChar, SubCategory),
                    SQL.SQLParameter("Url", SqlDbType.VarChar, Url),
                    SQL.SQLParameter("MemberID", SqlDbType.VarChar, MemberID),
                    SQL.SQLParameter("AssessmentDate", SqlDbType.DateTime, AssessmentDate),
                    SQL.SQLParameter("ExpiryDate", SqlDbType.DateTime, ExpiryDate),
                    SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterTGCSA.AddUpdateMasterTGCSA");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterTGCSAInformation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.DeleteMasterTGCSAInformation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}
