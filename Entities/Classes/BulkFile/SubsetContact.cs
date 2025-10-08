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
    public class SubsetContact : EntityBase
    {
        #region Properties
        public int ContactID { get; set; }
        public string ContactTypeCode { get; set; }
        public string ContactTypeName { get; set; }
        public bool IsPreferred { get; set; }
        public string Name { get; set; }
        public string Surname { get; set; }
        public string IdentificationTypeCode { get; set; }
        public string IdentificationTypeName { get; set; }
        public string SAIDNumber { get; set; }
        public string ForeignIDNumber { get; set; }
        public string ForeignPassportNumber { get; set; }
        public string WorkPermit { get; set; }
        public bool PreferCellphone { get; set; }
        public bool PreferEmail { get; set; }
        public bool PreferFax { get; set; }
        public bool PreferPostal { get; set; }
        public bool PreferSMS { get; set; }
        public bool PreferTelephone { get; set; }
        public string EmailAddress { get; set; }
        public string CellphoneNumber { get; set; }
        public string FaxNumber { get; set; }
        public string TelephoneNumber { get; set; }
        public bool CSDUser { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        //public string ContactTypeCode { get; set; }
        public List<ContactTypeV2> ContactTypes { get; set; }
        public string WorkPermitNumber { get; set; }
        public string TollFreeNumber { get; set; }
        public string WebsiteAddress { get; set; }
        public string FundingPartnerLegalName { get; set; }
        public string Field1 { get; set; } // Placeholder property
        public string Field2 { get; set; } // Placeholder property
        public string Field3 { get; set; } // Placeholder property 
        #endregion
 
        public List<SubsetContact> GetBulkFileSubsetContactList(string supplierNumber)
        {
            var list = new List<SubsetContact>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetContact", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SubsetContact
                            {
                                ContactID = d.Field<int>("ContactID"),
                                //ContactTypeCode = d.Field<string>("ContactTypeCode"),
                                IsPreferred = d.Field<bool>("IsPreferred"),
                                Name = d.Field<string>("Name"),
                                Surname = d.Field<string>("Surname"),
                                IdentificationTypeCode = d.Field<string>("IdentificationTypeCode"),
                                SAIDNumber = d.Field<string>("SAIDNumber"),
                                ForeignIDNumber = d.Field<string>("ForeignIDNumber"),
                                ForeignPassportNumber = d.Field<string>("ForeignPassportNumber"),
                                WorkPermitNumber = d.Field<string>("WorkPermit"),
                                PreferCellphone = d.Field<bool>("PreferCellphone"),
                                PreferEmail = d.Field<bool>("PreferEmail"),
                                PreferFax = d.Field<bool>("PreferFax"),
                                PreferPostal = d.Field<bool>("PreferPostal"),
                                PreferSMS = d.Field<bool>("PreferSMS"),
                                PreferTelephone = d.Field<bool>("PreferTelephone"),
                                EmailAddress = d.Field<string>("EmailAddress"),
                                CellphoneNumber = d.Field<string>("CellphoneNumber"),
                                FaxNumber = d.Field<string>("FaxNumber"),
                                TelephoneNumber = d.Field<string>("TelephoneNumber"),
                                TollFreeNumber = d.Field<string>("TollFreeNumber"),
                                WebsiteAddress = d.Field<string>("WebsiteAddress"),
                                FundingPartnerLegalName = d.Field<string>("FundingPartnerLegalName"),
                                CSDUser = d.Field<bool>("CSDUser"),
                                IsActive = d.Field<bool>("IsActive"),
                                Field1 = d.Field<string>("Field1"),
                                Field2 = d.Field<string>("Field2"),
                                Field3 = d.Field<string>("Field3"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                ContactTypeCode = d.Field<string>("ContactTypeCode"),
                                ContactTypeName = d.Field<string>("ContactTypeName"),
                                IdentificationTypeName = d.Field<string>("IdentificationTypeName"),
                                WorkPermit = d.Field<string>("WorkPermit") 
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
