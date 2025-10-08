using CentralSupplierDatabase.Entities.Supplier.Contact;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using CentralSupplierDatabase.Models.Response.PoAValidation;
using CentralSupplierDatabase.Entities.MasterData;
using System.ComponentModel.DataAnnotations;

namespace CentralSupplierDatabase.Entities.PoAValidation
{
    public class PoAValidity : EntityBase
    {
        #region Properties
        public int PoAValidityID { get; set; }
        public int MasterAddressFileID { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool? Deleted { get; set; }
        public string Comment { get; set; }
        public string SupplierValidity { get; set; }
        public string AddressValidity { get; set; }
        public string PoADocumentTypeValidity { get; set; }
        public string DateOfThePoAValidity { get; set; }
        public string PoAValidityStatus { get; set; }
        public List<PoAValidationChartDataPoint> chartDataPoints { get; set; }
        public bool? InvalidAddressesQ1 { get; set; }
        public bool? InvalidAddressesQ2 { get; set; }
        public bool? InvalidNamesQ1 { get; set; }
        public bool? InvalidNamesQ2 { get; set; }
        public bool? InvalidNamesQ3 { get; set; }
        public bool? InvalidDocumentTypesQ1 { get; set; }
        public bool? InvalidDocumentTypesQ2 { get; set; }
        public bool? InvalidDatesQ1 { get; set; }
        public bool? InvalidDatesQ2 { get; set; }
        public bool? OtherQ1 { get; set; }
        public bool? OtherQ2 { get; set; }
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the PoAValidity
        /// </summary>
        /// <returns></returns>
        public List<PoAValidity> GetPoAValidities()
        {
            List<PoAValidity> list = new List<PoAValidity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPoAValidities", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new PoAValidity
                            {
                                PoAValidityID = d.Field<int>("PoAValidityID"),
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                Comment = d.Field<string>("Comment"),
                                SupplierValidity = d.Field<string>("SupplierValidity"),
                                AddressValidity = d.Field<string>("AddressValidity"),
                                PoADocumentTypeValidity = d.Field<string>("PoADocumentTypeValidity"),
                                DateOfThePoAValidity = d.Field<string>("DateOfThePoAValidity"),
                                PoAValidityStatus = d.Field<string>("PoAValidityStatus")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PoAValidity.GetPoAValidities");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return list;
        }

        /// <summary>
        /// Selects the details for the specific PoAValidity
        /// </summary>
        /// <returns></returns>
        public PoAValidity GetPoAValidityByMasterAddressFileID()
        {
            PoAValidity poAValidity = new PoAValidity();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetPoAValidityByMasterAddressFileID", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID)
                    });

                if (dt.Rows.Count > 0)
                {
                    poAValidity = (from d in dt.AsEnumerable()
                            select new PoAValidity
                            {
                                PoAValidityID = d.Field<int>("PoAValidityID"),
                                MasterAddressFileID = d.Field<int>("MasterAddressFileID"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                Comment = d.Field<string>("Comment"),
                                SupplierValidity = d.Field<string>("SupplierValidity"),
                                AddressValidity = d.Field<string>("AddressValidity"),
                                PoADocumentTypeValidity = d.Field<string>("PoADocumentTypeValidity"),
                                DateOfThePoAValidity = d.Field<string>("DateOfThePoAValidity"),
                                PoAValidityStatus = d.Field<string>("PoAValidityStatus"),
                                InvalidAddressesQ1 = d.Field<bool>("InvalidAddressesQ1"),
                                InvalidAddressesQ2 = d.Field<bool>("InvalidAddressesQ2"),
                                InvalidNamesQ1 = d.Field<bool>("InvalidNamesQ1"),
                                InvalidNamesQ2 = d.Field<bool>("InvalidNamesQ2"),
                                InvalidNamesQ3 = d.Field<bool>("InvalidNamesQ3"),
                                InvalidDocumentTypesQ1 = d.Field<bool>("InvalidDocumentTypesQ1"),
                                InvalidDocumentTypesQ2 = d.Field<bool>("InvalidDocumentTypesQ2"),
                                InvalidDatesQ1 = d.Field<bool>("InvalidDatesQ1"),
                                InvalidDatesQ2 = d.Field<bool>("InvalidDatesQ2"),
                                OtherQ1 = d.Field<bool>("OtherQ1"),
                                OtherQ2 = d.Field<bool>("OtherQ2"),
                            }).FirstOrDefault();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PoAValidity.GetPoAValidities");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return poAValidity;
        }

        /// <summary>
        /// Selects the details for the PoAValidity
        /// </summary>
        /// <returns></returns>
        public PoAChartResponse GetPoAValiditiesDataPoints()
        {
            List<PoADataPointResponse> list = new List<PoADataPointResponse>();
            PoAChartResponse poAChartResponse = new PoAChartResponse();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("PullDataPointsForTheRejectedPoAValidity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new PoADataPointResponse
                            {
                                NotVerifiedPerProvince = d.Field<int>("NotVerifiedPerProvince"),
                                Name = d.Field<string>("Name")
                            }).ToList();

                    //Sum then group by provinces
                    var groupedList = list
                          .GroupBy(t => t.Name)
                          .Select(t => new PoADataPointResponse { Name = t.Key, NotVerifiedPerProvince = t.Sum(u => u.NotVerifiedPerProvince) }).ToList();

                    poAChartResponse.PoADataPointResponses = groupedList;
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PoADataPointResponse.GetPoAValiditiesDataPoints");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return poAChartResponse;
        }

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts the specified PoAValidity
        /// </summary>
        public void AddPoAValidity()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddPoAValidity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAddressFileID", SqlDbType.Int, MasterAddressFileID),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("Comment", SqlDbType.VarChar, Comment),
                    SQL.SQLParameter("SupplierValidity", SqlDbType.VarChar, SupplierValidity),
                    SQL.SQLParameter("AddressValidity", SqlDbType.VarChar, AddressValidity),
                    SQL.SQLParameter("PoADocumentTypeValidity", SqlDbType.VarChar, PoADocumentTypeValidity),
                    SQL.SQLParameter("DateOfThePoAValidity", SqlDbType.VarChar, DateOfThePoAValidity),
                    SQL.SQLParameter("PoAValidityStatus", SqlDbType.VarChar, PoAValidityStatus),
                    SQL.SQLParameter("InvalidAddressesQ1", SqlDbType.Bit, InvalidAddressesQ1),
                    SQL.SQLParameter("InvalidAddressesQ2", SqlDbType.Bit, InvalidAddressesQ2),
                    SQL.SQLParameter("InvalidNamesQ1", SqlDbType.Bit, InvalidNamesQ1),
                    SQL.SQLParameter("InvalidNamesQ2", SqlDbType.Bit, InvalidNamesQ2),
                    SQL.SQLParameter("InvalidNamesQ3", SqlDbType.Bit, InvalidNamesQ3),
                    SQL.SQLParameter("InvalidDocumentTypesQ1", SqlDbType.Bit, InvalidDocumentTypesQ1),
                    SQL.SQLParameter("InvalidDocumentTypesQ2", SqlDbType.Bit, InvalidDocumentTypesQ2),
                    SQL.SQLParameter("InvalidDatesQ1", SqlDbType.Bit, InvalidDatesQ1),
                    SQL.SQLParameter("InvalidDatesQ2", SqlDbType.Bit, InvalidDatesQ2),
                    SQL.SQLParameter("OtherQ1", SqlDbType.Bit, OtherQ1),
                    SQL.SQLParameter("OtherQ2", SqlDbType.Bit, OtherQ2)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.PoAValidation.AddPoAValidity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion



    }
}
