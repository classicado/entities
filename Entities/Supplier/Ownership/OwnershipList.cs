using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Base;
using CentralSupplierDatabase.Models;
using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using System.ComponentModel.DataAnnotations;

namespace CentralSupplierDatabase.Entities
{
    public class MyDirectors : EntityBase
    {
        #region Properties
        public int RequestID;
        public int DirectorID { get; set; }
        public int MasterDirectorID { get; set; }
        public int RequestDirectorID { get; set; }
        public bool IsActive { get; set; }
        public string Surname { get; set; }
        public string Name { get; set; }
        public int IDTypeID { get; set; }
        public string IDType { get; set; }
        public string IDNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNUmber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string SACompanyRegistrationNumber { get; set; }
        public string SATrustNumber { get; set; }
        public string NonProfitOrganisationNumber { get; set; }
        public string CIPCOriginalNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public string DirectorType { get; set; }
        public string DirectorStatus { get; set; }
        public DateTime AppointmentDate { get; set; }
        public string RequestStatus { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int UserID { get; set; }
        public DateTime LastValidationDate { get; set; }
        public bool CanDelete { get; set; }
        public string DirectorStatusTypeName { get; set; }
        public string DirectorStatusTypeCode { get; set; }
        public string IDTypeName { get; set; }
        public string IDTypeCode { get; set; }
        public string CountryTypeName { get; set; }
        public string CountryTypeCode { get; set; }
        public string DirectorTypeName { get; set; }
        public string DirectorTypeCode { get; set; }
        public bool GovernmentEmployee { get; set; }
        public bool Restricted { get; set; }
        public string IsRestrictedSupplier { get; set; }
        public string IsRestrictedDirector { get; set; }
        public string RestrictionType { get; set; }
        public int DirectorStatusId { get; set; }
        public int RequestAddressID { get; set; }
        public int MasterAddressID { get; set; }
        public bool IsSIImport { get; set; }
        public bool IsOwner { get; set; }
        public string CellphoneNumber { get; set; }
        public string Email { get; set; }
        public int GenderID { get; set; }
        public int EthnicGroupID { get; set; }
        public decimal OwnershipPercentage { get; set; }
        public int SuburbID { get; set; }
        public string SuburbName { get; set; }

        public string DoctorsName { get; set; }

        public string DoctorsSurname { get; set; }

        public string PracticeNumber { get; set; }

        public string ForceNumber { get; set; }

        public string IDMilitaryNumber { get; set; }

        public DateTime DateIssued { get; set; }

        public DateTime DRDateIssue { get; set; }

        #endregion Properties

        #region Select Methods
        /// <summary>
        /// Selects the details for the specified O
        /// </summary>
        /// <returns></returns>
        public List<MyDirectors> GetListSearch(int? ID, int? MasterID)
        {
            List<MyDirectors> list = new List<MyDirectors>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOwnershipListRM", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, ID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MyDirectors
                            {
                                RequestDirectorID = d.Field<int>("RequestOwnershipID"),
                                DirectorID = d.Field<int>("RequestOwnershipID"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                IDType = d.Field<string>("IDType"),
                                IDNumber = DetermineIDNumber(d.Field<int>("IDTypeID"), d.Field<string>("IDNumber"), d.Field<string>("SAIDNumber"), d.Field<string>("ForeignIDNUmber"), d.Field<string>("ForeignPassportNumber")),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNUmber = d.Field<string>("ForeignIDNUmber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                SACompanyRegistrationNumber = d.Field<string>("SACompanyRegistrationNumber"),
                                SATrustNumber = d.Field<string>("SATrustNumber"),
                                NonProfitOrganisationNumber = d.Field<string>("NonProfitOrganisationNumber"),
                                CIPCOriginalNumber = d.Field<string>("CIPCOriginalNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermitNumber"),
                                Surname = d.Field<string>("Surname"),
                                Name = d.Field<string>("Name"),
                                DirectorType = d.Field<string>("DirectorType"),
                                DirectorStatus = d.Field<string>("DirectorStatus"),
                                DirectorStatusId = d.Field<int>("DirectorStatusID"),
                                AppointmentDate = d.Field<DateTime>("AppointmentDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                RequestStatus = d.Field<string>("RequestStatus"),
                                RequestID = d.Field<int>("RequestID"),
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                CanDelete = d.Field<bool>("CanDelete"),
                                EditUserID = d.Field<int>("EditUserID"),
                                LastValidationDate = d.Field<DateTime>("LastValidationDate"),
                                GovernmentEmployee = d.Field<bool>("GovernmentEmployee"),
                                Restricted = d.Field<bool>("Restricted"),
                                IsRestrictedSupplier = d.Field<string>("isRestrictedSupplier"),
                                IsRestrictedDirector = d.Field<string>("isRestrictedDirector"),
                                RestrictionType = d.Field<string>("RestrictionType"),
                                SuburbID = d.Field<int>("SuburbID"),
                                SuburbName = d.Field<string>("SuburbName"),
                                IsSIImport = d.Field<bool>("IsSIImport"),
                                IsOwner = d.Field<bool>("IsOwner"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                Email = d.Field<string>("Email"),
                                GenderID = d.Field<int>("GenderID"),
                                EthnicGroupID = d.Field<int>("EthnicGroupID"),
                                OwnershipPercentage = d.Field<decimal>("OwnershipPercentage"),                                
                                ForceNumber = d.Field<string>("ForceNumber"),
                                IDMilitaryNumber = d.Field<string>("IDMilitaryNumber"),
                                DoctorsName = d.Field<string>("DoctorsName"),
                                DoctorsSurname = d.Field<string>("DoctorsSurname"),
                                PracticeNumber = d.Field<string>("PracticeNumber"),                                
                                DateIssued = d.Field<DateTime>("DateIssued"),
                                DRDateIssue = d.Field<DateTime>("DRDateIssued")
                            }).ToList();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        private string DetermineIDNumber(int idTypeID, string idNumber, string saIDNumber, string foreignIDNUmber, string foreignPassportNumber)
        {
            if (string.IsNullOrEmpty(idNumber))
            {
                if (idTypeID == (int)PublicEnums.IdentificationType.SAIDNumber) { idNumber = saIDNumber; }
                else
                    if (idTypeID == (int)PublicEnums.IdentificationType.ForeignIDNumber) { idNumber = foreignIDNUmber; }
                else
                    if (idTypeID == (int)PublicEnums.IdentificationType.ForeignPassportNumber) { idNumber = foreignPassportNumber; }
            }

            return idNumber;
        }

        public List<MyDirectors> GetMasterSupplierDirectorDetails(string SupplierNumber)
        {
            var list = new List<MyDirectors>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MyDirectors
                            {
                                MasterDirectorID = d.Field<int>("MasterOwnershipID"),
                                DirectorTypeCode = d.Field<string>("DirectorTypeCode"),
                                DirectorTypeName = d.Field<string>("DirectorTypeName"),
                                CountryTypeCode = d.Field<string>("CountryTypeCode"),
                                CountryTypeName = d.Field<string>("CountryTypeName"),
                                IDTypeCode = d.Field<string>("IDTypeCode"),
                                IDTypeName = d.Field<string>("IDTypeName"),
                                DirectorStatusTypeCode = d.Field<string>("DirectorStatusTypeCode"),
                                DirectorStatusTypeName = d.Field<string>("DirectorStatusTypeName"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNUmber = d.Field<string>("ForeignIDNUmber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermitNumber"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                AppointmentDate = d.Field<DateTime>("AppointmentDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                LastValidationDate = d.Field<DateTime>("LastVerificationDate"),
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
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetMasterSupplierDirectorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public OwnershipPercentageDetailsResponse GetMasterSupplierOwnershipPercentageDetails(string SupplierNumber)
        {
            OwnershipPercentageDetailsResponse response = new OwnershipPercentageDetailsResponse();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterOwnershipPercentageDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    response.BlackOwnershipPer = (dt.Rows[0]["BlackOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackOwnership"));
                    response.BlackWomanOwnershipPer = (dt.Rows[0]["BlackWomanOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackWomanOwnership"));
                    response.BlackYouthOwnershipPer = (dt.Rows[0]["BlackYouthOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackYouthOwnership"));
                    response.BlackMilitaryVeteranOwnershipPer = (dt.Rows[0]["MilitaryVeterans"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "MilitaryVeterans"));
                    response.BlackDisabledOwnershipPer = (dt.Rows[0]["PeopleWithDisability"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "PeopleWithDisability"));
                    response.BlackRuralOrTownship = (dt.Rows[0]["BlackRuralOrTownship"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackRuralOrTownship"));
                    //response.ForeignOwnershipPer = (dt.Rows[0]["ForeignOwnershipPer"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ForeignOwnershipPer"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetMasterSupplierDirectorDetailsCompliance");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }

        public OwnershipPercentageDetailsResponse GetMasterSupplierOwnershipPercentageDetailsV3(string SupplierNumber)
        {
            OwnershipPercentageDetailsResponse response = new OwnershipPercentageDetailsResponse();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterOwnershipPercentageDetailsBySupplierNumber", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    response.BlackOwnershipPer = (dt.Rows[0]["BlackOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackOwnership"));
                    response.BlackWomanOwnershipPer = (dt.Rows[0]["BlackWomanOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackWomanOwnership"));
                    response.BlackYouthOwnershipPer = (dt.Rows[0]["BlackYouthOwnership"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackYouthOwnership"));
                    response.BlackMilitaryVeteranOwnershipPer = (dt.Rows[0]["MilitaryVeterans"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "MilitaryVeterans"));
                    response.BlackDisabledOwnershipPer = (dt.Rows[0]["PeopleWithDisability"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "PeopleWithDisability"));
                    response.ForeignOwnershipPer = (dt.Rows[0]["ForeignOwnershipPer"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "ForeignOwnershipPer"));
                    response.BlackRuralOrTownship = (dt.Rows[0]["BlackRuralOrTownship"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "BlackRuralOrTownship"));
                    response.OwnedByPeople = (dt.Rows[0]["OwnedByPeople"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnedByPeople"));
                    response.OwnedByWoman = (dt.Rows[0]["OwnedByWoman"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnedByWoman"));
                    response.OwnedByYouth = (dt.Rows[0]["OwnedByYouth"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnedByYouth"));
                    response.OwnedByDisabled = (dt.Rows[0]["OwnedByDisabled"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnedByDisabled"));
                    response.OwnedByMilitaryVeterans = (dt.Rows[0]["OwnedByMilitaryVeterans"] == DBNull.Value) ? 0 : decimal.Parse(dt.GetDataCellValue(0, "OwnedByMilitaryVeterans"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetMasterSupplierDirectorDetailsCompliance");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }
        public List<SupplierDirectorV2> GetMasterSupplierDirectorDetailsV2(string SupplierNumber)
        {
            List<SupplierDirectorV2> list = new List<SupplierDirectorV2>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("OOSGetMasterOwnershipDetailsBySupplierNumberV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SupplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierDirectorV2
                            {
                                DirectorID = d.Field<int>("DirectorID"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                AppointmentDate = d.Field<DateTime>("AppointmentDate"),
                                IsActive = d.Field<bool>("IsActive"),
                                CountryTypeCode = d.Field<string>("CountryTypeCode"),
                                IDTypeCode = d.Field<string>("IDTypeCode"),
                                DirectorStatusTypeCode = d.Field<string>("DirectorStatusTypeCode"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNUmber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermitNumber"),
                                LastVerificationDate = d.Field<DateTime>("LastVerificationDate"),
                                IsOwner = d.Field<bool>("IsOwner"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                GenderCode = d.Field<string>("GenderCode"),
                                GenderID = d.Field<int>("GenderID"),
                                EthnicGroupCode = d.Field<string>("EthnicGroupCode"),
                                EthnicGroupID = d.Field<int>("EthnicGroupID"),
                                OwnershipPercentage = d.Field<decimal>("OwnershipPercentage"),
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                DemographicsID = d.Field<int>("DemographicsID"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetMasterSupplierDirectorDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public DirectorDetailResponse GetMasterSupplierDirectorDetailsCompliance(int? ID, int? MasterID)
        {
            DirectorDetailResponse response = new DirectorDetailResponse();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierOwnershipListRM", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, ID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterID)
                });

                if (dt.Rows.Count > 0)
                {
                    response.RequestDirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    response.DirectorID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    response.IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    response.IDType = dt.GetDataCellValue(0, "IDType");
                    response.SAIDNumber = dt.GetDataCellValue(0, "SAIDNumber");
                    response.ForeignIDNUmber = dt.GetDataCellValue(0, "ForeignIDNUmber");
                    response.ForeignPassportNumber = dt.GetDataCellValue(0, "ForeignPassportNumber");
                    response.WorkPermitNumber = dt.GetDataCellValue(0, "WorkPermitNumber");
                    response.Surname = dt.GetDataCellValue(0, "Surname");
                    response.Name = dt.GetDataCellValue(0, "Name");
                    response.DirectorType = dt.GetDataCellValue(0, "DirectorType");
                    response.DirectorStatus = dt.GetDataCellValue(0, "DirectorStatus");
                    response.DirectorStatusId = dt.GetDataCellValue(0, "DirectorStatusID").ToInt32();
                    response.AppointmentDate = dt.GetDataCellValue(0, "AppointmentDate").ToDateTime();
                    response.IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    response.RequestStatus = dt.GetDataCellValue(0, "RequestStatus");
                    response.RequestID = dt.GetDataCellValue(0, "RequestID").ToInt32();
                    response.MasterDirectorID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    response.CanDelete = dt.GetDataCellValue(0, "CanDelete").ToBoolean();
                    response.EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    response.LastValidationDate = dt.GetDataCellValue(0, "LastValidationDate").ToDateTime();
                    response.GovernmentEmployee = dt.GetDataCellValue(0, "GovernmentEmployee").ToBoolean();
                    response.Restricted = dt.GetDataCellValue(0, "Restricted").ToBoolean();
                    response.IsRestrictedSupplier = dt.GetDataCellValue(0, "isRestrictedSupplier");
                    response.IsRestrictedDirector = dt.GetDataCellValue(0, "isRestrictedDirector");
                    response.RestrictionType = dt.GetDataCellValue(0, "RestrictionType");
                    response.SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    response.SuburbName = dt.GetDataCellValue(0, "SuburbName");
                    response.IsSIImport = dt.GetDataCellValue(0, "IsSIImport").ToBoolean();
                    response.IsOwner = dt.GetDataCellValue(0, "IsOwner").ToBoolean();
                    response.CellphoneNumber = dt.GetDataCellValue(0, "CellphoneNumber");
                    response.Email = dt.GetDataCellValue(0, "Email");
                    response.GenderID = dt.GetDataCellValue(0, "GenderID").ToInt32();
                    response.EthnicGroupID = dt.GetDataCellValue(0, "EthnicGroupID").ToInt32();
                    response.OwnershipPercentage = decimal.Parse(dt.GetDataCellValue(0, "OwnershipPercentage"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetMasterSupplierDirectorDetailsCompliance");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return response;
        }

        public List<PossibleCollutionData> GetCollidingDirectorMembers(int rfqId, string supplierNumber)
        {
            List<PossibleCollutionData> list = new List<PossibleCollutionData>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPossibleCollusion", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@RFQId", SqlDbType.Int, rfqId),
                    SQL.SQLParameter("@SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new PossibleCollutionData
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                Identification = d.Field<string>("IDNumber"),
                                IDType = d.Field<string>("IDTypeDesc"),
                                Name = d.Field<string>("Name"),
                                Direction = d.Field<string>("Direction")
                            }).ToList();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Directors.MyDirectors.GetCollidingDirectorMembers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion Select Mehtods
    }
}
