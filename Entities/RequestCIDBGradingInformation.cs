using CentralSupplierDatabase.Entities.MasterData;
using CentralSupplierDatabase.Models.Response.Accreditation;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class RequestCIDBGradingInformation: EntityBase
    {
        #region Properties
        public bool IsVerified { get; set; }
        public bool IsPotentiallyEmerging { get; set; }
        public int RequestCIDBGradingInformationID { get; set; }
        public int RequestAccreditationID { get; set; }
        public int MasterCIDBGradingInformationID { get; set; }
        public int StatusID { get; set; }
        public string StatusText { get; set; }
        public string ContractorName { get; set; }
        public string ContractorCRSNumber { get; set; }
        public string ContractorRegistrationNumber { get; set; }
        public string CurrentGradingDesignation { get; set; }
        //public List<MDAccreditationGrade> AccreditationGrade { get; set; }
        public string ProvinceText { get; set; }
        public string ContactPersonName { get; set; }
        public string ContactPersonEmailAddress { get; set; }
        public string ContactPersonTelephone { get; set; }
        public string Action { get; set; }
        public DateTime ?RegistrationDate { get; set; }
        public DateTime ?ExpiryDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }

        public List<AccreditationGrade> GradeClassList { get; set; }

        #endregion

        #region Select Methods
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCIDBGradingInformationByID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestCIDBGradingInformationID = dt.GetDataCellValue(0, "RequestCIDBGradingInformationID").ToInt32();
                    MasterCIDBGradingInformationID = dt.GetDataCellValue(0, "MasterCIDBGradingInformationID").ToInt32();
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    StatusText = dt.GetDataCellValue(0, "StatusText").ToString();
                    ContractorName = dt.GetDataCellValue(0, "ContractorName").ToString();
                    ContractorCRSNumber = dt.GetDataCellValue(0, "ContractorCRSNumber").ToString();
                    ContractorRegistrationNumber = dt.GetDataCellValue(0, "ContractorRegistrationNumber").ToString();
                    //CurrentGradingDesignation = dt.GetDataCellValue(0, "CurrentGradingDesignation").ToString();
                    ProvinceText = dt.GetDataCellValue(0, "ProvinceText").ToString();
                    ContactPersonName = dt.GetDataCellValue(0, "ContactPersonName").ToString();
                    ContactPersonEmailAddress = dt.GetDataCellValue(0, "ContactPersonEmailAddress").ToString();
                    ContactPersonTelephone = dt.GetDataCellValue(0, "ContactPersonTelephone").ToString();
                    Action = dt.GetDataCellValue(0, "Action").ToString();
                    IsPotentiallyEmerging = dt.GetDataCellValue(0, "IsPotentiallyEmerging").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterBankAccount.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailsByAccreditationID()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestCIDBGradingInformationByAccreditationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    RequestCIDBGradingInformationID = dt.GetDataCellValue(0, "RequestCIDBGradingInformationID").ToInt32();
                    MasterCIDBGradingInformationID = dt.GetDataCellValue(0, "MasterCIDBGradingInformationID").ToInt32();
                    RequestAccreditationID = dt.GetDataCellValue(0, "RequestAccreditationID").ToInt32();
                    //StatusText = dt.GetDataCellValue(0, "StatusText").ToString();
                    ContractorName = dt.GetDataCellValue(0, "ContractorName").ToString();
                    ContractorCRSNumber = dt.GetDataCellValue(0, "ContractorCRSNumber").ToString();
                    ContractorRegistrationNumber = dt.GetDataCellValue(0, "ContractorRegistrationNumber").ToString();
                    //CurrentGradingDesignation = dt.GetDataCellValue(0, "CurrentGradingDesignation").ToString();
                    ProvinceText = dt.GetDataCellValue(0, "ProvinceText").ToString();
                    ContactPersonName = dt.GetDataCellValue(0, "ContactPersonName").ToString();
                    ContactPersonEmailAddress = dt.GetDataCellValue(0, "ContactPersonEmailAddress").ToString();
                    ContactPersonTelephone = dt.GetDataCellValue(0, "ContactPersonTelephone").ToString();
                    Action = dt.GetDataCellValue(0, "Action").ToString();
                    IsPotentiallyEmerging = dt.GetDataCellValue(0, "IsPotentiallyEmerging").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterBankAccount.GetDetailsByAccreditationID");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Insert Methods
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestCIDBGradingInformation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestCIDBGradingInformationID", SqlDbType.Int, RequestCIDBGradingInformationID),
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestAccreditationID),
                    SQL.SQLParameter("ContractorName", SqlDbType.VarChar, ContractorName),
                    SQL.SQLParameter("ContractorCRSNumber", SqlDbType.VarChar, ContractorCRSNumber),
                    SQL.SQLParameter("ContractorRegistrationNumber", SqlDbType.VarChar, ContractorRegistrationNumber),
                    SQL.SQLParameter("IsPotentiallyEmerging", SqlDbType.Bit,IsPotentiallyEmerging),
                    SQL.SQLParameter("ProvinceText", SqlDbType.VarChar, ProvinceText),
                    SQL.SQLParameter("ContactPersonName", SqlDbType.VarChar, ContactPersonName),
                    SQL.SQLParameter("ContactPersonEmailAddress", SqlDbType.VarChar, ContactPersonEmailAddress),
                    SQL.SQLParameter("ContactPersonTelephone", SqlDbType.VarChar, ContactPersonTelephone),
                    SQL.SQLParameter("Action", SqlDbType.VarChar, Action),
                    SQL.SQLParameter("MasterCIDBGradingInformationID", SqlDbType.Int, MasterCIDBGradingInformationID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("@RequestCIDBGradingInformationIDOut", SqlDbType.Int, 12, ParameterDirection.Output)
            });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["@RequestCIDBGradingInformationIDOut"].Value != DBNull.Value)
                    {
                        RequestCIDBGradingInformationID = (int)sqlManager.CurrentCommand.Parameters["@RequestCIDBGradingInformationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestCIDBGradingInformation.AddUpdateRequestCIDBGradingInformation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestCIDBGradingInformation", CommandType.StoredProcedure, new List<SqlParameter>()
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


        #endregion
    }
}
