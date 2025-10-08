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
    public class SubsetAssociation : EntityBase
    {
        #region Properties
        public int AssociationID { get; set; }
        public string SupplierNumberRequestor { get; set; }
        public string SupplierNumberRequested { get; set; }
        public string AssociationTypeCode { get; set; }
        public string AssociationTypeName { get; set; }
        public string AssociationStatusTypeCode { get; set; }
        public string AssociationStatusTypeName { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime EditDate { get; set; }
        #endregion

        public List<SubsetAssociation> GetBulkFileSubsetAssociationList(string supplierNumber)
        {
            var list = new List<SubsetAssociation>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetBulkFileSubsetAssociation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, supplierNumber),
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SubsetAssociation
                            {
                                AssociationID = d.Field<int>("MasterAssociationID"),
                                SupplierNumberRequestor = d.Field<string>("SupplierNumberRequestor"),
                                SupplierNumberRequested = d.Field<string>("SupplierNumberRequested"),
                                AssociationTypeCode = d.Field<string>("AssociationTypeCode"),
                                AssociationTypeName = d.Field<string>("AssociationTypeName"),
                                AssociationStatusTypeCode = d.Field<string>("AssociationStatusTypeCode"),
                                AssociationStatusTypeName = d.Field<string>("AssociationStatusTypeName"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"), 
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
