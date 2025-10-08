using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class MasterCommodity : EntityBase
    {
        #region Properties

        public int MasterCommodityID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public bool IsActive { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedMasterCommodity
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityDetails", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    MasterCommodityID = dt.GetDataCellValue(0, "MasterCommodityID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodity.SelectMasterCommodityDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all MasterCommodity for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MasterCommodity> GetListSearch(string searchValue)
        {
            List<MasterCommodity> list = new List<MasterCommodity>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterCommodityListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MasterCommodity
                            {
                                MasterCommodityID = d.Field<int>("MasterCommodityID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                IsActive = d.Field<bool>("IsActive"),

                            }).ToList<MasterCommodity>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodity.SelectMasterCommodityListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Insert Update Methods

        public void SetCutoffThreshold(int cutoffThreshold)
        {
            try
            {
                sqlManager.ExcecuteNonQuery("UpdateCutoffThreshold", CommandType.StoredProcedure, new List<SqlParameter>()
         {
             SQL.SQLParameter("CutoffThreshold", SqlDbType.Int, cutoffThreshold)

         });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodity.InsertUpdateMasterCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Inserts or updates the specified MasterCommodity
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityID", SqlDbType.Int, MasterCommodityID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.Text, Description),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("IsActive", SqlDbType.Bit, IsActive),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodity.InsertUpdateMasterCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified MasterCommodity
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteMasterCommodity", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodity.DeleteMasterCommodity");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}