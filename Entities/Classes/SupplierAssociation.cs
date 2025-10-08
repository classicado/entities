using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.DataObjects;
using CentralSupplierDatabase.Framework;

namespace CentralSupplierDatabase.Entities.Classes
{
    public class SupplierAssociation : EntityBase
    {
        #region Properties
        public int MasterAssociationID { get; set; }
        public int RequestId { get; set; }
        public int RequestDetailID { get; set; }
        public int SupplierIdentificationIDRequestor { get; set; }
        public int SupplierIdentificationIDRequested { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public int AssociationID { get; set; }
        public string SupplierNumber { get; set; } //Requestor
        public string SupplierName { get; set; } //Requested , Legal Name
        public string Association { get; set; }
        public string AssociationType { get; set; }
        public int AssociationStatusID { get; set; }
        public int AssociationTypeID { get; set; }
        public string AssociationTypeName { get; set; }
        public string AssociationStatusName { get; set; }
        public string AssociationTypeCode { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public string EditedBy { get; set; }
        public string CreatedBy { get; set; }
        public string RFlag { get; set; } //ToDo: refactor name
        public bool RemoveFullRequest { get; set; }
        public bool RecordExists { get; set; }
        public DateTime SubmitDate { get; set; }
        #endregion

        #region Select Methods

        public void GetAssociationDetails(int requestSupplierIdentificationID, int masterSupplierIdentificationID, int masterSubSet, int requestSubSet, string supplierNumber = "", string AssociationCode = "")
        {
            RecordExists = false;

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetAssociationDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AssociationID", SqlDbType.Int, AssociationID),
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID),
                    SQL.SQLParameter("MasterSubSet", SqlDbType.Int, masterSubSet),
                    SQL.SQLParameter("RequestSubSet", SqlDbType.Int, requestSubSet),
                    SQL.SQLParameter("SupplierNumber", SqlDbType.VarChar, supplierNumber),
                    SQL.SQLParameter("AssociationCode", SqlDbType.VarChar, AssociationCode),
                });

                if (dt.Rows.Count > 0)
                {
                    RecordExists = true;
                    SupplierNumber = dt.GetDataCellValue(0, "SupplierNumber");
                    SupplierName = dt.GetDataCellValue(0, "SupplierName");
                    AssociationType = dt.GetDataCellValue(0, "AssociationTypeID");
                    AssociationTypeCode = dt.GetDataCellValue(0, "Code");
                    AssociationID = dt.GetDataCellValue(0, "AssociationID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    SupplierIdentificationIDRequestor = dt.GetDataCellValue(0, "SupplierIdentificationIDRequestor").ToInt32();
                    SupplierIdentificationIDRequested = dt.GetDataCellValue(0, "SupplierIdentificationIDRequested").ToInt32();
                    EditedBy = dt.GetDataCellValue(0, "EditedBy");
                    AssociationStatusName = dt.GetDataCellValue(0, "AssociationStatusName");
                    AssociationStatusID = dt.GetDataCellValue(0, "AssociationStatusID").ToInt32();
                    AssociationTypeID = dt.GetDataCellValue(0, "AssociationTypeID").ToInt32();
                    AssociationTypeName = dt.GetDataCellValue(0, "AssociationTypeName");
                    MasterSupplierIdentificationID = dt.GetDataCellValue(0, "MasterSupplierIdentificationID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    CreatedBy = dt.GetDataCellValue(0, "CreatedBy");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    SubmitDate = dt.GetDataCellValue(0, "SubmitDate").ToDateTime();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierAssociation.GetAssociationDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupplierAssociation> SupplierSearch(string searchValue)
        {
            List<SupplierAssociation> list = new List<SupplierAssociation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("SupplierNumberSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierAssociation
                            {
                                SupplierName = d.Field<string>("LegalName"),
                            }).ToList<SupplierAssociation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierAssociation.SupplierNumberSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierAssociation> GetSupplierAssociationList(int requestSupplierIdentificationID, int masterSupplierIdentificationID)
        {
            var list = new List<SupplierAssociation>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetSupplierAssociationList", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierIdentificationID", SqlDbType.Int, requestSupplierIdentificationID),
                    SQL.SQLParameter("MasterSupplierIdentificationID", SqlDbType.Int, masterSupplierIdentificationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierAssociation
                            {
                                AssociationID = d.Field<int>("AssociationID"),
                                SupplierNumber = d.Field<string>("SupplierNumber"),
                                SupplierName = d.Field<string>("SupplierName"),
                                Association = d.Field<string>("Association"),
                                AssociationType = d.Field<string>("AssociationType"),
                                AssociationStatusName = d.Field<string>("AssociationStatus"),
                                RFlag = d.Field<string>("RFlag"),
                                MasterAssociationID = d.Field<int>("MasterAssociationID"),
                                AssociationStatusID = d.Field<int>("AssociationStatusID")
                            }).ToList<SupplierAssociation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetSupplierAssociationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierDetailAssociation> GetSupplierDetailAssociationList(String SearchValue)
        {
            var list = new List<SupplierDetailAssociation>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailsAssociation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SearchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierDetailAssociation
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
                            }).ToList<SupplierDetailAssociation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetSupplierAssociationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierDetailAssociationV2> GetSupplierDetailAssociationListV2(String SearchValue)
        {
            var list = new List<SupplierDetailAssociationV2>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetMasterSupplierDetailsAssociation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierNumber", SqlDbType.VarChar, SearchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierDetailAssociationV2
                            {
                                AssociationID = d.Field<int>("MasterAssociationID"),
                                SupplierNumberRequestor = d.Field<string>("SupplierNumberRequestor"),
                                SupplierNumberRequested = d.Field<string>("SupplierNumberRequested"),
                                AssociationTypeCode = d.Field<string>("AssociationTypeCode"),
                                AssociationStatusTypeCode = d.Field<string>("AssociationStatusTypeCode"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditDate = d.Field<DateTime>("EditDate"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Suppliers.GetSupplierAssociationList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }


        public List<SupplierAssociation> GetAssociationDetailRecords()
        {
            var list = new List<SupplierAssociation>();

            try
            {
                //This Stored proc still needs to be updated.
                var dt = sqlManager.ExcecuteDataTable("GetRequestAssociationDetailRecords", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestID", SqlDbType.Int, RequestId)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierAssociation
                            {
                                RequestId = RequestId,
                                RequestDetailID = d.Field<int>("RequestDetailID"),
                                AssociationID = d.Field<int>("RequestAssociationID"),
                            }).ToList<SupplierAssociation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierAssociation.GetAssociationDetailRecords");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        #region Insert Update Methods

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateAssociation", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestorID", SqlDbType.Int, SupplierIdentificationIDRequestor),
                    SQL.SQLParameter("RequestedID", SqlDbType.Int, SupplierIdentificationIDRequested),
                    SQL.SQLParameter("AssociationID", SqlDbType.Int, AssociationID),
                    SQL.SQLParameter("AssociationTypeID", SqlDbType.Int, AssociationTypeID),
                    SQL.SQLParameter("AssociationStatusID ", SqlDbType.Int, AssociationStatusID),
                    SQL.SQLParameter("EditUserID ", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("AssociationIDOut", SqlDbType.Int, 4, ParameterDirection.Output),
                    SQL.SQLParameter("SubmitDate", SqlDbType.DateTime, SubmitDate.NormalizeDateTime()),
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["AssociationIDOut"].Value != DBNull.Value)
                    {
                        AssociationID = (int)sqlManager.CurrentCommand.Parameters["AssociationIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierAssociation.AddUpdateRequestSupplierAssociation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public void AddUpdateMaster()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateAssociationMaster", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestorID", SqlDbType.Int, SupplierIdentificationIDRequestor),
                    SQL.SQLParameter("RequestedID", SqlDbType.Int, SupplierIdentificationIDRequested),
                    SQL.SQLParameter("AssociationID", SqlDbType.Int, AssociationID),
                    SQL.SQLParameter("AssociationTypeID", SqlDbType.Int, AssociationTypeID),
                    SQL.SQLParameter("AssociationStatusID ", SqlDbType.Int, AssociationStatusID),
                    SQL.SQLParameter("EditUserID ", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestSupplierAssociation.AddUpdateRequestSupplierAssociation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        public void DeleteRequestAssociation()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("DeleteAssociationRequest", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AssociationID", SqlDbType.Int, AssociationID),
                    SQL.SQLParameter("RemoveFullRequestOut", SqlDbType.Bit, 1, ParameterDirection.Output)
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["RemoveFullRequestOut"].Value != DBNull.Value)
                    {
                        RemoveFullRequest = (bool)sqlManager.CurrentCommand.Parameters["RemoveFullRequestOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.SupplierAssociation.DeleteRequestAssociation");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}
