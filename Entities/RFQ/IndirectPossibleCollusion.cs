using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class IndirectPossibleCollusion : EntityBase
    {
        #region Properties

        public int IndirectPossibleCollusionId { get; set; }
        public int IDTypeID { get; set; }
        public int MasterOwnershipID { get; set; }
        public string SupplierNumber { get; set; }
        public string Name { get; set; }
        public string IDTypeDesc { get; set; }
        public string LegalName { get; set; }
        public string IDNumber { get; set; }
        public DateTime CreateDate { get; set; }
        public DateTime EditeDate { get; set; }
        public bool Deleted { get; set; }
        public bool IsActive { get; set; }
        public int RFQId { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedIndirectPossibleCollusion
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndirectPossibleCollusionDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IndirectPossibleCollusionId", SqlDbType.Int, IndirectPossibleCollusionId)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    IndirectPossibleCollusionId = dt.GetDataCellValue(0, "IndirectPossibleCollusionId").ToInt32();
                    IDTypeID = dt.GetDataCellValue(0, "IDTypeID").ToInt32();
                    MasterOwnershipID = dt.GetDataCellValue(0, "MasterOwnershipID").ToInt32();
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    Name = dt.GetDataCellValue(0, "Name");
                    IDTypeDesc = dt.GetDataCellValue(0, "IDTypeDesc");
                    LegalName = dt.GetDataCellValue(0, "LegalName");
                    IDNumber = dt.GetDataCellValue(0, "IDNumber");
                    CreateDate = dt.GetDataCellValue(0, "CreateDate").ToDateTime();
                    EditeDate = dt.GetDataCellValue(0, "EditeDate").ToDateTime();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    RFQId = dt.GetDataCellValue(0, "RFQId").ToInt32();
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndirectPossibleCollusion.SelectIndirectPossibleCollusionDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all IndirectPossibleCollusion for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<IndirectPossibleCollusion> GetListSearch(string searchValue)
        {
            List<IndirectPossibleCollusion> list = new List<IndirectPossibleCollusion>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetIndirectPossibleCollusionListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new IndirectPossibleCollusion
                            {
                                IndirectPossibleCollusionId = d.Field<int>("IndirectPossibleCollusionId"),
                                IDTypeID = d.Field<int>("IDTypeID"),
                                MasterOwnershipID = d.Field<int>("MasterOwnershipID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                Name = d.Field<string>("Name"),
                                IDTypeDesc = d.Field<string>("IDTypeDesc"),
                                LegalName = d.Field<string>("LegalName"),
                                IDNumber = d.Field<string>("IDNumber"),
                                CreateDate = d.Field<DateTime>("CreateDate"),
                                EditeDate = d.Field<DateTime>("EditeDate"),
                                Deleted = d.Field<bool>("Deleted"),
                                IsActive = d.Field<bool>("IsActive"),
                                RFQId = d.Field<int>("RFQId"),
                                MasterSupplierIdentificationID = d.Field<int>("MasterSupplierIdentificationID"),
                                
                            }).ToList<IndirectPossibleCollusion>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndirectPossibleCollusion.SelectIndirectPossibleCollusionListSearch");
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
        /// Inserts or updates the specified IndirectPossibleCollusion
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateIndirectPossibleCollusion", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("IndirectPossibleCollusionId", SqlDbType.Int, IndirectPossibleCollusionId),
                    SQL.SQLParameter("IDTypeID", SqlDbType.Int, IDTypeID),
                    SQL.SQLParameter("MasterOwnershipID", SqlDbType.Int, MasterOwnershipID),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, SupplierNumber),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IDTypeDesc", SqlDbType.VarChar, IDTypeDesc),
                    SQL.SQLParameter("LegalName", SqlDbType.VarChar, LegalName),
                    SQL.SQLParameter("IDNumber", SqlDbType.VarChar, IDNumber),
                    SQL.SQLParameter("CreateDate", SqlDbType.DateTime, CreateDate),
                    SQL.SQLParameter("EditeDate", SqlDbType.DateTime, EditeDate),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("RFQId", SqlDbType.Int, RFQId),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, MasterSupplierIdentificationID),
                    SQL.SQLParameter("IndirectPossibleCollusionIdOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["IndirectPossibleCollusionIdOut"].Value != DBNull.Value)
                        {
                            IndirectPossibleCollusionId = (int)sqlManager.CurrentCommand.Parameters["IndirectPossibleCollusionIdOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndirectPossibleCollusion.InsertUpdateIndirectPossibleCollusion");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified IndirectPossibleCollusion
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteIndirectPossibleCollusion", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("IndirectPossibleCollusionId", SqlDbType.Int, IndirectPossibleCollusionId)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.IndirectPossibleCollusion.DeleteIndirectPossibleCollusion");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}