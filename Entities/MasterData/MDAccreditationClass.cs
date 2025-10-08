using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAccreditationClass : EntityBase
    {
        #region Properties

        public int AccreditationClassID { get; set; }
        public string Name { get; set; }
        public string Class { get; set; }
        public string Description { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }

        #endregion

        #region Select Methods
    

        public string GetAccreditationClassByCode(string classCode)
        {
            List<MDAccreditationClass> list = new List<MDAccreditationClass>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationClassByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.VarChar,  classCode)
                });

                if (dt.Rows.Count > 0)
                {
                    AccreditationClassID = dt.GetDataCellValue(0, "AccreditationClassID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code").ToString();
                    Name = dt.GetDataCellValue(0, "Name").ToString();
                    Description = dt.GetDataCellValue(0, "Description").ToString();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetAccreditationClassByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return Code.TrimStart('0') + "-" + Description;
        }

        public List<MDAccreditationClass> GetList()
        {
            List<MDAccreditationClass> list = new List<MDAccreditationClass>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationClassList", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationClass
                            {
                                AccreditationClassID = d.Field<int>("AccreditationClassID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive")
                            }).ToList<MDAccreditationClass>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationClass.GetList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion
    }
}