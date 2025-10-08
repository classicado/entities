using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAccreditationGrade : EntityBase
    {
        #region Properties

        public int AccreditationGradeID { get; set; }
        public string Name { get; set; }
        public string Class { get; set; }
        public string Description { get; set; }
        public string Code { get; set; }
        public bool IsActive { get; set; }
        public List<MDAccreditationClass> AccreditationClass { get; set; }

        #endregion

        #region Select Methods

        public string GetAccreditationGradeByCode(string gradeCode)
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationGradeByCode", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("Code", SqlDbType.VarChar,  gradeCode)
                });

                if (dt.Rows.Count > 0)
                {
                    AccreditationGradeID = dt.GetDataCellValue(0, "AccreditationGradeID").ToInt32();
                    Code = dt.GetDataCellValue(0, "Code").ToString();
                    Name = dt.GetDataCellValue(0, "Name").ToString();
                    Description = dt.GetDataCellValue(0, "Description").ToString();
                    IsActive = dt.GetDataCellValue(0, "IsActive").ToBoolean();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.GetAccreditationGradeByCode");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return Code.TrimStart('0')+"-"+ Description;
        }

        public List<MDAccreditationGrade> GetList()
        {
            List<MDAccreditationGrade> list = new List<MDAccreditationGrade>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAccreditationGradeList", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAccreditationGrade
                            {
                                AccreditationGradeID = d.Field<int>("AccreditationGradeID"),
                                Code = d.Field<string>("Code"),
                                Name = d.Field<string>("Name"),
                                Description = d.Field<string>("Description"),
                                IsActive = d.Field<bool>("IsActive")
                            }).ToList<MDAccreditationGrade>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDAccreditationBody.SelectMDAccreditationBodyListSearch");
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