using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAccreditationStatus : EntityBase
    {
        #region Properties

        public int AccreditationStatusID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public bool IsActive { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDAccreditationStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDAccreditationStatus> GetList()
        {
            List<MDAccreditationStatus> list = new List<MDAccreditationStatus>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationStatuses", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("AccreditationStatusID", SqlDbType.Int, AccreditationStatusID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationStatus
                            {
                                AccreditationStatusID = d.Field<int>("AccreditationStatusID"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive"),

                            }).ToList<MDAccreditationStatus>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationStatus.SelectMDAccreditationStatusListSearch");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }



        public void GetAccreditationStatusByName()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationStatusByName", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name)
                });

                if (dt.Rows.Count > 0)
                {
                    AccreditationStatusID = Convert.ToInt32(dt.Rows[0]["AccreditationStatusID"]);
                    Name = dt.Rows[0]["Name"].ToString();
                    Description = dt.Rows[0]["Description"].ToString();
                    IsActive = Convert.ToBoolean(dt.Rows[0]["IsActive"]);
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationStatus.GetAccreditationStatusByName");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

        }
        #endregion

    }
}