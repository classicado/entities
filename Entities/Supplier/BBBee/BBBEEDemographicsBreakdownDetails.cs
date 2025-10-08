using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class BBBEEDemographicsBreakdownDetails : EntityBase
    {
        #region Properties
        public int MasterGenderClassificationID { get; set; }
        public int RequestGenderClassificationID { get; set; }
        public int DemographicsID { get; set; }
        public string DemographicsName { get; set; }
        public int RaceValue { get; set; }
        public decimal RacePercenatge { get; set; }
        public int Value { get; set; }
        public decimal Percentage { get; set; }

        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }

        public int MasterBBBEEDemographicsBreakdownID { get; set; }
        public int RequestBBBEEDemographicsBreakdownID { get; set; }

        public int MasterBBBEEDetailsID { get; set; }
        public int RequestBBBEEDetailsID { get; set; }

        #endregion

        #region Select Methods

        public void GetDetail()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBBBEEDemographicsBreakdownDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEDemographicsBreakdownID", SqlDbType.Int, RequestBBBEEDemographicsBreakdownID),
                    SQL.SQLParameter("MasterBBBEEDemographicsBreakdownID", SqlDbType.Int, MasterBBBEEDemographicsBreakdownID),
                });

                if (dt.Rows.Count > 0)
                {
                    MasterBBBEEDemographicsBreakdownID = dt.GetDataCellValue(0, "MasterBBBEEDemographicsBreakdownID").ToInt32();
                    RequestBBBEEDemographicsBreakdownID = dt.GetDataCellValue(0, "RequestBBBEEDemographicsBreakdownID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    MasterGenderClassificationID = dt.GetDataCellValue(0, "MasterGenderClassificationID").ToInt32();
                    RequestGenderClassificationID = dt.GetDataCellValue(0, "RequestGenderClassificationID").ToInt32();
                    DemographicsName = dt.GetDataCellValue(0, "DemographicsName").ToString();
                    DemographicsID = dt.GetDataCellValue(0, "DemographicsID").ToInt32();
                    Value = dt.GetDataCellValue(0, "Value").ToInt32();
                    Percentage = decimal.Parse(dt.GetDataCellValue(0, "Percentage"));
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierBBBEEDetails.SelectLinkMasterSupplierBBBEEDetailsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

        }

        /// <summary>
        /// 
        /// </summary>        
        public List<BBBEEDemographicsBreakdownDetails> GetDetailsList()
        {
            List<BBBEEDemographicsBreakdownDetails> list = new List<BBBEEDemographicsBreakdownDetails>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBBBEEDemographicsBreakdownDetailsList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID)

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BBBEEDemographicsBreakdownDetails
                            {
                                MasterBBBEEDemographicsBreakdownID = d.Field<int>("MasterBBBEEDemographicsBreakdownID"),
                                RequestBBBEEDemographicsBreakdownID = d.Field<int>("RequestBBBEEDemographicsBreakdownID"),
                                MasterBBBEEDetailsID = d.Field<int>("MasterBBBEEDetailsID"),
                                RequestBBBEEDetailsID = d.Field<int>("RequestBBBEEDetailsID"),
                                MasterGenderClassificationID = d.Field<int>("MasterBBBEEGenderClassificationID"),
                                RequestGenderClassificationID = d.Field<int>("RequestBBBEEGenderClassificationID"),
                                DemographicsID = d.Field<int>("DemographicsID"),
                                DemographicsName = d.Field<string>("DemographicsName"),
                                RaceValue = d.Field<int>("RaceValue"),
                                RacePercenatge = d.Field<decimal>("RacePercentage"),
                                Value = d.Field<int>("Value"),
                                Percentage = d.Field<decimal>("Percentage")
                            }).ToList<BBBEEDemographicsBreakdownDetails>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEDemographicsBreakdownDetails.BBBEEGenderClassificationDetails");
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
        /// Inserts or updates the specified RequestBBBEEDemographicsBreakdownDetails
        /// </summary>
        public void AddUpdateRequestBBBEEDemographicsBreakdownDetails()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestBBBEEDemographicsBreakdownDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEEDemographicsBreakdownID", SqlDbType.Int, MasterBBBEEDemographicsBreakdownID),
                    SQL.SQLParameter("RequestBBBEEDemographicsBreakdownID", SqlDbType.Int, RequestBBBEEDemographicsBreakdownID),
                    SQL.SQLParameter("RequestBBBEEGenderClassificationID", SqlDbType.Int, RequestGenderClassificationID),
                    SQL.SQLParameter("DemographicsID", SqlDbType.Int, DemographicsID),
                    SQL.SQLParameter("Value", SqlDbType.Int, Value),
                    SQL.SQLParameter("Percentage", SqlDbType.Int, Percentage),
                    SQL.SQLParameter("RequestBBBEEDemographicsBreakdownIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RequestBBBEEDemographicsBreakdownIDOut"].Value != DBNull.Value)
                    {
                        RequestBBBEEDemographicsBreakdownID = (int)sqlManager.CurrentCommand.Parameters["RequestBBBEEDemographicsBreakdownIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEDemographicsBreakdownDetails.BBBEEDemographicsBreakdownDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified MasterBBBEEDemographicsBreakdownDetails
        /// </summary>
        public void AddUpdateMasterBBBEEDemographicsBreakdownDetails()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBBBEEDemographicsBreakdownDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEEDemographicsBreakdownID", SqlDbType.Int, MasterBBBEEDemographicsBreakdownID),
                    SQL.SQLParameter("MasterBBBEEGenderClassificationID", SqlDbType.Int, MasterGenderClassificationID),
                    SQL.SQLParameter("DemographicsID", SqlDbType.Int, DemographicsID),
                    SQL.SQLParameter("Value", SqlDbType.Int, Value),
                    SQL.SQLParameter("Percentage", SqlDbType.Decimal, Percentage),
                    SQL.SQLParameter("MasterBBBEEDemographicsBreakdownIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterBBBEEDemographicsBreakdownIDOut"].Value != DBNull.Value)
                    {
                        MasterBBBEEDemographicsBreakdownID = (int)sqlManager.CurrentCommand.Parameters["MasterBBBEEDemographicsBreakdownIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEDemographicsBreakdownDetails.AddUpdateMasterBBBEEDemographicsBreakdownDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestBBBEEDemographicsBreakdownDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                if (MasterSupplierIdentificationID != 0 && RequestSupplierIdentificationID == 0)
                {
                    sqlManager.ExcecuteNonQuery("DeleteMasterBBBEEDemographicsBreakdownDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID) });
                }
                else if (MasterSupplierIdentificationID == 0 && RequestSupplierIdentificationID != 0)
                {
                    sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEDemographicsBreakdownDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID) });
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEDemographicsBreakdownDetails.DeleteMasterRequestBBBEEDemographicsBreakdownDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
