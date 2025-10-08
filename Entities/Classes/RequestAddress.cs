using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class RequestAddress : EntityBase
    {
        #region Properties

        public int RequestAddressID { get; set; }
        public int AddressTypeID { get; set; }
        public bool IsPreferred { get; set; }
        public string OfficeBuildingNoBoxNo { get; set; }
        public string AddressLine { get; set; }
        public int SuburbID { get; set; }
        public int ProvinceID { get; set; }
        public int MunicipalityID { get; set; }
        public int CityID { get; set; }
        public string PostalCodeID { get; set; }
        public int CountryID { get; set; }
        public bool PhysicalIsPostal { get; set; }
        public bool PhysicalIsDelivery { get; set; }
        public bool PhysicalIsVisit { get; set; }
        public bool PhysicalIsPayment { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int WardID { get; set; }
        public int MasterAddressID { get; set; }
        public int DetailState { get; set; }
        public int DetailID { get; set; }
        public bool IsDuplicate { get; set; }
        public DateTime SubmitDate { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRequestAddress
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestAddressDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});

                if (dt.Rows.Count > 0)
                {
                    RequestAddressID = dt.GetDataCellValue(0, "RequestAddressID").ToInt32();
                    AddressTypeID = dt.GetDataCellValue(0, "AddressTypeID").ToInt32();
                    IsPreferred = dt.GetDataCellValue(0, "IsPreferred").ToBoolean();
                    OfficeBuildingNoBoxNo = dt.GetDataCellValue(0, "OfficeBuildingNoBoxNo");
                    AddressLine = dt.GetDataCellValue(0, "AddressLine");
                    SuburbID = dt.GetDataCellValue(0, "SuburbID").ToInt32();
                    ProvinceID = dt.GetDataCellValue(0, "ProvinceID").ToInt32();
                    MunicipalityID = dt.GetDataCellValue(0, "MunicipalityID").ToInt32();
                    CityID = dt.GetDataCellValue(0, "CityID").ToInt32();
                    PostalCodeID = dt.GetDataCellValue(0, "PostalCodeID").ToString();
                    CountryID = dt.GetDataCellValue(0, "CountryID").ToInt32();
                    PhysicalIsPostal = dt.GetDataCellValue(0, "PhysicalIsPostal").ToBoolean();
                    PhysicalIsDelivery = dt.GetDataCellValue(0, "PhysicalIsDelivery").ToBoolean();
                    PhysicalIsVisit = dt.GetDataCellValue(0, "PhysicalIsVisit").ToBoolean();
                    PhysicalIsPayment = dt.GetDataCellValue(0, "PhysicalIsPayment").ToBoolean();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    MasterAddressID = dt.GetDataCellValue(0, "MasterAddressID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetRequestAddressDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RequestAddress for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RequestAddress> GetListSearch(string searchValue)
        {
            List<RequestAddress> list = new List<RequestAddress>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestAddressListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestAddress
                            {
                                RequestAddressID = d.Field<int>("RequestAddressID"),
                                AddressTypeID = d.Field<int>("AddressTypeID"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                OfficeBuildingNoBoxNo = d.Field<string>("OfficeBuildingNoBoxNo"),
                                AddressLine = d.Field<string>("AddressLine"),
                                SuburbID = d.Field<int>("Suburb"),
                                ProvinceID = d.Field<int>("ProvinceID"),
                                MunicipalityID = d.Field<int>("MunicipalityID"),
                                CityID = d.Field<int>("CityID"),
                                PostalCodeID = d.Field<string>("PostalCodeID"),
                                CountryID = d.Field<int>("CountryID"),
                                PhysicalIsPostal = d.Field<bool>("PhysicalIsPostal"),
                                PhysicalIsDelivery = d.Field<bool>("PhysicalIsDelivery"),
                                PhysicalIsVisit = d.Field<bool>("PhysicalIsVisit"),
                                PhysicalIsPayment = d.Field<bool>("PhysicalIsPayment"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),

                            }).ToList<RequestAddress>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetRequestAddressListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="searchValue"></param>
        /// <returns></returns>
        public List<RequestAddress> GetAddressRequestDetailRecords(int reqID)
        {
            List<RequestAddress> list = new List<RequestAddress>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAddressRequestDetailRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestID", SqlDbType.Int,reqID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestAddress
                            {
                                RequestAddressID = d.Field<int>("RequestAddressID"),
                                DetailID = d.Field<int>("RequestDetailID"),
                                DetailState = d.Field<int>("DetailsState")

                            }).ToList<RequestAddress>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetRequestAddressListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void GetRequestAddressSuburbExists(int RequestSupplierIdentificationID, int MasterSupplierIdentificationID, int AddressTypeID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAddressExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.VarChar, MasterAddressID), 
                    SQL.SQLParameter("RequestAddressID", SqlDbType.VarChar, RequestAddressID),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID), 
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID)
                });
                    
                if (dt.Rows.Count > 0)
                {
                    IsDuplicate = dt.GetDataCellValue(0, "IsDuplicate").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.GetRequestAddressSuburbExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void CheckIfAddressAlreadyExists(int RequestSupplierIdentificationID, int MasterSupplierIdentificationID, int AddressTypeID,string addressLine1,string addressLine2,int provinceId,int countryId)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAddressExistsV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.VarChar, MasterAddressID),
                    SQL.SQLParameter("RequestAddressID", SqlDbType.VarChar, RequestAddressID),
                    SQL.SQLParameter("SuburbID", SqlDbType.Int, SuburbID),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
                    SQL.SQLParameter("AddressLine1", SqlDbType.NVarChar, addressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.NVarChar, addressLine2),
                    SQL.SQLParameter("ProvinceId", SqlDbType.Int, provinceId),
                    SQL.SQLParameter("CountryId", SqlDbType.Int, countryId)
                });

                if (dt.Rows.Count > 0)
                {
                    IsDuplicate = dt.GetDataCellValue(0, "IsDuplicate").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.CheckIfAddressAlreadyExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public bool IsCIPCAddressRecordAlreadyExists(CIPCAddressDuplicateCheck model)
        {
            bool isDuplicate = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("IsCIPCAddressExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, model.RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, model.MasterSupplierIdentificationID),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, model.AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, model.AddressLine2),
                    SQL.SQLParameter("AddressTypeID", SqlDbType.Int, model.AddressTypeID),
                    SQL.SQLParameter("AddressSource", SqlDbType.VarChar, model.AddressSource),
                    SQL.SQLParameter("RequestAddressID", SqlDbType.Int, model.RequestAddressID),
                    SQL.SQLParameter("MasterAddressID", SqlDbType.Int, model.MasterAddressID)
                });

                if (dt.Rows.Count > 0)
                {
                    isDuplicate = true;
                }
                else
                {
                    isDuplicate = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.IsCIPCAddressRecordAlreadyExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return isDuplicate;
        }

        public bool IsCIPCAddressRecordExists(AddressDuplicateCheck model)
        {
            bool isDuplicate = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCIPCAddressExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, model.RequestID),
                    SQL.SQLParameter("RequestDetailActionID", SqlDbType.Int, model.RequestDetailActionID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, model.RequestStateID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, model.CreatedUserID)
                });

                if (dt.Rows.Count > 0)
                {
                    isDuplicate = true;
                }
                else
                {
                    isDuplicate = false;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.IsCIPCAddressRecordExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return isDuplicate;
        }

        public DataRow GetAddressesForTheSameSupplier(AddressDuplicateCheck model)
        {
            DataRow addressesDataRow = null;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCIPCAddressExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, model.RequestID),
                    SQL.SQLParameter("RequestDetailActionID", SqlDbType.Int, model.RequestDetailActionID),
                    SQL.SQLParameter("RequestStateID", SqlDbType.Int, model.RequestStateID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, model.CreatedUserID)
                });

                addressesDataRow = dt.Rows[0];
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.IsCIPCAddressRecordExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return addressesDataRow;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified RequestAddress
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>()
				{
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID),
					SQL.SQLParameter("AddressTypeID", SqlDbType.Int, AddressTypeID),
					SQL.SQLParameter("IsPreferred", SqlDbType.Bit, IsPreferred),
					SQL.SQLParameter("OfficeBuildingNoBoxNo", SqlDbType.VarChar, OfficeBuildingNoBoxNo),
					SQL.SQLParameter("AddressLine", SqlDbType.VarChar, AddressLine),
					SQL.SQLParameter("Suburb", SqlDbType.Int, SuburbID),
					SQL.SQLParameter("ProvinceID", SqlDbType.Int, ProvinceID),
					SQL.SQLParameter("MunicipalityID", SqlDbType.Int, MunicipalityID),
					SQL.SQLParameter("CityID", SqlDbType.Int, CityID),
					SQL.SQLParameter("PostalCodeID", SqlDbType.Int, PostalCodeID),
					SQL.SQLParameter("CountryID", SqlDbType.Int, CountryID),
					SQL.SQLParameter("PhysicalIsPostal", SqlDbType.Bit, PhysicalIsPostal),
					SQL.SQLParameter("PhysicalIsDelivery", SqlDbType.Bit, PhysicalIsDelivery),
					SQL.SQLParameter("PhysicalIsVisit", SqlDbType.Bit, PhysicalIsVisit),
					SQL.SQLParameter("PhysicalIsPayment", SqlDbType.Bit, PhysicalIsPayment),
					SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
					SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
					SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
					SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
					SQL.SQLParameter("RequestAddressIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RequestAddressIDOut"].Value != DBNull.Value)
                    {
                        RequestAddressID = (int)sqlManager.CurrentCommand.Parameters["RequestAddressIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.AddUpdateRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestAddress
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRequestAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestAddressID", SqlDbType.Int, RequestAddressID)
				});
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestAddress.DeleteRequestAddress");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}