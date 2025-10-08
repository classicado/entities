using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using System.Configuration;

namespace CentralSupplierDatabase.Entities
{
    public class COPInputFileRowsEntity : EntityBase
    {
        #region Properties

        public int COPInputFileRowID { get; set; }
        public int COPInputFileID { get; set; }
        public int FileID { get; set; }
        public int RowNumber { get; set; }
        public string RowValue { get; set; }
        public string RowType { get; set; }
        public string ValidationStatus { get; set; }
        public string ValidationMessage { get; set; }
        public DateTime GenerateDate { get; set; }
        public DateTime CreatedDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int EditUserID { get; set; }

        #endregion
        public COPInputFileRowsEntity()
        {
            sqlManager = new SqlDataManager("DB_CSD_COP", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
        }
        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedCOPInputFileRows
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPInputFileRowsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPInputFileRowID",SqlDbType.Int , COPInputFileRowID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    COPInputFileRowID = dt.GetDataCellValue(0, "COPInputFileRowID").ToInt32();
                    COPInputFileID = dt.GetDataCellValue(0, "COPInputFileID").ToInt32();
                    FileID = dt.GetDataCellValue(0, "FileID").ToInt32();
                    RowNumber = dt.GetDataCellValue(0, "RowNumber").ToInt32();
                    RowValue = dt.GetDataCellValue(0, "RowValue");
                    RowType = dt.GetDataCellValue(0, "RowType");
                    ValidationStatus = dt.GetDataCellValue(0, "ValidationStatus");
                    ValidationMessage = dt.GetDataCellValue(0, "ValidationMessage");
                    GenerateDate = dt.GetDataCellValue(0, "GenerateDate").ToDateTime();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFileRows.SelectCOPInputFileRowsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all COPInputFileRows for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<COPInputFileRowsEntity> GetListSearch(string searchValue)
        {
            List<COPInputFileRowsEntity> list = new List<COPInputFileRowsEntity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetCOPInputFileRowsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new COPInputFileRowsEntity
                            {
                                COPInputFileRowID = d.Field<int>("COPInputFileRowID"),
                                COPInputFileID = d.Field<int>("COPInputFileID"),
                                FileID = d.Field<int>("FileID"),
                                RowNumber = d.Field<int>("RowNumber"),
                                RowValue = d.Field<string>("RowValue"),
                                RowType = d.Field<string>("RowType"),
                                ValidationStatus = d.Field<string>("ValidationStatus"),
                                ValidationMessage = d.Field<string>("ValidationMessage"),
                                GenerateDate = d.Field<DateTime>("GenerateDate"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                
                            }).ToList<COPInputFileRowsEntity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFileRows.SelectCOPInputFileRowsListSearch");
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
        /// Inserts or updates the specified COPInputFileRows
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateCOPInputFileRows", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("COPInputFileRowID",SqlDbType.Int, COPInputFileRowID),
                    SQL.SQLParameter("COPInputFileID", SqlDbType.Int, COPInputFileID),
                    SQL.SQLParameter("FileID", SqlDbType.Int, FileID),
                    SQL.SQLParameter("RowNumber", SqlDbType.Int, RowNumber),
                    SQL.SQLParameter("RowValue", SqlDbType.VarChar, RowValue),
                    SQL.SQLParameter("RowType", SqlDbType.VarChar, RowType),
                    SQL.SQLParameter("ValidationStatus", SqlDbType.VarChar, ValidationStatus),
                    SQL.SQLParameter("ValidationMessage", SqlDbType.VarChar, ValidationMessage),
                    SQL.SQLParameter("GenerateDate", SqlDbType.DateTime, GenerateDate),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("COPInputFileRowIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["COPInputFileRowIDOut"].Value != DBNull.Value)
                        {
                            COPInputFileRowID = (int)sqlManager.CurrentCommand.Parameters["COPInputFileRowIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFileRows.InsertUpdateCOPInputFileRows");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified COPInputFileRows
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteCOPInputFileRows", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("COPInputFileRowID",SqlDbType.Int , COPInputFileRowID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.COPInputFileRows.DeleteCOPInputFileRows");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}