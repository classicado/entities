using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;
using KooBoo.Framework;
using CentralSupplierDatabase.Models.Request;
using System.IO;
using System.Configuration;
using CentralSupplierDatabase.Models;

namespace CentralSupplierDatabase.Entities
{
    public class MySuppliers : EntityBase
    {
        #region Properties

        public int RequestID { get; set; }
        public int SupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int RequestSupplierIdentificationID { get; set; }
        public string SupplierRequestNumber { get; set; }
        public string SupplierNumber { get; set; }
        public string Status { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string IDType { get; set; }
        public string IDNUmber { get; set; }
        public int UserID { get; set; }
        public string SupplierType { get; set; }
        public string SecurityCode { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        public List<MySuppliers> GetListSearch(string searchValue)
        {
            List<MySuppliers> list = new List<MySuppliers>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSuppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID)
                });

                if (dt.Rows.Count > 0)
                {

                    list = (from d in dt.AsEnumerable()
                            select new MySuppliers
                            {
                                RequestID = d.Field<int>("RequestID"),
                                SupplierIdentificationID = d.Field<int>("SupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierRequestNumber = d.Field<string>("SupplierRequestNumber"),
                                Status = d.Field<string>("Status"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                IDType = d.Field<string>("IDType"),
                                IDNUmber = d.Field<string>("IDNUmber"),
                                SupplierType = d.Field<string>("SupplierType"),
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificatioNID"),
                                SecurityCode = d.Field<string>("SecurityCode"),
                            }).ToList<MySuppliers>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        public List<MySuppliers> GetListSearchByEmail(string searchValue)
        {
            List<MySuppliers> list = new List<MySuppliers>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSuppliersByEmail", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Email", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {

                    list = (from d in dt.AsEnumerable()
                            select new MySuppliers
                            {
                                RequestID = d.Field<int>("RequestID"),
                                SupplierIdentificationID = d.Field<int>("SupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierRequestNumber = d.Field<string>("SupplierRequestNumber"),
                                Status = d.Field<string>("Status"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                IDType = d.Field<string>("IDType"),
                                IDNUmber = d.Field<string>("IDNUmber"),
                                SupplierType = d.Field<string>("SupplierType"),
                                RequestSupplierIdentificationID = d.Field<int>("RequestSupplierIdentificationID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificatioNID"),
                                SecurityCode = d.Field<string>("SecurityCode"),
                            }).ToList<MySuppliers>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }

    public class SupplierList : EntityBase
    {
        #region Properties

        public string SupplierNumber { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedLinkRequestAddress
        /// </summary>
        /// <returns></returns>
        public List<SupplierList> GetListByEditDateRangeSearch(DateTime startDate, DateTime endDate)
        {
            List<SupplierList> list = new List<SupplierList>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSuppliersList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("StartDate", SqlDbType.DateTime, startDate),
                    SQL.SQLParameter("EndDate", SqlDbType.DateTime, endDate)
                });

                if (dt.Rows.Count > 0)
                {

                    list = (from d in dt.AsEnumerable()
                            select new SupplierList
                            {
                                SupplierNumber = d.Field<string>("SupplierNumber")
                            }).ToList<SupplierList>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierRestrictionListResponseData> GetSupplierRestrictionList(String searchParam, bool myToDo, string selectedStatus, int userId)
        {
            List<SupplierRestrictionListResponseData> list = new List<SupplierRestrictionListResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("searchParam", SqlDbType.VarChar, searchParam),
                    SQL.SQLParameter("myToDo", SqlDbType.Bit, myToDo),
                    SQL.SQLParameter("selectedStatus", SqlDbType.VarChar, selectedStatus),
                    SQL.SQLParameter("userId", SqlDbType.Int, userId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionListResponseData
                            {
                                LegalName = d.Field<string>("LegalName"),
                                IdentificationNumber = d.Field<string>("IdentificationNumber"),
                                Reason = d.Field<string>("Reason"),
                                TradingName = d.Field<string>("TradingName"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                GMCRefNumber = d.Field<string>("GMCRefNumber"),
                                SupplierType = d.Field<string>("SupplierType"),
                                PeriodFrom = d.Field<DateTime>("PeriodFrom"),
                                PeriodTo = d.Field<DateTime>("PeriodTo"),
                                RestrictingOos = d.Field<string>("RestrictingOos"),
                                RestrictionType = d.Field<string>("RestrictionType"),
                                Status = d.Field<string>("Status"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                supplierRestrictionId = d.Field<int>("SupplierRestrictionID"),
                                DateInstruction = d.IsNull("DateInstruction") ? d.Field<DateTime>("PeriodFrom") : d.Field<DateTime>("DateInstruction")
                            }).ToList<SupplierRestrictionListResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public RestrictionIdentificationDetail GetSupplierRestrictionIdDetail(int? SupplierRestrictionID)
        {
            RestrictionIdentificationDetail res = new RestrictionIdentificationDetail();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierIdentificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    res.SupplierSubType = dt.GetDataCellValue(0, "SupplierSubType").ToString();
                    res.LegalName = dt.GetDataCellValue(0, "LegalName").ToString();
                    res.TradingName = dt.GetDataCellValue(0, "TradingName").ToString();
                    res.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber").ToString();
                    res.SupplierType = dt.GetDataCellValue(0, "SupplierType").ToString();
                    res.CountryOfOriginID = dt.GetDataCellValue(0, "CountryOfOriginID").ToString();
                    res.IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber").ToString();
                    res.IdentificationType = dt.GetDataCellValue(0, "IdentificationType").ToString();
                    res.SupplierIdentificationID = dt.GetDataCellValue(0, "SupplierIdentificationID").ToInt32();
                    res.SupplierRestrictionID = dt.GetDataCellValue(0, "SupplierRestrictionID").ToInt32();
                    res.Status = dt.GetDataCellValue(0, "Status").ToString();
                    res.AuthorizerRejectionReason = dt.GetDataCellValue(0, "Reason").ToString();
                    res.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    res.RestrictionStartDate = dt.GetDataCellValue(0, "PeriodFrom").ToDateTime();
                    res.DateInstructionReceived = dt.GetDataCellValue(0, "DateInstruction").ToDateTime();
                    res.CreatedUserId = string.IsNullOrEmpty(dt.GetDataCellValue(0, "CreatedUserID")) ? 0 : dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    res.NotificationEmailList = dt.GetDataCellValue(0, "NotificationEmailList").ToString();

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "EditDate")))
                    {
                        res.EditDate = null;
                    }
                    else
                    {
                        res.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    }
                    res.CreatedBy = dt.GetDataCellValue(0, "CreatedBy").ToString();
                    res.EditedBy = dt.GetDataCellValue(0, "EditedBy").ToString();

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "ConfirmSupplierRemoval")))
                    {
                        res.ConfirmSupplierRemoval = false;
                    }
                    else
                    {
                        res.ConfirmSupplierRemoval = dt.GetDataCellValue(0, "ConfirmSupplierRemoval").ToBoolean();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "DateRemoval")))
                    {
                        res.DateRemoval = DateTime.Now;
                    }
                    else
                    {
                        res.DateRemoval = dt.GetDataCellValue(0, "DateRemoval").ToDateTime();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "ApplyToAllDate")))
                    {
                        res.ApplyToAllDate = 0;
                    }
                    else
                    {
                        res.ApplyToAllDate = dt.GetDataCellValue(0, "ApplyToAllDate").ToInt32();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "ApplyToAllReason")))
                    {
                        res.ApplyToAllReason = 0;
                    }
                    else
                    {
                        res.ApplyToAllReason = dt.GetDataCellValue(0, "ApplyToAllReason").ToInt32();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "MDSupplierRestrictionRemovalReasonID")))
                    {
                        res.MDSupplierRestrictionRemovalReasonID = 0;
                    }
                    else
                    {
                        res.MDSupplierRestrictionRemovalReasonID = dt.GetDataCellValue(0, "MDSupplierRestrictionRemovalReasonID").ToInt32();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "RemovalEffectiveDate")))
                    {
                        res.RemovalEffectiveDate = DateTime.Now;
                    }
                    else
                    {

                        if (dt.GetDataCellValue(0, "RemovalEffectiveDate").ToDateTime().Year == 1)
                            res.RemovalEffectiveDate = DateTime.Now;
                        else
                            res.RemovalEffectiveDate = dt.GetDataCellValue(0, "RemovalEffectiveDate").ToDateTime();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "RestrictioAuthoriser")))
                    {
                        res.RestrictioAuthoriser = "";
                    }
                    else
                    {
                        res.RestrictioAuthoriser = dt.GetDataCellValue(0, "RestrictioAuthoriser").ToString();
                    }

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "MDGovernmentName")))
                    {
                        res.RestrictioOos_ = "";
                    }
                    else
                    {
                        res.RestrictioOos_ = dt.GetDataCellValue(0, "MDGovernmentName").ToString();
                    }

                    res.RestrictioCreater = dt.GetDataCellValue(0, "RestrictioCreater").ToString();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictIdDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return res;
        }

        public RestrictionIdentificationDetail GetCreateSupplierRestrictionIdDetail(string SupplierNo)
        {
            RestrictionIdentificationDetail res = new RestrictionIdentificationDetail();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCreateSupplierIdentificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNo", SqlDbType.VarChar, SupplierNo)
                });

                if (dt.Rows.Count > 0)
                {
                    res.SupplierSubType = dt.GetDataCellValue(0, "SupplierSubType").ToString();
                    res.LegalName = dt.GetDataCellValue(0, "LegalName").ToString();
                    res.TradingName = dt.GetDataCellValue(0, "TradingName").ToString();
                    res.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber").ToString();
                    res.SupplierType = dt.GetDataCellValue(0, "SupplierType").ToString();
                    res.CountryOfOriginID = dt.GetDataCellValue(0, "CountryOfOriginID").ToString();
                    res.IdentificationNumber = dt.GetDataCellValue(0, "IdentificationNumber").ToString();
                    res.IdentificationType = dt.GetDataCellValue(0, "IdentificationType").ToString();
                    res.SupplierIdentificationID = dt.GetDataCellValue(0, "SupplierIdentificationID").ToInt32();
                    res.SupplierRestrictionID = dt.GetDataCellValue(0, "SupplierRestrictionID").ToInt32();
                    res.Status = dt.GetDataCellValue(0, "Status").ToString();
                    res.AuthorizerRejectionReason = dt.GetDataCellValue(0, "Reason").ToString();
                    res.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    res.CreatedUserId = string.IsNullOrEmpty(dt.GetDataCellValue(0, "CreatedUserID")) ? 0 : dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "EditDate")))
                    {
                        res.EditDate = null;
                    }
                    else
                    {
                        res.EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    }

                    res.CreatedBy = dt.GetDataCellValue(0, "CreatedBy").ToString();
                    res.EditedBy = dt.GetDataCellValue(0, "EditedBy").ToString();

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "ConfirmSupplierRemoval")))
                    {
                        res.ConfirmSupplierRemoval = false;
                    }
                    else
                    {
                        res.ConfirmSupplierRemoval = dt.GetDataCellValue(0, "ConfirmSupplierRemoval").ToBoolean();
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictIdDetail");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return res;
        }


        public SupplierRestrictionDetailResponse GetSupplierRestrictionDetails(int? supplierRestrictionID)
        {
            SupplierRestrictionDetailResponse res = new SupplierRestrictionDetailResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, supplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    res.SupplierRestrictionID = dt.GetDataCellValue(0, "SupplierRestrictionID").ToInt32();
                    res.MDGovermentTypeID = dt.GetDataCellValue(0, "MDGovermentTypeID").ToInt32();
                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "MDSupplierRestrictionRejectionReasonID")))
                    {
                        res.MDSupplierRestrictionRejectionReasonID = 0;
                    }
                    else
                    {
                        res.MDSupplierRestrictionRejectionReasonID = dt.GetDataCellValue(0, "MDSupplierRestrictionRejectionReasonID").ToInt32();
                    }
                    res.MDSupplierRestrictionStatusID = dt.GetDataCellValue(0, "MDSupplierRestrictionStatusID").ToInt32();
                    res.MDSupplierRestrictionTypeID = dt.GetDataCellValue(0, "MDSupplierRestrictionTypeID").ToInt32();
                    res.DateInstruction = dt.GetDataCellValue(0, "DateInstruction").ToDateTime();
                    res.GMCRefNumber = dt.GetDataCellValue(0, "GMCRefNumber").ToString();
                    res.PeriodFrom = dt.GetDataCellValue(0, "PeriodFrom").ToDateTime();
                    res.PeriodTo = dt.GetDataCellValue(0, "PeriodTo").ToDateTime();
                    res.RestrictingOoS = dt.GetDataCellValue(0, "RestrictingOoS").ToString();

                    if (string.IsNullOrEmpty(dt.GetDataCellValue(0, "DateInstruction")))
                    {
                        res.DateInstruction = DateTime.Now;
                    }
                    else
                    {
                        res.DateInstruction = dt.GetDataCellValue(0, "DateInstruction").ToDateTime();
                    }

                    if (dt.GetDataCellValue(0, "NotificationEmailList").ToString().Length > 0)
                    {
                        res.NotificationEmailList = dt.GetDataCellValue(0, "NotificationEmailList").ToString().Split(',').ToList();
                    }


                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return res;
        }

        public int CreateSupplierRestriction(CreateSupplierRestrictionRequest request, int createdUserID)
        {

            int SupplierRestrictionId = 0;
            try
            {

                string stringCombineEmails = "";
                foreach (var email in request.EmailAddressList)
                {
                    if (stringCombineEmails.Length > 0)
                        stringCombineEmails = stringCombineEmails + "|" + email;
                    else
                        stringCombineEmails = email;
                }

                DataTable dt = sqlManager.ExcecuteDataTable("CreateSupplierRestriction", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GMCRefNumber", SqlDbType.VarChar, request.GMCRefNumber),
                    SQL.SQLParameter("SelectedRestrictionType", SqlDbType.VarChar, request.SelectedRestrictionType),
                    SQL.SQLParameter("SelectedRestrictionReason", SqlDbType.VarChar, request.SelectedRestrictionReason),
                    SQL.SQLParameter("DateInstruction", SqlDbType.DateTime, request.DateInstruction),
                    SQL.SQLParameter("PerriodFrom", SqlDbType.DateTime, request.PerriodFrom),
                    SQL.SQLParameter("PerriodTo", SqlDbType.DateTime, request.PerriodTo),
                    SQL.SQLParameter("SelectedRestrictingOoS", SqlDbType.VarChar, request.GovernmentTypeID),
                    SQL.SQLParameter("Comments", SqlDbType.VarChar, request.Comments),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, request.SupplierNumber),
                    SQL.SQLParameter("DirectorsIDList", SqlDbType.VarChar, string.Join(",", request.DirectorsIDList)),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited),
                    SQL.SQLParameter("NotificationEmails", SqlDbType.VarChar, stringCombineEmails)
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierRestrictionId = dt.GetDataCellValue(0, "SupplierRestrictionID").ToInt32();

                    if (request.SupplierRestrictionFiles != null)
                    {

                        foreach (var item in request.SupplierRestrictionFiles)
                        {
                            try
                            {
                                //Get extention
                                string extention = Path.GetExtension(item.Filename);

                                string RFQFilesDirectory = ConfigurationManager.AppSettings["SupplierRestrictionFilesDirectory"];
                                string path = Path.Combine(RFQFilesDirectory, SupplierRestrictionId.ToString());

                                bool exists = Directory.Exists(path);

                                if (!exists)
                                    Directory.CreateDirectory(path);

                                File.WriteAllBytes(Path.Combine(path, item.Filename), item.Contents);

                                //Only create db entry file was successfully uploaded 
                                if (File.Exists(Path.Combine(path, item.Filename)))
                                {
                                    var req = new SupplierList
                                    {
                                        systemProperties = systemProperties
                                    };

                                    try
                                    {
                                        sqlManager.ExcecuteNonQuery("AddSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionId),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, item.Filename),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, item.FileSize),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited)

                                });
                                    }
                                    catch (Exception ex)
                                    {

                                        throw;
                                    }

                                    if (req.error.IsError)
                                    {
                                        //Delete file if call to create db entry failed
                                        if (File.Exists(Path.Combine(path, item.Filename)))
                                        {
                                            File.Delete(Path.Combine(path, item.Filename));
                                        }
                                        LogError("Error creating file", null, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                                    }
                                }
                            }
                            catch (Exception ex)
                            {
                                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                            }
                        }
                    }
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }


            return SupplierRestrictionId;
        }


        public void UpdateSupplierRestrictionFiles(CreateSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                foreach (var item in request.SupplierRestrictionFiles)
                {
                    try
                    {
                        //Get extention
                        string extention = Path.GetExtension(item.Filename);

                        string RFQFilesDirectory = ConfigurationManager.AppSettings["SupplierRestrictionFilesDirectory"];
                        string path = Path.Combine(RFQFilesDirectory, request.SupplierRestrictionId.ToString());

                        bool exists = Directory.Exists(path);

                        if (!exists)
                            Directory.CreateDirectory(path);

                        File.WriteAllBytes(Path.Combine(path, item.Filename), item.Contents);

                        //Only create db entry file was successfully uploaded 
                        if (File.Exists(Path.Combine(path, item.Filename)))
                        {
                            var req = new SupplierList
                            {
                                systemProperties = systemProperties
                            };

                            try
                            {
                                sqlManager.ExcecuteNonQuery("AddSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.SupplierRestrictionId),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, item.Filename),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, item.FileSize),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited  )

                                });
                            }
                            catch (Exception ex)
                            {

                                throw;
                            }

                            if (req.error.IsError)
                            {
                                //Delete file if call to create db entry failed
                                if (File.Exists(Path.Combine(path, item.Filename)))
                                {
                                    File.Delete(Path.Combine(path, item.Filename));
                                }
                                LogError("Error creating file", null, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                    }
                }

                if (request.SupplierRestrictionFiles.Count == 0)
                {
                    sqlManager.ExcecuteNonQuery("AddSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.SupplierRestrictionId),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, string.Empty),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, 0),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited )

                                });
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }




        public void UpdateSupplierRemovalRestrictionFiles(CreateSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                foreach (var item in request.SupplierRestrictionFiles)
                {
                    try
                    {
                        //Get extention
                        string extention = Path.GetExtension(item.Filename);

                        string RFQFilesDirectory = ConfigurationManager.AppSettings["SupplierRestrictionFilesDirectory"];
                        string path = Path.Combine(RFQFilesDirectory, request.SupplierRestrictionId.ToString());

                        bool exists = Directory.Exists(path);

                        if (!exists)
                            Directory.CreateDirectory(path);

                        File.WriteAllBytes(Path.Combine(path, item.Filename), item.Contents);

                        //Only create db entry file was successfully uploaded 
                        if (File.Exists(Path.Combine(path, item.Filename)))
                        {
                            var req = new SupplierList
                            {
                                systemProperties = systemProperties
                            };

                            try
                            {
                                sqlManager.ExcecuteNonQuery("AddSupplierRestrictionRemovalFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.SupplierRestrictionId),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, item.Filename),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, item.FileSize),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("ConfirmSupplierRemoval", SqlDbType.Bit, request.ConfirmRemoval),
                                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited)
                                });
                            }
                            catch (Exception ex)
                            {

                                throw;
                            }

                            if (req.error.IsError)
                            {
                                //Delete file if call to create db entry failed
                                if (File.Exists(Path.Combine(path, item.Filename)))
                                {
                                    File.Delete(Path.Combine(path, item.Filename));
                                }
                                LogError("Error creating file", null, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.CreateSupplierRestriction");
                    }
                }

                if (request.SupplierRestrictionFiles.Count == 0)
                {
                    sqlManager.ExcecuteNonQuery("AddSupplierRestrictionRemovalFile", CommandType.StoredProcedure, new List<SqlParameter>()
                                {
                                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.SupplierRestrictionId),
                                    SQL.SQLParameter("FileURL", SqlDbType.VarChar, string.Empty),
                                    SQL.SQLParameter("FileSize", SqlDbType.Int, 0),
                                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                                    SQL.SQLParameter("ConfirmSupplierRemoval", SqlDbType.Int, request.ConfirmRemoval),
                                    SQL.SQLParameter("AuthorisationSubmited", SqlDbType.Bit, request.RestrictionSubmited)

                                });
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionFiles");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public string CheckGMCCodeExist(out bool GMCCodeExist, string GMCCode)
        {
            GMCCodeExist = false;
            string strMsg = string.Empty;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckGMCCodeExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("@GMCCode", SqlDbType.VarChar, GMCCode)
                });

                if (dt.Rows.Count > 0)
                {
                    GMCCodeExist = dt.GetDataCellValue(0, "GMCCodeExist").ToBoolean();
                    strMsg = GMCCodeExist ? "GMC ref number with same name already exist. " : string.Empty;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRestricon.CheckGMCCodeExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return strMsg;
        }

        public void IsSupplierRestrictionActive(out bool active, string supplierNumber)
        {
            active = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("IsSupplierRestrictionActive", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    active = dt.GetDataCellValue(0, "IsSupplierRestrictionActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierRestricon.IsSupplierRestrictionActive");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupplierRestrictionStatusResponseData> GetSupplierRestrictionStatus()
        {
            List<SupplierRestrictionStatusResponseData> list = new List<SupplierRestrictionStatusResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRestrictionStatusList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionStatusResponseData
                            {
                                MDSupplierRestrictionStatusID = d.Field<int>("MDSupplierRestrictionStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierRestrictionStatusResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetRestrictionStatusList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public List<PreferentialPointsListTypeReponseData> GetPreferentialPointsList()
        {
            List<PreferentialPointsListTypeReponseData> list = new List<PreferentialPointsListTypeReponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQPreferentialPoints", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new PreferentialPointsListTypeReponseData
                            {
                                RFQPreferentialPointsID = d.Field<int>("MDRFQPreferentialPointsID"),
                                PointValue = d.Field<string>("Name")
                            }).ToList<PreferentialPointsListTypeReponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetSupplierRestrictionTypeList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierRestrictionTypeResponseData> GetSupplierRestrictionType()
        {
            List<SupplierRestrictionTypeResponseData> list = new List<SupplierRestrictionTypeResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionTypeList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionTypeResponseData
                            {
                                MDSupplierRestrictionTypeID = d.Field<int>("MDSupplierRestrictionTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierRestrictionTypeResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetSupplierRestrictionTypeList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<SupplierRestrictionRemovalReasonResponseData> GetSupplierRestrictionRemovalReason()
        {
            List<SupplierRestrictionRemovalReasonResponseData> list = new List<SupplierRestrictionRemovalReasonResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionRemovalReasonList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionRemovalReasonResponseData
                            {
                                MDSupplierRestrictionRemovalReasonID = d.Field<int>("MDSupplierRestrictionRemovalReasonID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierRestrictionRemovalReasonResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetSupplierRestrictionTypeList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierRestrictionReasonsResponseData> GetSupplierRestrictionReasons()
        {
            List<SupplierRestrictionReasonsResponseData> list = new List<SupplierRestrictionReasonsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictingReasonList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionReasonsResponseData
                            {
                                MDSupplierRestrictionRejectionReasonID = d.Field<int>("MDSupplierRestrictionRejectionReasonID"),
                                Reason = d.Field<string>("Reason")
                            }).ToList<SupplierRestrictionReasonsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetSupplierRestrictionReasons");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        public List<SupplierRestrictionReasonsResponseData> GetAuthorizerReasons()
        {
            List<SupplierRestrictionReasonsResponseData> list = new List<SupplierRestrictionReasonsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAuthorizerReasonList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionReasonsResponseData
                            {
                                MDSupplierRestrictionRejectionReasonID = d.Field<int>("MDAuthorizerRejectionReasonID"),
                                Reason = d.Field<string>("Reason"),
                                EVENT_CODE = d.Field<string>("EVENT_CODE")
                            }).ToList<SupplierRestrictionReasonsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetAuthorizerReasonList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierRestrictingOoSResponseData> GetSupplierRestrictingOoS(string searchValue)
        {
            List<SupplierRestrictingOoSResponseData> list = new List<SupplierRestrictingOoSResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictingOoSList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictingOoSResponseData
                            {
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierRestrictingOoSResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetSupplierRestrictingOoSList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public void CancelRemovalRestrictionProcessOption(int? SupplierRestrictionID)
        {
            List<SupplierRestrictionFileListData> list = new List<SupplierRestrictionFileListData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SupplierRestrictionRevertBack", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.VarChar, SupplierRestrictionID)
                });

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionFileList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }


        }

        public List<SupplierRestrictionFileListData> GetSupplierRestrictionFileList(int? SupplierRestrictionID)
        {
            List<SupplierRestrictionFileListData> list = new List<SupplierRestrictionFileListData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionFileList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.VarChar, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionFileListData
                            {
                                FileURL = d.Field<string>("FileURL"),
                                FileSize = d.Field<Int32>("FileSize"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                SupplierRestrictionFileID = d.Field<int>("SupplierRestrictionFileID"),
                                SupplierRestrictionID = d.Field<int>("SupplierRestrictionID"),
                                CategoryID = d.Field<int>("CategoryID")

                            }).ToList<SupplierRestrictionFileListData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionFileList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public SupplierRestrictionFileListData GetSupplierRestrictionFile(int supplierRestrictionFileID)
        {
            SupplierRestrictionFileListData file = new SupplierRestrictionFileListData();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionFileID", SqlDbType.Int, supplierRestrictionFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    file.FileURL = dt.GetDataCellValue(0, "FileURL").ToString();
                    file.FileSize = dt.GetDataCellValue(0, "FileSize").ToInt32();
                    file.CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    file.SupplierRestrictionFileID = dt.GetDataCellValue(0, "SupplierRestrictionFileID").ToInt32();
                    file.SupplierRestrictionID = dt.GetDataCellValue(0, "SupplierRestrictionID").ToInt32();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return file;
        }

        public void DeleteSupplierRestrictionFile(int SupplierRestrictionFileId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierRestrictionFile", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionFileId", SqlDbType.Int, SupplierRestrictionFileId)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.DeleteSupplierRestrictionFile");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void DeleteSupplierRestriction(int? SupplierRestrictionID, int userId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteSupplierRestriction", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.DeleteSupplierRestriction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupplierRestrictionAuthoriserUsersData> GetAuthorisationUsers()
        {
            List<SupplierRestrictionAuthoriserUsersData> list = new List<SupplierRestrictionAuthoriserUsersData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAuthorisationUsers", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierRestrictionAuthoriserUsersData
                            {
                                Email = d.Field<string>("Email"),
                                Surname = d.Field<string>("Surname"),
                                Name = d.Field<string>("Name")
                            }).ToList<SupplierRestrictionAuthoriserUsersData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetAuthorisationUsers");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RemovalDirectorDetails> GetSupplierRestrictionDirectorIDRemovalDetails(int? SupplierRestrictionID)
        {
            List<RemovalDirectorDetails> list = new List<RemovalDirectorDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorIDRemovalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RemovalDirectorDetails
                            {
                                DirectorsFullName = d.Field<string>("DirectorName"),
                                MasterOwnerShipID = d.Field<int>("MasterOwnerShipID"),
                                RemoveRestriction = (d.IsNull("RemoveRestriction")) ? 0 : d.Field<int>("RemoveRestriction"),
                                RemovalReasonID = (d.IsNull("RemovalReasonID")) ? 0 : d.Field<int>("RemovalReasonID"),
                                RemovalEffectiveDate = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                                PerriodFrom = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                            }).ToList<RemovalDirectorDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RemovalDirectorDetails> GetSupplierRestrictionDirectorMarkedRemovedList(int? SupplierRestrictionID)
        {
            List<RemovalDirectorDetails> list = new List<RemovalDirectorDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorMarkedRemovedList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RemovalDirectorDetails
                            {
                                DirectorsFullName = d.Field<string>("DirectorName"),
                                MasterOwnerShipID = d.Field<int>("MasterOwnerShipID"),
                                RemoveRestriction = (d.IsNull("RemoveRestriction")) ? 0 : d.Field<int>("RemoveRestriction"),
                                RemovalReasonID = (d.IsNull("RemovalReasonID")) ? 0 : d.Field<int>("RemovalReasonID"),
                                RemovalEffectiveDate = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                                PerriodFrom = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                            }).ToList<RemovalDirectorDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<int> GetSupplierRestrictionDirectorRemovalGridIDList(int? SupplierRestrictionID)
        {
            List<int> list = new List<int>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorIDRemovalList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows.Count > 0)
                    {
                        list = (from d in dt.AsEnumerable()
                                select d.Field<int>("MasterOwnerShipID")).ToList<int>();
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        public List<DirectorsInformationRestricRemoval> GetDirectorsRestrictionRemovalInfo(int? SupplierRestrictionID)
        {
            List<DirectorsInformationRestricRemoval> list = new List<DirectorsInformationRestricRemoval>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorIDRemovalList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new DirectorsInformationRestricRemoval
                            {
                                DirectorsFullName = d.Field<string>("DirectorName"),
                                MasterOwnerShipID = d.Field<int>("MasterOwnerShipID"),
                                RemoveRestriction = (d.IsNull("RemoveRestriction")) ? 0 : d.Field<int>("RemoveRestriction"),
                                RemovalReasonID = (d.IsNull("RemovalReasonID")) ? 0 : d.Field<int>("RemovalReasonID"),
                                RemovalEffectiveDate = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                                PerriodFrom = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                                RemovalEdit = (d.IsNull("RemovalEdit")) ? 0 : d.Field<int>("RemovalEdit"),
                                Removed = (d.IsNull("Removed")) ? 0 : d.Field<int>("Removed"),
                                Restricted = (d.IsNull("Restricted")) ? 0 : d.Field<int>("Restricted"),
                                NotYeRestricted = (d.IsNull("NotRestrictedYet")) ? 0 : d.Field<int>("NotRestrictedYet"),
                            }).ToList<DirectorsInformationRestricRemoval>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public List<RemovalDirectorDetails> GetSupplierRestrictionDirectorRemovalIDList(int? SupplierRestrictionID)
        {
            List<RemovalDirectorDetails> list = new List<RemovalDirectorDetails>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorIDRemovalList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RemovalDirectorDetails
                            {
                                DirectorsFullName = d.Field<string>("DirectorName"),
                                MasterOwnerShipID = d.Field<int>("MasterOwnerShipID"),
                                RemoveRestriction = (d.IsNull("RemoveRestriction")) ? 0 : d.Field<int>("RemoveRestriction"),
                                RemovalReasonID = (d.IsNull("RemovalReasonID")) ? 0 : d.Field<int>("RemovalReasonID"),
                                RemovalEffectiveDate = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                                PerriodFrom = (d.IsNull("RemovalEffectiveDate")) ? DateTime.Now : d.Field<DateTime>("RemovalEffectiveDate"),
                            }).ToList<RemovalDirectorDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        public List<int> GetSupplierRestrictionDirectorIDList(int? SupplierRestrictionID)
        {
            List<int> list = new List<int>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionDirectorIDList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, SupplierRestrictionID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select d.Field<int>("MasterOwnerShipID")).ToList<int>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionDirectorIDList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public void UpdateSupplierRestrictionDirectors(CreateSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("UpdateSupplierRestrictionDirectors", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.VarChar, request.SupplierRestrictionId),
                    SQL.SQLParameter("DirectorsIDList", SqlDbType.VarChar, string.Join(",", request.DirectorsIDList)),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionDirectors");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateSupplierRestrictionRemovalListDirectors(CreateSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("UpdateSupplierRestrictionRemovalListDirectors", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.VarChar, request.SupplierRestrictionId),
                    SQL.SQLParameter("DirectorsIDList", SqlDbType.VarChar, string.Join(",", request.DirectorsIDList)),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID),
                    SQL.SQLParameter("ConfirmSupplierRemoval", SqlDbType.Int, (request.ConfirmRemoval == true ? 1 : 0))

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionDirectors");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void UpdateSuppliersRetrictionRemovalDetails(SupplierRemovalRestrictionDetailsRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("UpdateSupplierRestrictionRemovalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("SupplierRestrictionID", SqlDbType.VarChar, request.SupplierRestrictionID),
                        SQL.SQLParameter("Options", SqlDbType.Int, Convert.ToInt32(request.Options)),
                        SQL.SQLParameter("SupplierDirectorNumber", SqlDbType.Int, Convert.ToInt32(request.SupplierDirectionNumber)),
                        SQL.SQLParameter("RemovalEffectiveDate", SqlDbType.DateTime, request.RemovalEffectiveDate),
                        SQL.SQLParameter("RemovalReason ", SqlDbType.Int, Convert.ToInt32(request.RemovalReason)),
                        SQL.SQLParameter("ApplyToAllDate", SqlDbType.Int, Convert.ToInt32(request.ApplyToAllDate)),
                        SQL.SQLParameter("ApplytoAllReason", SqlDbType.Int, Convert.ToInt32(request.ApplytoAllReason)),
                        SQL.SQLParameter("MDRemovalReasonID", SqlDbType.Int, request.RemovalReasonID),
                        SQL.SQLParameter("ConfirmSupplierRemoval", SqlDbType.Int, (request.ConfirmSupplierRemoval == true ) ? 1 : 0),
                        SQL.SQLParameter("UserID", SqlDbType.Int, createdUserID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void CreateSupplierRestrictionRemovalDetails(SupplierRemovalRestrictionDetailsRequest request, int createdUserID)
        {
            try
            {

                DataTable dt = sqlManager.ExcecuteDataTable("CreateSupplierRestrictionRemovalDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                        SQL.SQLParameter("SupplierRestrictionID", SqlDbType.VarChar, request.SupplierRestrictionID),
                        SQL.SQLParameter("UserID", SqlDbType.Int, createdUserID),
                        SQL.SQLParameter("ConfirmSupplierRemoval", SqlDbType.Bit, request.ConfirmSupplierRemoval),
                        SQL.SQLParameter("CompleteRemovalRestriction", SqlDbType.Int, request.CompleteRemovalRestriction)

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void UpdateSupplierRestrictionDetails(UpdateSupplierRestrictionDetailsRequest request, int createdUserID)
        {
            try
            {
                string stringCombineEmails = "";
                foreach (var email in request.EmailAddressList)
                {
                    if (stringCombineEmails.Length > 0)
                        stringCombineEmails = stringCombineEmails + "|" + email;
                    else
                        stringCombineEmails = email;
                }

                DataTable dt = sqlManager.ExcecuteDataTable("UpdateSupplierRestrictionDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("GMCRefNumber", SqlDbType.VarChar, request.GMCRefNumber),
                    SQL.SQLParameter("SelectedRestrictionType", SqlDbType.Int, Convert.ToInt32(request.SelectedRestrictionType)),
                    SQL.SQLParameter("SelectedRestrictionReason", SqlDbType.Int, Convert.ToInt32(request.SelectedRestrictionReason)),
                    SQL.SQLParameter("PerriodFrom", SqlDbType.DateTime, request.PerriodFrom),
                    SQL.SQLParameter("PerriodTo ", SqlDbType.DateTime, request.PerriodTo),
                    SQL.SQLParameter("DateInstruction", SqlDbType.DateTime, request.DateInstruction),
                    SQL.SQLParameter("SelectedRestrictingOoS", SqlDbType.Int, Convert.ToInt32(request.SelectedRestrictingOoS)),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, request.Comment),
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.Int, request.SupplierRestrictionID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, createdUserID),
                    SQL.SQLParameter("NotificationEmails", SqlDbType.VarChar, stringCombineEmails)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void ApplyeSupplierRestriction(AuthoriseSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("RestrictRemoveSupplierAndDirector", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.Int, request.SupplierRestrictionId),
                    SQL.SQLParameter("UserID", SqlDbType.Int, createdUserID),
                    SQL.SQLParameter("IsActive", SqlDbType.Int, request.RemovalRestrict)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.ApplyeSupplierRestriction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AuthoriseSupplierRestriction(AuthoriseSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("AuthoriseSupplierRestriction", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.Int, request.SupplierRestrictionId),
                    SQL.SQLParameter("ReasonForRejection", SqlDbType.Int, Convert.ToInt32(request.ReasonForRejection)),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, request.Comment),
                    SQL.SQLParameter("Approved", SqlDbType.Bit, request.Approved),
                    SQL.SQLParameter("Rejected", SqlDbType.Bit, request.Rejected),
                    SQL.SQLParameter("Revise", SqlDbType.Bit, request.Revise),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.AuthoriseSupplierRestriction");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AuthoriseSupplierRestrictionRemoval(AuthoriseSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("AuthoriseSupplierRestrictionRemoval", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.Int, request.SupplierRestrictionId),
                    SQL.SQLParameter("ReasonForRejection", SqlDbType.Int, Convert.ToInt32(request.ReasonForRejection)),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, request.Comment),
                    SQL.SQLParameter("Approved", SqlDbType.Bit, request.Approved),
                    SQL.SQLParameter("Rejected", SqlDbType.Bit, request.Rejected),
                    SQL.SQLParameter("Revise", SqlDbType.Bit, request.Revise),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, createdUserID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.AuthoriseSupplierRestrictionRemoval");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AuthoriseSupplierRestrictionRemovalDirectorsStatus(AuthoriseSupplierRestrictionRequest request, int createdUserID)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("UpdateSupplierRestrictionRemovalDirectorsStatus", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionId", SqlDbType.Int, request.SupplierRestrictionId),
                    SQL.SQLParameter("DirectorsIDList", SqlDbType.VarChar, string.Join(",", request.DirectorsIDList)),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.UpdateSupplierRestrictionRemovalDirectorsStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<CommentHistory> GetSupplierRestrictionCommentHistory(int? supplierRestrictionId)
        {
            List<CommentHistory> list = new List<CommentHistory>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierRestrictionCommentHistory", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierRestrictionID", SqlDbType.VarChar, supplierRestrictionId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new CommentHistory
                            {
                                Comment = d.Field<string>("Comment"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname")
                            }
                            ).ToList<CommentHistory>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.GetSupplierRestrictionCommentHistory");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}