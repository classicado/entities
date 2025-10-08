using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class InvalidAddressForStatsSAEntity : EntityBase
    {
        #region Properties

        public int InvalidAddressForStatsSAID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int UserID { get; set; }
        public string SupplierNumber { get; set; }
        public DateTime CreatedDate { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string EmailAddress { get; set; }
        public string Contactnumber { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string Province { get; set; }
        public string District { get; set; }
        public string Municipality { get; set; }
        public string City { get; set; }
        public string Suburb { get; set; }
        public string Ward { get; set; }
        public string PostalCode { get; set; }
        public string GPSCoordinate { get; set; }
        public DateTime DateSentToStatsSA { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedInvalidAddressForStatsSA
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetInvalidAddressForStatsSADetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });

                if (dt.Rows.Count > 0)
                {
                    InvalidAddressForStatsSAID = dt.GetDataCellValue(0, "InvalidAddressForStatsSAID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    Name = dt.GetDataCellValue(0, "Name");
                    Surname = dt.GetDataCellValue(0, "Surname");
                    EmailAddress = dt.GetDataCellValue(0, "EmailAddress");
                    Contactnumber = dt.GetDataCellValue(0, "Contactnumber");
                    AddressLine1 = dt.GetDataCellValue(0, "AddressLine1");
                    AddressLine2 = dt.GetDataCellValue(0, "AddressLine2");
                    Province = dt.GetDataCellValue(0, "Province");
                    District = dt.GetDataCellValue(0, "District");
                    Municipality = dt.GetDataCellValue(0, "Municipality");
                    City = dt.GetDataCellValue(0, "City");
                    Suburb = dt.GetDataCellValue(0, "Suburb");
                    Ward = dt.GetDataCellValue(0, "Ward");
                    PostalCode = dt.GetDataCellValue(0, "PostalCode");
                    GPSCoordinate = dt.GetDataCellValue(0, "GPSCoordinate");
                    DateSentToStatsSA = dt.GetDataCellValue(0, "DateSentToStatsSA").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.InvalidAddressForStatsSA.SelectInvalidAddressForStatsSADetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all InvalidAddressForStatsSA for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<InvalidAddressForStatsSAEntity> GetListSearch(string searchValue)
        {
            List<InvalidAddressForStatsSAEntity> list = new List<InvalidAddressForStatsSAEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetInvalidAddressForStatsSAListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new InvalidAddressForStatsSAEntity
                            {
                                InvalidAddressForStatsSAID = d.Field<int>("InvalidAddressForStatsSAID"),
                                UserID = d.Field<int>("UserID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                Contactnumber = d.Field<string>("Contactnumber"),
                                AddressLine1 = d.Field<string>("AddressLine1"),
                                AddressLine2 = d.Field<string>("AddressLine2"),
                                Province = d.Field<string>("Province"),
                                District = d.Field<string>("District"),
                                Municipality = d.Field<string>("Municipality"),
                                City = d.Field<string>("City"),
                                Suburb = d.Field<string>("Suburb"),
                                Ward = d.Field<string>("Ward"),
                                PostalCode = d.Field<string>("PostalCode"),
                                GPSCoordinate = d.Field<string>("GPSCoordinate"),
                                DateSentToStatsSA = d.Field<DateTime>("DateSentToStatsSA"),
                                
                            }).ToList<InvalidAddressForStatsSAEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.InvalidAddressForStatsSA.SelectInvalidAddressForStatsSAListSearch");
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
        /// Inserts or updates the specified InvalidAddressForStatsSA
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateInvalidAddressForStatsSA", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("InvalidAddressForStatsSAID", SqlDbType.Int, InvalidAddressForStatsSAID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Surname", SqlDbType.VarChar, Surname),
                    SQL.SQLParameter("EmailAddress", SqlDbType.VarChar, EmailAddress),
                    SQL.SQLParameter("Contactnumber", SqlDbType.VarChar, Contactnumber),
                    SQL.SQLParameter("AddressLine1", SqlDbType.VarChar, AddressLine1),
                    SQL.SQLParameter("AddressLine2", SqlDbType.VarChar, AddressLine2),
                    SQL.SQLParameter("Province", SqlDbType.VarChar, Province),
                    SQL.SQLParameter("District", SqlDbType.VarChar, District),
                    SQL.SQLParameter("Municipality", SqlDbType.VarChar, Municipality),
                    SQL.SQLParameter("City", SqlDbType.VarChar, City),
                    SQL.SQLParameter("Suburb", SqlDbType.VarChar, Suburb),
                    SQL.SQLParameter("Ward", SqlDbType.VarChar, Ward),
                    SQL.SQLParameter("PostalCode", SqlDbType.VarChar, PostalCode),
                    SQL.SQLParameter("GPSCoordinate", SqlDbType.VarChar, GPSCoordinate),
                //    SQL.SQLParameter("DateSentToStatsSA", SqlDbType.DateTime, DateSentToStatsSA),
                    SQL.SQLParameter("InvalidAddressForStatsSAIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["InvalidAddressForStatsSAIDOut"].Value != DBNull.Value)
                    {
                        InvalidAddressForStatsSAID = (int)sqlManager.CurrentCommand.Parameters["InvalidAddressForStatsSAIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.InvalidAddressForStatsSA.InsertUpdateInvalidAddressForStatsSA");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified InvalidAddressForStatsSA
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteInvalidAddressForStatsSA", CommandType.StoredProcedure, new List<SqlParameter>() {
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.InvalidAddressForStatsSA.DeleteInvalidAddressForStatsSA");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}