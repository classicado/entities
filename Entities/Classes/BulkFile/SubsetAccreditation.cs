using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using CentralSupplierDatabase.Models.DataObjects;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities
{
    public class SubsetAccreditation : EntityBase
    {
        #region Properties
        public int AccreditationID { get; set; }
        public string AccreditationBodyParentName { get; set; }
        public string AccreditationBodyParentCode { get; set; }
        public string AccreditationBodyName { get; set; }
        public string AccreditationBodyCode { get; set; }
        public string AccreditationNumber { get; set; }
        public DateTime RegistrationDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public string Description { get; set; }
        public bool IsVerified { get; set; }
        public string StatusName { get; set; }
        public string StatusCode { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }

        public string LastVerificationDate { get; set; }  //Change to datetime type once real data is available 
        public AccreditationBodyV2 AccreditationBody { get; set; } 
        #endregion

        public List<SubsetAccreditation> GetBulkFileSubsetAccreditationList(string supplierNumber)
        {
            var list = new List<SubsetAccreditation>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetAccreditation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SubsetAccreditation
                            {
                                AccreditationID = d.Field<int>("MasterAccreditationID"),
                                AccreditationBodyName = d.Field<string>("AccreditationBodyName"),
                                AccreditationBodyCode = d.Field<string>("AccreditationBodyCode"),
                                AccreditationBodyParentName = d.Field<string>("AccreditationBodyParentName"),
                                AccreditationBodyParentCode = d.Field<string>("AccreditationBodyParentCode"),
                                AccreditationNumber = d.Field<string>("AccreditationNumber"),
                                RegistrationDate = d.Field<DateTime>("RegistrationDate"),
                                ExpiryDate = d.Field<DateTime>("ExpiryDate"),
                                Description = d.Field<string>("Description"),
                                IsVerified = d.Field<bool>("IsVerified"),
                                StatusName = d.Field<string>("StatusName"),
                                StatusCode = d.Field<string>("StatusCode"),
                                IsActive = d.Field<bool>("IsActive"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),                                                
                                AccreditationBody = new AccreditationBodyV2(){ AccreditationBodyCode = d.Field<string>("AccreditationBodyCode") }, 
                                LastVerificationDate = d.Field<string>("LastVerificationDate"),                       
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierContact.GetSupplierContactList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
 
    }
}
