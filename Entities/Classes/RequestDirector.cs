using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class RequestDirector : EntityBase
    {
        #region Properties
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestId { get; set; }
        public string RequestStatus { get; set; }
        public int RequestDetailID { get; set; }
        public int RequestDirectorID { get; set; }
        public int SupplierIdentificationID { get; set; }
        public int MasterDirectorID { get; set; }
        public int IDTypeID { get; set; }
        public string IDNumber { get; set; }
        public string CIPCOriginalNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNUmber { get; set; }
        public string SACompanyRegistrationNumber { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public string SATrustNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public int CountryID { get; set; }
        public string CountryCode { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public int DirectorTypeID { get; set; }
        public int DirectorStatusID { get; set; }
        public DateTime AppointmentDate { get; set; }
        public bool IsActive { get; set; }
        public int CeatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public string DirectorType { get; set; }
        public DateTime LastValidationDate { get; set; }
        public List<int> DirectorTypeIds { get; set; }
        public int SuburbID { get; set; }
        public string SuburbName { get; set; }
        public bool IsSIImport { get; set; }
        public bool IsOwner { get; set; }
        public string CellphoneNumber { get; set; }
        public string Email { get; set; }
        public int GenderID { get; set; }
        public int EthnicGroupID { get; set; }
        public decimal OwnershipPercentage { get; set; }
        public DateTime SubmitDate { get; set; }

        public string ForceNumber { get; set; }
        public string IDMilitaryNumber { get; set; }
        public string DoctorsName { get; set; }
        public string DoctorsSurname { get; set; }
        public string PracticeNumber { get; set; }
        public DateTime DateIssued { get; set; }

        public DateTime DRDateIssue { get; set; }
        #endregion

        #region Select Methods
        /// <summary>
        /// Selects the details for the specifiedRequestOwnership
        /// </summary>
        /// <returns></returns>
        public void GetRequestDirectorDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipDetails2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });

                if (dt.Rows.Count > 0)
                {

                    RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    DirectorStatusID = dt.GetDataCellValue(0, "DirectorStatusID").ToInt32();
                    IDNumber = dt.GetDataCellValue(0, "IDNumber");
                    SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    ForeignIDNUmber = dt.GetDataCellValue(0, "ForeignIDNUmber");
                    ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    SACompanyRegistrationNumber = dt.GetDataCellValue(0, "SACompanyRegistrationNumber");
                    SATrustNumber = dt.GetDataCellValue(0, "SATrustNumber");
                    NonProfitOrganisationNumber = dt.GetDataCellValue(0, "NonProfitOrganisationNumber");
                    CIPCOriginalNumber = dt.GetDataCellValue(0, "CIPCOriginalNumber");
                    WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    AppointmentDate = dt.GetDataCellValue(0, "AppointmentDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    CeatedUserID = dt.GetDataCellValue(0, "CeatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                    RequestDetailID = dt.GetDataCellValue(0, "RequestDetailID").ToInt32();
                    DirectorType = dt.GetDataCellValue(0, "DirectorType");
                    RequestSupplierIdentificationID = dt.GetDataCellValue(0, "RequestSupplierIdentificationID").ToInt32();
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
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetRequestDirectorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetDirectorsByIDNumber()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOwnershipByIDNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNUmber", SqlDbType.VarChar, ForeignIDNUmber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("SACompanyRegistrationNumber", SqlDbType.VarChar, SACompanyRegistrationNumber),
                    SQL.SQLParameter("NonProfitOrganisationNumber", SqlDbType.VarChar, NonProfitOrganisationNumber),
                    SQL.SQLParameter("SATrustNumber", SqlDbType.VarChar, SATrustNumber),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetDirectorsByIDNumber");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        public void GetOwnershipIndividualSIImport()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOwnershipIndividualSIImport", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNUmber", SqlDbType.VarChar, ForeignIDNUmber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                });

                if (dt.Rows.Count > 0)
                {
                    RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetOwnershipIndividualSIImport");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<DirectorRequestDetail> GetDirectorsRequestDetailRecords()
        {
            var list = new List<DirectorRequestDetail>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipDetailRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new DirectorRequestDetail
                            {
                                RequestID = RequestId,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                RequestDirectorID = d.Field<int>("RequestOwnershipID"),
                                SubsetState = d.Field<int>("SubsetStateID")
                            }).ToList<DirectorRequestDetail>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetDirectorsRequestDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects a list of all RequestOwnership for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestDirector> GetMasterDirectors(int masterSupplierIdentificationID)
        {
            List<RequestDirector> list = new List<RequestDirector>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwners", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestDirector
                            {
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                CountryID = d.Field<int>("CountryID"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                DirectorStatusID = d.Field<int>("DirectorStatusID"),
                                IDNumber = d.Field<string>("IDNumber"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNUmber = d.Field<string>("ForeignIDNUmber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermitNumber"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                AppointmentDate = d.Field<DateTime>("AppointmentDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                CeatedUserID = d.Field<int>("CeatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                RequestStatus = d.Field<string>("RequestStatus"),
                                LastValidationDate = d.Field<DateTime>("LastValidationDate"),
                                SuburbID = d.Field<int>("SuburbID"),
                                SuburbName = d.Field<string>("SuburbName"),
                                IsSIImport = d.Field<bool>("IsSIImport"),
                                IsOwner = d.Field<bool>("IsOwner"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                Email = d.Field<string>("Email"),
                                GenderID = d.Field<int>("GenderID"),
                                EthnicGroupID = d.Field<int>("EthnicGroupID"),
                                OwnershipPercentage = d.Field<decimal>("OwnershipPercentage")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.GetMasterDirectors");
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
        /// Inserts or updates the specified RequestOwnership
        /// </summary>
        public void AddUpdateRequestDirector()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID),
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
                    SQL.SQLParameter("CIPCOriginalNumber", SqlDbType.VarChar, CIPCOriginalNumber),
                    SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("AppointmentDate", SqlDbType.DateTime, AppointmentDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("CeatedUserID", SqlDbType.Int, CeatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterDirectorID),
                    SQL.SQLParameter("LastValidationDate", SqlDbType.DateTime, LastValidationDate),
                    SQL.SQLParameter("RequestOwnershipIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("IsSIImport", SqlDbType.Bit, IsSIImport),
                    SQL.SQLParameter("IsOwner", SqlDbType.Bit, IsOwner),
                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID),
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID),
                    SQL.SQLParameter("OwnershipPercentage", SqlDbType.Float, OwnershipPercentage),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                    SQL.SQLParameter("ForceNumber", SqlDbType.VarChar, ForceNumber),
                    SQL.SQLParameter("IDMilitaryNumber", SqlDbType.VarChar, IDMilitaryNumber),
                    SQL.SQLParameter("DoctorsName", SqlDbType.VarChar, DoctorsName),
                    SQL.SQLParameter("DoctorsSurname", SqlDbType.VarChar, DoctorsSurname),
                    SQL.SQLParameter("PracticeNumber", SqlDbType.VarChar, PracticeNumber),
                    SQL.SQLParameter("DateIssued", SqlDbType.DateTime, DateIssued.NormalizeDateTime()),
                    SQL.SQLParameter("DRDateIssued", SqlDbType.DateTime, DRDateIssue.NormalizeDateTime())
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestOwnershipIDOut"].Value != DBNull.Value)
                    {
                        RequestDirectorID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.AddUpdateRequestDirector");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified MasterOwnership
        /// </summary>
        public void AddMasterDirector()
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
                    SQL.SQLParameter("CIPCOriginalNumber", SqlDbType.VarChar, CIPCOriginalNumber),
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
                    SQL.SQLParameter("DoctorsName", SqlDbType.VarChar, DoctorsName),
                    SQL.SQLParameter("DoctorsSurname", SqlDbType.VarChar, DoctorsSurname),
                    SQL.SQLParameter("PracticeNumber", SqlDbType.VarChar, PracticeNumber),
                    SQL.SQLParameter("DateIssued", SqlDbType.DateTime, DateIssued.NormalizeDateTime()),
                    SQL.SQLParameter("DRDateIssued", SqlDbType.DateTime, DRDateIssue.NormalizeDateTime())
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterOwnershipIDOut"].Value != DBNull.Value)
                    {
                        MasterDirectorID = (int)sqlManager.CurrentCommand.Parameters["MasterOwnershipIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.AddMasterDirector");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void SetDirectorsAsRemoved()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("SetRequestOwnersAsRemoved", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.SetDirectorsAsRemoved");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestOwnership
        /// </summary>
        public void DeleteRequestDirector()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierRequestFlags", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });

                sqlManager.ExcecuteNonQuery("DeleteLinkRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });

                sqlManager.ExcecuteNonQuery("DeleteRequestOwnershipDirectorType", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                       SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });

                sqlManager.ExcecuteNonQuery("DeleteRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestDirectorID)
                });


            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.DeleteRequestDirector");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteDirectorRequestFull()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestGovEmpDepByRequestSupplierIdentificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                    });

                sqlManager.ExcecuteNonQuery("DeleteSupplierRequestFlags", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });

                sqlManager.ExcecuteNonQuery("DeleteRequestOwnershipByRequestSupplierIdentificationID", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestOwnership.DeleteDirectorRequestFull");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}