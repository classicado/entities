using KooBoo.Framework;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities
{
    public class MDAssociationStatus : EntityBase
    {
        #region Properties

        public int AssociationStatusID { get; set; }
        public string Name { get; set; }
        public bool IsActive { get; set; }
        public DateTime EffectiveDate { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMDAssociationStatus
        /// </summary>
        /// <returns></returns>
        public void SelectMDAssociationStatusDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAssociationStatusDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AssociationStatusID", SqlDbType.Int, AssociationStatusID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    AssociationStatusID = dt.GetDataCellValue(0, "AssociationStatusID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                    EffectiveDate = dt.GetDataCellValue(0, "EffectiveDate").ToDateTime();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAssociationStatus.SelectMDAssociationStatusDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MDAssociationStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAssociationStatus> SelectMDAssociationStatusListSearch(string searchValue)
        {
            List<MDAssociationStatus> list = new List<MDAssociationStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAssociationStatusListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAssociationStatus
                            {
                                AssociationStatusID = d.Field<int>("AssociationStatusID"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDAssociationStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAssociationStatus.SelectMDAssociationStatusListSearch");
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
        /// Inserts or updates the specified MDAssociationStatus
        /// </summary>
        public void InsertUpdateMDAssociationStatus()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMDAssociationStatus", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("AssociationStatusID", SqlDbType.Int, AssociationStatusID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),
                    SQL.SQLParameter("EffectiveDate", SqlDbType.DateTime, EffectiveDate),
                    SQL.SQLParameter("AssociationStatusIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["AssociationStatusIDOut"].Value != DBNull.Value)
                    {
                        AssociationStatusID = (int)sqlManager.CurrentCommand.Parameters["AssociationStatusIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAssociationStatus.InsertUpdateMDAssociationStatus");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MDAssociationStatus
        /// </summary>
        public void DeleteMDAssociationStatus()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
