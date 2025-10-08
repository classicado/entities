using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class RequestTGCSA : EntityBase
    {
        public int RequestTGCSAID { get; set; }
        public string AccreditationNumber { get; set; }
        public DateTime AssessmentDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public string Category { get; set; }
        public string SubCategory { get; set; }
        public int StarGrading { get; set; }
        public string Url { get; set; }
        public string StatusText { get; set; }
        public DateTime VerificationDate { get; set; }
        public string IDNumber { get; set; }
        public string MemberID { get; set; }
        public int RequestAccreditationID { get; set; }
        public string IdentificationNumber { get; set; }
        public DateTime CreateDate { get; set; }
        public int CreateUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }
        public bool RecordExist { get; set; }
        public bool IsMatch { get; set; }

        public void GetRequestTGCSA()
        {
            try
            {
                RecordExist = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestTGCSA", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                });
                
                if (dt.Rows.Count <= 0) return;
                RecordExist = true;
                RequestTGCSAID = dt.GetDataCellValue(0, "RequestTGCSAID").ToInt32();
                AssessmentDate = dt.GetDataCellValue(0, "AssessmentDate").ToDateTime();
                ExpiryDate = dt.GetDataCellValue(0, "ExpiryDate").ToDateTime();
                Category = dt.GetDataCellValue(0, "Category").ToString();
                SubCategory = dt.GetDataCellValue(0, "SubCategory").ToString();
                StarGrading = dt.GetDataCellValue(0, "StarGrading").ToInt32();
                Url = dt.GetDataCellValue(0, "Url").ToString();
                StatusText = dt.GetDataCellValue(0, "StatusText").ToString();
                VerificationDate = dt.GetDataCellValue(0, "VerificationDate").ToDateTime();
                MemberID = dt.GetDataCellValue(0, "MemberID").ToString();
                IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber").ToString();
                CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                CreateUserID = dt.GetDataCellValue(0, "CreateUserID").ToInt32();
                EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTGCSA.GetRequestTGCSA");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateRequestTGCSA()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateTGCSA", CommandType.StoredProcedure, new List<SqlParameter>()
                    {
                        SQL.SQLParameter("IdentificationNumber", SqlDbType.VarChar, IdentificationNumber),
                        SQL.SQLParameter("Category", SqlDbType.VarChar, Category),
                        SQL.SQLParameter("SubCategory", SqlDbType.VarChar, SubCategory),
                        SQL.SQLParameter("StarGrading", SqlDbType.Int, StarGrading),
                        SQL.SQLParameter("AssessmentDate", SqlDbType.DateTime, AssessmentDate),
                        SQL.SQLParameter("Url", SqlDbType.VarChar, Url),
                        SQL.SQLParameter("StatusText", SqlDbType.VarChar, StatusText),
                        SQL.SQLParameter("VerificationDate", SqlDbType.DateTime, VerificationDate),
                        SQL.SQLParameter("ExpiryDate", SqlDbType.DateTime, ExpiryDate),
                        SQL.SQLParameter("MemberID", SqlDbType.VarChar, MemberID),
                        SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                        SQL.SQLParameter("CreateUserID", SqlDbType.Int, CreateUserID),
                        SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                        SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                        SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                    });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestTGCSA.AddUpdateRequestTGCSA");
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
                sqlManager.ExcecuteNonQuery("DeleteRequestTGCSAInformation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.DeleteRequestCIDBGradingInformation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}
