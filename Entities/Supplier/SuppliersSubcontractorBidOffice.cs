using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SuppliersSubcontractorBidOffice: EntityBase
    {
        #region Properties

        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public string LegalName { get; set; }
        public string TradingName { get; set; }
        public string IDType { get; set; }
        public string IDNUmber { get; set; }
        public bool HasBidContact { get; set; }
        public string BidContactName { get; set; }
        public string BidContactSurname { get; set; }
        public string BidContactEmail { get; set; }

        #endregion

        #region Select Methods

        public List<SuppliersSubcontractorBidOffice> GetSuppliersSubcontractorBidOffice(int userID)
        {
            List<SuppliersSubcontractorBidOffice> list = new List<SuppliersSubcontractorBidOffice>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSuppliersSubcontractorBidOffice", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, userID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SuppliersSubcontractorBidOffice
                            {
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                LegalName = d.Field<string>("LegalName"),
                                TradingName = d.Field<string>("TradingName"),
                                IDType = d.Field<string>("IDType"),
                                IDNUmber = d.Field<string>("IDNUmber"),
                                HasBidContact = d.Field<bool>("HasBidContact"),
                                BidContactName = d.Field<string>("BidContactName"),
                                BidContactSurname = d.Field<string>("BidContactSurname"),
                                BidContactEmail = d.Field<string>("BidContactEmail"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SuppliersSubcontractorBidOffice.GetSuppliersSubcontractorBidOffice");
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
