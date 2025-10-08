using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using CentralSupplierDatabase.Framework;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Ownership
{
    public class MasterDirector : EntityBase
    {
        #region Properties
        public int MasterDirectorID { get; set; }
        public int DirectorTypeID { get; set; }
        public int CountryID { get; set; }
        public int IDTypeID { get; set; }
        public int DirectorStatusID { get; set; }
        public string IDNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNUmber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string SACompanyRegistrationNumber { get; set; }
        public string CIPCOriginalNumber { get; set; }
        public string SATrustNumber { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public DateTime AppointmentDate { get; set; }
        public bool IsActive { get; set; }
        public int CeatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string RequestStatus { get; set; }
        public string DirectorType { get; set; }
        public DateTime LastValidationDate { get; set; }
        public bool RecordExists { get; set; }
        public int SuburbID { get; set; }
        public string SuburbName { get; set; }
        public bool IsSIImport { get; set; }
        public bool IsOwner { get; set; }
        public string CellphoneNumber { get; set; }
        public string Email { get; set; }
        public int GenderID { get; set; }
        public int EthnicGroupID { get; set; }
        public decimal OwnershipPercentage { get; set; }
        public string ForceNumber { get; set; }
        public string IDMilitaryNumber { get; set; }
        public string DoctorsName { get; set; }
        public string DoctorsSurname { get; set; }
        public string PracticeNumber { get; set; }
        public DateTime DateIssued { get; set; }
        public DateTime DRDateIssue { get; set; }
        public int SupportingDocumentTypeID { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterOwnership
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID)
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;

                    MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    DirectorStatusID = dt.GetDataCellValue(0, "DirectorStatusID").ToInt32();
                    IDNumber = dt.GetDataCellValue(0, "IDNumber");
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNUmber = dt.GetDataCellValue(0, "ForeignIDNUmber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    AppointmentDate = dt.GetDataCellValue(0, "AppointmentDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    CeatedUserID = dt.GetDataCellValue(0, "CeatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierID").ToInt32();
                    DirectorType = dt.GetDataCellValue(0, "DirectorType");
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();

                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    SuburbName = dt.GetDataCellValue(0, "SuburbName");
                    IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                    IsOwner = dt.GetDataCellValue(0, "IsOwner").ToBoolean();
                    CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    Email = dt.GetDataCellValue(0, "Email");
                    GenderID = dt.GetDataCellValue(0, "GenderID").ToInt32();
                    EthnicGroupID = dt.GetDataCellValue(0, "EthnicGroupID").ToInt32();
                    OwnershipPercentage = decimal.Parse(dt.GetDataCellValue(0, "OwnershipPercentage"));
                    SACompanyRegistrationNumber = dt.GetDataCellValue(0, "SACompanyRegistrationNumber");
                    SATrustNumber = dt.GetDataCellValue(0, "SATrustNumber");
                    NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    CIPCOriginalNumber = dt.GetDataCellValue(0, "CIPCOriginalNumber");
                    ForceNumber = dt.GetDataCellValue(0, "ForceNumber");
                    IDMilitaryNumber = dt.GetDataCellValue(0, "IDMilitaryNumber");
                    DoctorsName = dt.GetDataCellValue(0, "DoctorsName");
                    DoctorsSurname = dt.GetDataCellValue(0, "DoctorsSurname");
                    PracticeNumber = dt.GetDataCellValue(0, "PracticeNumber");
                    DateIssued = dt.GetDataCellValue(0, "DateIssued").ToDateTime();
                    DRDateIssue = dt.GetDataCellValue(0, "DRDateIssued").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnership.SelectMasterOwnershipDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<int> GetDirectorTypes()
        {
            List<int> list = new List<int>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterDirectorTypes", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterDirectoryID", SqlDbType.Int, MasterDirectorID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable() select d.Field<int>("DirectorTypeID")).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnership.GetDirectorTypes");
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
        /// Inserts or updates the specified MasterOwnership
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNUmber", SqlDbType.VarChar, ForeignIDNUmber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("SACompanyRegistrationNumber", SqlDbType.VarChar, SACompanyRegistrationNumber),
                    SQL.SQLParameter("SATrustNumber", SqlDbType.VarChar, SATrustNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisationNumber),
                    SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("AppointmentDate", SqlDbType.DateTime, AppointmentDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CeatedUserID", SqlDbType.Int, CeatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("MasterOwnershipIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("IsSIImport", SqlDbType.Bit, IsSIImport),
                    SQL.SQLParameter("IsOwner", SqlDbType.Bit, IsOwner),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID),
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID),
                    SQL.SQLParameter("OwnershipPercentage", SqlDbType.Float, OwnershipPercentage),
                    SQL.SQLParameter("ForceNumber", SqlDbType.VarChar, ForceNumber),
                    SQL.SQLParameter("IDMilitaryNumber", SqlDbType.VarChar, IDMilitaryNumber),
                    SQL.SQLParameter("DoctorsName", SqlDbType.VarChar, DoctorsSurname),
                    SQL.SQLParameter("DoctorsSurname", SqlDbType.VarChar, DoctorsSurname),
                    SQL.SQLParameter("PracticeNumber", SqlDbType.VarChar, PracticeNumber),
                    SQL.SQLParameter("DateIssued", SqlDbType.DateTime, DateIssued.NormalizeDateTime()),
                    SQL.SQLParameter("DRDateIssued", SqlDbType.DateTime, DRDateIssue.NormalizeDateTime())
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterOwnershipIDOut"].Value != DBNull.Value) MasterDirectorID = (int)sqlManager.CurrentCommand.Parameters["MasterOwnershipIDOut"].Value;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnership.InsertUpdateMasterOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterOwnership
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.MasterOwnership.DeleteMasterOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}