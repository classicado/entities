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
    public class BBBEEGenderClassificationDetails : EntityBase
    {
        #region Properties
        public int GenderID { get; set; }
        public string GenderName { get; set; }
        public int EthnicGroupID { get; set; }
        public string EthnicGroupName { get; set; }
        public int Value { get; set; }
        public decimal Percentage { get; set; }

        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        
        public int MasterBBBEEGenderClassificationID { get; set; }
        public int RequestBBBEEGenderClassificationID { get; set; }

        public int MasterBBBEEDetailsID { get; set; }
        public int RequestBBBEEDetailsID { get; set; }
        #endregion

        #region Select Methods

        public void GetDetail()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBBBEEGenderClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEGenderClassificationID", SqlDbType.Int, RequestBBBEEGenderClassificationID),
                    SQL.SQLParameter("MasterBBBEEGenderClassificationID", SqlDbType.Int, MasterBBBEEGenderClassificationID),
                });

                if (dt.Rows.Count > 0)
                {
                    MasterBBBEEGenderClassificationID = dt.GetDataCellValue(0, "MasterBBBEEGenderClassificationID").ToInt32();
                    RequestBBBEEGenderClassificationID = dt.GetDataCellValue(0, "RequestBBBEEGenderClassificationID").ToInt32();
                    MasterBBBEEDetailsID = dt.GetDataCellValue(0, "MasterBBBEEDetailsID").ToInt32();
                    RequestBBBEEDetailsID = dt.GetDataCellValue(0, "RequestBBBEEDetailsID").ToInt32();
                    GenderID = dt.GetDataCellValue(0, "GenderID").ToInt32();
                    GenderName = dt.GetDataCellValue(0, "GenderName").ToString();
                    EthnicGroupID = dt.GetDataCellValue(0, "EthnicGroupID").ToInt32();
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
        /// <returns></returns>
        public List<BBBEEGenderClassificationDetails> GetDetailsList()
        {
            List<BBBEEGenderClassificationDetails> list = new List<BBBEEGenderClassificationDetails>();
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBBBEEGenderClassificationDetailsList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BBBEEGenderClassificationDetails
                            {
                                MasterBBBEEGenderClassificationID = d.Field<int>("MasterBBBEEGenderClassificationID"),
                                RequestBBBEEGenderClassificationID = d.Field<int>("RequestBBBEEGenderClassificationID"),
                                MasterBBBEEDetailsID = d.Field<int>("MasterBBBEEDetailsID"),
                                RequestBBBEEDetailsID = d.Field<int>("RequestBBBEEDetailsID"),
                                GenderID = d.Field<int>("GenderID"),
                                GenderName = d.Field<string>("GenderName"),
                                EthnicGroupID = d.Field<int>("EthnicGroupID"),
                                EthnicGroupName = d.Field<string>("EthnicGroupName"),
                                Value = d.Field<int>("Value"),
                                Percentage = d.Field<decimal>("Percentage")

                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEGenderClassificationDetails.GetDetailsList");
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
        /// Inserts or updates the specified RequestBBBEEGenderClassificationDetails
        /// </summary>
        public void AddUpdateRequestBBBEEGenderClassificationDetails()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRequestBBBEEGenderClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestBBBEEGenderClassificationID", SqlDbType.Int, RequestBBBEEGenderClassificationID),
                    SQL.SQLParameter("RequestBBBEEDetailsID", SqlDbType.Int, RequestBBBEEDetailsID),
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID),
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID),
                    SQL.SQLParameter("Value", SqlDbType.Int, Value),
                    SQL.SQLParameter("Percentage", SqlDbType.Int, Percentage),
                    SQL.SQLParameter("MasterBBBEEGenderClassificationID", SqlDbType.Int, MasterBBBEEGenderClassificationID),
                    SQL.SQLParameter("RequestBBBEEGenderClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["RequestBBBEEGenderClassificationIDOut"].Value != DBNull.Value)
                    {
                        RequestBBBEEGenderClassificationID = (int)sqlManager.CurrentCommand.Parameters["RequestBBBEEGenderClassificationIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEGenderClassificationDetails.InsertUpdateRequestBBBEEGenderClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified MasterBBBEEGenderClassificationDetails
        /// </summary>
        public void AddUpdateMasterBBBEEGenderClassificationDetails()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterBBBEEGenderClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterBBBEEGenderClassificationID", SqlDbType.Int, MasterBBBEEGenderClassificationID),
                    SQL.SQLParameter("MasterBBBEEDetailsID", SqlDbType.Int, MasterBBBEEDetailsID),
                    SQL.SQLParameter("GenderID", SqlDbType.Int, GenderID),
                    SQL.SQLParameter("EthnicGroupID", SqlDbType.Int, EthnicGroupID),
                    SQL.SQLParameter("Value", SqlDbType.Int, Value),
                    SQL.SQLParameter("Percentage", SqlDbType.Decimal, Percentage),
                    SQL.SQLParameter("MasterBBBEEGenderClassificationIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["MasterBBBEEGenderClassificationIDOut"].Value != DBNull.Value)
                    {
                        MasterBBBEEGenderClassificationID = (int)sqlManager.CurrentCommand.Parameters["MasterBBBEEGenderClassificationIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BBBEEGenderClassificationDetails.InsertUpdateMasterBBBEEGenderClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RequestBBBEEGenderClassificationDetails
        /// </summary>
        public void Delete()
        {
            try
            {
                if (MasterSupplierIdentificationID != 0 && RequestSupplierIdentificationID == 0)
                {
                    sqlManager.ExcecuteNonQuery("DeleteMasterBBBEEGenderClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID) });
                }
                else if (MasterSupplierIdentificationID == 0 && RequestSupplierIdentificationID != 0)
                {
                    sqlManager.ExcecuteNonQuery("DeleteRequestBBBEEGenderClassificationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, RequestSupplierIdentificationID) });
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestBBBEEGenderClassificationDetails.DeleteMasterRequestBBBEEGenderClassificationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
