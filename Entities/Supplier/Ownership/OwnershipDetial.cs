using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Framework;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Ownership
{
    public class Ownership : EntityBase
    {
        #region Properties
        public int RequestID;
        public int OwnershipID { get; set; }
        public int? RequestOwnershipID { get; set; }
        public int SupplierIdentificationID { get; set; }
        public int MasterOwnershipID { get; set; }
        
        public int DirectorTypeID { get; set; }
        public int CountryID { get; set; }
        public int IDTypeID { get; set; }
        public int DirectorStatusID { get; set; }
        public string IDNumber { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNUmber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermitNumber { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public DateTime AppointmentDate { get; set; }
        public bool IsActive { get; set; }

        //default SQL
        public int CeatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public DateTime SubmitDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestOwnership
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestOwnershipDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RequestOwnershipID = dt.GetDataCellValue(0, "RequestOwnershipID").ToInt32();
                    DirectorTypeID = dt.GetDataCellValue(0, "DirectorTypeID").ToInt32();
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
                    MasterOwnershipID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnership.GetRequestOwnershipDetails");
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
        public void DeleteOwnershipRequest()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                });

                sqlManager.ExcecuteNonQuery("DeleteLinkRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                });

                sqlManager.ExcecuteNonQuery("DeleteRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnership.DeleteRequestOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestOwnership
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestOwnership2", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNUmber", SqlDbType.VarChar, ForeignIDNUmber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("AppointmentDate", SqlDbType.DateTime, AppointmentDate),
                    SQL.SQLParameter("CeatedUserID", SqlDbType.Int, CeatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
                    SQL.SQLParameter("RequestOwnershipIDOutput", SqlDbType.Int, 4, ParameterDirection.Output),
                     SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestOwnershipIDOutput"].Value != DBNull.Value)
                        {
                            RequestOwnershipID = (int)sqlManager.CurrentCommand.Parameters["RequestOwnershipIDOutput"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnership.AddUpdateRequestOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        /// <summary>
        /// Inserts or updates the specified RequestOwnership
        /// </summary>
        public void UpdateRequestOwnership()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateRequestOwnership", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestOwnershipID", SqlDbType.Int, RequestOwnershipID),
                    SQL.SQLParameter("DirectorTypeID", SqlDbType.Int, DirectorTypeID),
                    SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("DirectorStatusID", SqlDbType.Int, DirectorStatusID),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("SAIDNumber", SqlDbType.VarChar, SAIDNumber),
                    SQL.SQLParameter("ForeignIDNUmber", SqlDbType.VarChar, ForeignIDNUmber),
                    SQL.SQLParameter("ForeignPassportNumber", SqlDbType.VarChar, ForeignPassportNumber),
                    SQL.SQLParameter("WorkPermitNumber", SqlDbType.VarChar, WorkPermitNumber),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("AppointmentDate", SqlDbType.DateTime, AppointmentDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.RequestOwnership.UpdateRequestOwnership");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}