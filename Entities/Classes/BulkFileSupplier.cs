using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class BulkFileSupplier : EntityBase 
    {
        #region Properties

        public int BulkFileSupplierID { get; set; }
        public int BulkFileID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string SupplierNumber { get; set; }
        public DateTime SupplierEditDate { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedBulkFileSupplier
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSupplierDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileSupplierID", SqlDbType.Int, BulkFileSupplierID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    BulkFileSupplierID = dt.GetDataCellValue(0, "BulkFileSupplierID").ToInt32();
                    BulkFileID = dt.GetDataCellValue(0, "BulkFileID").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierEditDate = dt.GetDataCellValue(0, "SupplierEditDate").ToDateTime();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileSupplier.SelectBulkFileSupplierDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all BulkFileSupplier for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<BulkFileSupplier> GetListSearch(int BulkFileID)
        {
            List<BulkFileSupplier> list = new List<BulkFileSupplier>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetBulkFileSupplierListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileID", SqlDbType.Int, BulkFileID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new BulkFileSupplier
                            {
                                BulkFileSupplierID = d.Field<int>("BulkFileSupplierID"),
                                BulkFileID = d.Field<int>("BulkFileID"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierEditDate = d.Field<DateTime>("SupplierEditDate"),

                            }).ToList<BulkFileSupplier>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileSupplier.SelectBulkFileSupplierListSearch");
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
        /// Inserts or updates the specified BulkFileSupplier
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateBulkFileSupplier", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("BulkFileSupplierID", SqlDbType.Int, BulkFileSupplierID),
                    SQL.SQLParameter("BulkFileID", SqlDbType.Int, BulkFileID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("SupplierEditDate", SqlDbType.DateTime, SupplierEditDate),
                    SQL.SQLParameter("BulkFileSupplierIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["BulkFileSupplierIDOut"].Value != DBNull.Value)
                        {
                            BulkFileSupplierID = (int)sqlManager.CurrentCommand.Parameters["BulkFileSupplierIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileSupplier.InsertUpdateBulkFileSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified BulkFileSupplier
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteBulkFileSupplier", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("BulkFileSupplierID", SqlDbType.Int, BulkFileSupplierID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.BulkFileSupplier.DeleteBulkFileSupplier");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}