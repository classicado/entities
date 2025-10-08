using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Base;
using System.Configuration;
using CentralSupplierDatabase.Models;
using KooBoo.Framework;
using CentralSupplierDatabase.Models.Request;

namespace CentralSupplierDatabase.Entities
{
    public class SupportEntity : EntityBase
    {
        #region Properties
        public int UserId { get; set; }
        public string Email { get; set; }
        public string IDNumber { get; set; }
        public string NameSurname { get; set; }
        public string CellNumber { get; set; }
        public string DetailsResult { get; set; }
        public int SupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierRequestNumber { get; set; }
        public string ImportedFrom { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string CompanyNumber { get; set; }
        public string SecurityCode { get; set; }
        public bool IsActive { get; set; }
        public string SupplierNumbCombined { get; set; }
        public int SupplierStateID { get; set; }
        public string SupplierStateEventCode { get; set; }
        public int RequestingUserID { get; set; }

        public int FinalActiveSupplierLimit { get; set; }
        public int FinalInactiveSupplierLimit { get; set; }

        public string EditedBy { get; set; }

        public string EditedDate { get; set; }

        public string TFSNumber { get; set; }
        #endregion

        public SupportEntity(bool useRSConnection = false)
        {
            if(useRSConnection)
            {
                sqlManager = new SqlDataManager("DBConnectionRS", null);
                sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
            }
            else
            {
                sqlManager = new SqlDataManager("DBConnection1", null);
                sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
            }
        }

        #region Select Methods

        public void GetUserDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetUserDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Email", SqlDbType.VarChar, Email),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("NameSurname", SqlDbType.VarChar, NameSurname),
                    SQL.SQLParameter("CellNumber", SqlDbType.VarChar, CellNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow dtr in dt.Rows)
                    {
                        foreach (DataColumn col in dt.Columns)
                        {
                            if (col.ColumnName.ToLower() == "userid")
                            {
                                UserId = int.Parse(dtr[col.ColumnName].ToString());
                            }

                            if (col.ColumnName.ToLower() == "FinalActiveSupplierLimit".ToLower())
                            {
                                FinalActiveSupplierLimit = int.Parse(dtr[col.ColumnName].ToString());
                            }

                            if (col.ColumnName.ToLower() == "FinalInactiveSupplierLimit".ToLower())
                            {
                                FinalInactiveSupplierLimit = int.Parse(dtr[col.ColumnName].ToString());
                            }

                            if (col.ColumnName.ToLower() == "Email".ToLower())
                            {
                                Email = dtr[col.ColumnName].ToString();
                            }

                            if (col.ColumnName.ToLower() == "EditedBy".ToLower())
                            {
                                if (dtr[col.ColumnName] == null)
                                {
                                    EditedBy = "";
                                }
                                else
                                {
                                    EditedBy = dtr[col.ColumnName].ToString();
                                }
                                
                            }

                            if (col.ColumnName.ToLower() == "EditDate".ToLower() )
                            {
                                //if (&& dt[col.ColumnName] != null)
                                EditedDate = dtr[col.ColumnName].ToString();
                            }

                            if (col.ColumnName.ToLower() == "TFSNumber".ToLower())
                            {
                                TFSNumber = dtr[col.ColumnName].ToString();
                            }

                            DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
                        }
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                    }
                }
                else
                {
                    DetailsResult = "No results found";
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetUserDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void GetUserOTPDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetUserOTP", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                    SQL.SQLParameter("RequestingUserID", SqlDbType.Int, RequestingUserID),
                });

                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow dtr in dt.Rows)
                    {
                        foreach (DataColumn col in dt.Columns)
                        {
                            DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
                        }
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                    }
                }
                else
                {
                    DetailsResult = "No results found";
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetUserOTPDetails");
            }
        }

        public void GetUserSecurityQuestions()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetUserSecurityQuestions", CommandType.StoredProcedure, new List<SqlParameter>() {
                   SQL.SQLParameter("UserId", SqlDbType.Int, UserId),
                });

                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow dtr in dt.Rows)
                    {
                        foreach (DataColumn col in dt.Columns)
                        {
                            DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
                        }
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                    }
                }
                else
                {
                    DetailsResult = "No results found";
                }

            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetSecurityQuestions");
            }
        }

        public List<SupportEntity> GetSupplierList()
        {
            List<SupportEntity> list = new List<SupportEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SupportGetSuppliers", CommandType.StoredProcedure, new List<SqlParameter>() {
                   SQL.SQLParameter("UserID", SqlDbType.Int, UserId),
                });

                list = (from d in dt.AsEnumerable()
                        select new SupportEntity
                        {
                            SupplierIdentificationID = d.Field<int>("SupplierIdentificationID"),
                            SupplierNumber = d.Field<string>("SupplierNumber"),
                            LegalName = d.Field<string>("LegalName"),
                            TradingName = d.Field<string>("TradingName"),
                            CompanyNumber = d.Field<string>("CompanyNumber"),
                        }).ToList<SupportEntity>();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetSupplierList");
            }

            return list;
        }

        //public void GetSupplierDetail()
        //{
        //    try
        //    {
        //        //Address Data
        //        DataTable dt = sqlManager.ExcecuteDataTable("SPTGetSupplierAddress", CommandType.StoredProcedure, new List<SqlParameter>() {
        //           SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
        //        });


        //        if (dt.Rows.Count > 0)
        //        {

        //            foreach (DataRow dtr in dt.Rows)
        //            {
        //                foreach (DataColumn col in dt.Columns)
        //                {
        //                    DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
        //                }
        //                DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
        //            }
        //        }

        //        //Banking Data
        //        DataTable dt1 = sqlManager.ExcecuteDataTable("SPTGetSupplierBank", CommandType.StoredProcedure, new List<SqlParameter>() {
        //           SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
        //        });

        //        if (dt1.Rows.Count > 0)
        //            foreach (DataRow dtr in dt1.Rows)
        //            {
        //                foreach (DataColumn col in dt1.Columns)
        //                {
        //                    if (col.ColumnName == "AccountNumber")
        //                    {
        //                        DetailsResult += col.ColumnName + " : " + MaskString(dtr[col.ColumnName].ToString()) + Environment.NewLine;
        //                    }
        //                    else
        //                    {
        //                        DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
        //                    }
        //                }
        //                DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
        //            }

        //        //VAT Data
        //        DataTable dt2 = sqlManager.ExcecuteDataTable("SPTGetSupplierVAT", CommandType.StoredProcedure, new List<SqlParameter>() {
        //           SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
        //        });

        //        if (dt2.Rows.Count > 0)
        //        {
        //            foreach (DataRow dtr in dt2.Rows)
        //            {
        //                foreach (DataColumn col in dt2.Columns)
        //                {
        //                    switch (col.ColumnName)
        //                    {
        //                        case "IncomeTaxNumber":
        //                            DetailsResult += col.ColumnName + " : " + MaskString(dtr[col.ColumnName].ToString()) + Environment.NewLine;
        //                            break;
        //                        case "VATNumber":
        //                            DetailsResult += col.ColumnName + " : " + MaskString(dtr[col.ColumnName].ToString()) + Environment.NewLine;
        //                            break;
        //                        case "PAYENumber":
        //                            DetailsResult += col.ColumnName + " : " + MaskString(dtr[col.ColumnName].ToString()) + Environment.NewLine;
        //                            break;
        //                        default:
        //                            DetailsResult += col.ColumnName + " : " + dtr[col.ColumnName] + Environment.NewLine;
        //                            break;
        //                    }
        //                }
        //            }
        //        }


        //        if (DetailsResult.Length == 0)
        //        {
        //            DetailsResult =  "No results found";
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetSupplierDetail");
        //    }
        //}

        public void GetSearchSupplier()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetSupplierData", CommandType.StoredProcedure, new List<SqlParameter>() {
                   SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow dtr in dt.Rows)
                    {
                        int indexOfColName = 0;
                        #region //SI
                        if(dt.Columns.Contains("si_SupplierState"))
                        {
                            string value = dtr["si_SupplierState"].ToString();
                            if(value == PublicEnums.MDSupplierStateList.STATE_DELETED.ToString())
                            {
                                DetailsResult += "** Supplier DELETED **" + Environment.NewLine;
                            }
                        }
                        foreach (DataColumn col in dt.Columns)
                        {

                            if (col.ColumnName.Substring(0, 2) == "si" && col.ColumnName != "si_SupplierState")
                            {
                                indexOfColName = col.ColumnName.Substring(0, 2).Count() + 1;
                                string value = dtr[col.ColumnName].ToString();
                                DetailsResult += col.ColumnName.Substring(indexOfColName) + " : " + value + Environment.NewLine;
                            }
                        }
                        #endregion
                        #region //Contacts
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                        DetailsResult += "Contact Info:" + Environment.NewLine;
                        foreach (DataColumn col in dt.Columns)
                        {
                            if (col.ColumnName.Substring(0, 3) == "cnt")
                            {
                                indexOfColName = col.ColumnName.Substring(0, 3).Count() + 1;
                                string value = dtr[col.ColumnName].ToString();
                                DetailsResult += col.ColumnName.Substring(indexOfColName) + " : " + value + Environment.NewLine;
                            }
                        }
                        #endregion
                        #region //Address
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                        DetailsResult += "Address Info:" + Environment.NewLine;
                        foreach (DataColumn col in dt.Columns)
                        {
                            if (col.ColumnName.Substring(0, 4) == "addr")
                            {
                                indexOfColName = col.ColumnName.Substring(0, 4).Count() + 1;
                                string value = dtr[col.ColumnName].ToString();
                                DetailsResult += col.ColumnName.Substring(indexOfColName) + " : " + value + Environment.NewLine;
                            }
                        }
                        #endregion
                        #region //Bank
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                        DetailsResult += "Bank Info:" + Environment.NewLine;
                        foreach (DataColumn col in dt.Columns)
                        {
                            if (col.ColumnName.Substring(0, 3) == "bnk")
                            {
                                indexOfColName = col.ColumnName.Substring(0, 3).Count() + 1;
                                string value = dtr[col.ColumnName].ToString();

                                if (col.ColumnName.Substring(indexOfColName) == "AccountNumber")
                                {
                                    value = MaskString(value);
                                }
                                DetailsResult += col.ColumnName.Substring(indexOfColName) + " : " + value + Environment.NewLine;
                            }
                        }
                        #endregion
                        #region Tax
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                        DetailsResult += "Tax Info:" + Environment.NewLine;
                        foreach (DataColumn col in dt.Columns)
                        {
                            if (col.ColumnName.Substring(0, 3) == "tax")
                            {
                                indexOfColName = col.ColumnName.Substring(0, 3).Count() + 1;
                                string value = dtr[col.ColumnName].ToString();

                                if (col.ColumnName.Substring(indexOfColName) == "IncomeTaxNumber" ||
                                    col.ColumnName.Substring(indexOfColName) == "VATNumber" ||
                                    col.ColumnName.Substring(indexOfColName) == "PAYENumber")
                                {
                                    value = MaskString(value);
                                }
                                DetailsResult += col.ColumnName.Substring(indexOfColName) + " : " + value + Environment.NewLine;
                            }
                        }
                        DetailsResult += "-------------------------------------------------------------" + Environment.NewLine;
                        #endregion
                    }
                }
                else
                {
                    DetailsResult = "No results found";
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetSupplier");
            }
        }

        public CloseOpenRequestDetailsResponse GetOpenCloseDetails(string supplierNumber)
        {
            CloseOpenRequestDetailsResponse closeOpenRequestDetails = new CloseOpenRequestDetailsResponse();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetOpenCloseDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                   SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    closeOpenRequestDetails.SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber").ToString();
                    closeOpenRequestDetails.LegalName = dt.GetDataCellValue(0, "LegalName").ToString();
                    closeOpenRequestDetails.RequestNumbers = dt.GetDataCellValue(0, "RequestNumbers").ToString();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetOpenCloseDetails");
            }

            return closeOpenRequestDetails;
        }
        public void CloseOpenRequest(CloseOpenRequestRequest request, int userId)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("CloseOpenRequestSuppliers", CommandType.StoredProcedure, new List<SqlParameter>()
                { 
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, request.SupplierNumber),
                    SQL.SQLParameter("UserId", SqlDbType.Int, userId),
                    SQL.SQLParameter("TaskNumber", SqlDbType.Int, request.TFSNumber)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.FileUpload.GovernmentEmployee.AddGovernmentEmpEndDateAudit");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupportEntity> GetSupplierSearchList()
        {
            List<SupportEntity> list = new List<SupportEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SPTGetSupplierListData", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Name", SqlDbType.VarChar, LegalName),
                   SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                   SQL.SQLParameter("CompanyNumber", SqlDbType.VarChar, CompanyNumber)
                });

                list = (from d in dt.AsEnumerable()
                        select new SupportEntity
                        {
                            SupplierNumber = d.Field<string>("SupplierNumber"),
                            LegalName = d.Field<string>("LegalName"),
                            TradingName = d.Field<string>("TradingName"),
                            CompanyNumber = d.Field<string>("CompanyNumber"),
                        }).ToList<SupportEntity>();
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.GetSupplierList");
            }

            return list;
        }

        public List<SupportEntity> CheckSupplierExists(string SearchValue)
        {
            List<SupportEntity> list = new List<SupportEntity>();
            List<SupportEntity> temp = new List<SupportEntity>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("CheckSupplierExists", CommandType.StoredProcedure, new List<SqlParameter>() {
                   SQL.SQLParameter("searchParam", SqlDbType.VarChar, SearchValue)
                });

                list = (from d in dt.AsEnumerable()
                        select new SupportEntity
                        {
                            SupplierIdentificationID = d.Field<int>("SupplierIdentificationID"),
                            LegalName = d.Field<string>("LegalName"),
                            TradingName = d.Field<string>("TradingName"),
                            SupplierNumber = d.Field<string>("SupplierNumber"),
                            SupplierRequestNumber = d.Field<string>("SupplierRequestNumber"),
                            ImportedFrom = d.Field<string>("ImportedFrom"),
                            SecurityCode = d.Field<string>("SecurityCode"),
                            IsActive = d.Field<bool>("IsActive"),
                            SupplierNumbCombined =  d.Field<string>("SupplierNumbCombined"),
                            CompanyNumber = d.Field<string>("CompanyNumber"),
                            SupplierStateEventCode = d.Field<string>("SupplierStateEventCode"),
                            SupplierStateID = d.Field<int>("SupplierStateID")
                        }).ToList();

                // Filter out master records that have related requested states. 
                // Take master records over requested records.
                foreach (var item in list)
                {
                    try
                    {
                        SupportEntity se = temp.Where(x => x.SupplierIdentificationID != 0 && x.SupplierIdentificationID == item.SupplierIdentificationID).Select(x => x).First();
                        if (se != null && se.SupplierRequestNumber != string.Empty)
                        {
                            if (item.SupplierNumber != string.Empty)
                            {
                                temp.Remove(se);
                                temp.Add(item);
                            }
                        }
                        else { temp.Add(item); }
                    }
                    catch (Exception)
                    {
                        temp.Add(item);
                    }
                }
                list = temp;
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupportEntity.CheckSupplierExists");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        #endregion

        #region Supporting Methods
        private string MaskString(string sInput)
        {
            string sOutput = string.Empty;

            if (sInput.Length > 4)
            {
                sOutput = string.Concat("".PadLeft(12, '*'), sInput.Substring(sInput.Length - 4));
            }
            else
            {
                sOutput = sInput;
            }

            return sOutput;
        }
        #endregion
    }
}
