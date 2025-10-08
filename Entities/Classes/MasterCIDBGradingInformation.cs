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
    public class MasterCIDBGradingInformation : EntityBase
    {
        #region Properties
        public int MasterCIDBGradingInformationID { get; set; }
        public int MasterAccreditationID { get; set; }
        public string StatusText { get; set; }
        public string ContractorName { get; set; }
        public string ContractorCRSNumber { get; set; }
        public string ContractorRegistrationNumber { get; set; }
        public string CurrentGradingDesignation { get; set; }
        public string ProvinceText { get; set; }
        public string ContactPersonName { get; set; }
        public string ContactPersonEmailAddress { get; set; }
        public string ContactPersonTelephone { get; set; }
        public string Action { get; set; }
        public bool IsPotentiallyEmerging { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool ResultsReturned { get; set; }


        #endregion

        #region Select Methods
        public void GetDetails()
        {
            try
            {
                ResultsReturned = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCIDBGradingInformationByID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterCIDBGradingInformationID", SqlDbType.Int, MasterCIDBGradingInformationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsReturned = true;

                    MasterCIDBGradingInformationID = dt.GetDataCellValue(0, "MasterCIDBGradingInformationID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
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
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCIDBGradingInformation.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDetailtsByAccreditationID()
        {
            try
            {
                ResultsReturned = false;

                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCIDBGradingInformationByAccreditationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    ResultsReturned = true;

                    MasterCIDBGradingInformationID = dt.GetDataCellValue(0, "MasterCIDBGradingInformationID").ToInt32();
                    MasterAccreditationID = dt.GetDataCellValue(0, "MasterAccreditationID").ToInt32();
                    StatusText = dt.GetDataCellValue(0, "StatusText").ToString();
                    ContractorName = dt.GetDataCellValue(0, "ContractorName").ToString();
                    ContractorCRSNumber = dt.GetDataCellValue(0, "ContractorCRSNumber").ToString();
                    ContractorRegistrationNumber = dt.GetDataCellValue(0, "ContractorRegistrationNumber").ToString();
                    ProvinceText = dt.GetDataCellValue(0, "ProvinceText").ToString();
                    ContactPersonName = dt.GetDataCellValue(0, "ContactPersonName").ToString();
                    ContactPersonEmailAddress = dt.GetDataCellValue(0, "ContactPersonEmailAddress").ToString();
                    ContactPersonTelephone = dt.GetDataCellValue(0, "ContactPersonTelephone").ToString();
                    Action = dt.GetDataCellValue(0, "Action").ToString();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCIDBGradingInformation.GetDetailtsByAccreditationID");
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
                if(CreatedDate < DateTime.Parse("1900/01/01"))
                {
                    CreatedDate = DateTime.Parse("1900/01/01");
                }
                if (EditDate < DateTime.Parse("1900/01/01"))
                {
                    EditDate = DateTime.Parse("1900/01/01");
                }

                sqlManager.ExcecuteNonQuery("AddUpdateMasterCIDBGradingInformation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCIDBGradingInformationID", SqlDbType.Int, MasterCIDBGradingInformationID),
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                    SQL.SQLParameter("ContractorName", SqlDbType.VarChar, ContractorName ?? ""),
                    SQL.SQLParameter("ContractorCRSNumber", SqlDbType.VarChar, ContractorCRSNumber ?? ""),
                    SQL.SQLParameter("ContractorRegistrationNumber", SqlDbType.VarChar, ContractorRegistrationNumber ?? ""),
                    SQL.SQLParameter("ProvinceText", SqlDbType.VarChar, ProvinceText ?? ""),
                    SQL.SQLParameter("ContactPersonName", SqlDbType.VarChar, ContactPersonName ?? ""),
                    SQL.SQLParameter("ContactPersonEmailAddress", SqlDbType.VarChar, ContactPersonEmailAddress ?? ""),
                    SQL.SQLParameter("ContactPersonTelephone", SqlDbType.VarChar, ContactPersonTelephone ?? ""),
                    SQL.SQLParameter("Action", SqlDbType.VarChar, Action ?? ""),
                    SQL.SQLParameter("IsPotentiallyEmerging", SqlDbType.Bit, IsPotentiallyEmerging),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCIDBGradingInformation.AddUpdateMasterCIDBGradingInformation");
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
                sqlManager.ExcecuteNonQuery("DeleteMasterCIDBGradingInformation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterAccreditationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkOrganOfStateUser.DeleteMasterCIDBGradingInformation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}
