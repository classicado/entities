using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using CentralSupplierDatabase.Entities.MasterData;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkMasterSupplierAccreditationGrade : EntityBase
    {
        #region Properties

        public int LinkMasterSupplierAccreditationGradeID { get; set; }
        public int MasterSupplierAccreditationID { get; set; }
        public int AccreditationGradeID { get; set; }

        public List<LinkMasterSupplierAccreditationClass> Classes { get; set; }

        #endregion

        #region SelectMethods

        public List<LinkMasterSupplierAccreditationGrade> GetListByAccreditation()
        {
            List<LinkMasterSupplierAccreditationGrade> list = new List<LinkMasterSupplierAccreditationGrade>();
            LinkMasterSupplierAccreditationClass classObj = new LinkMasterSupplierAccreditationClass();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierAccreditationGradeByAccreditation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("MasterSupplierAccreditationID", SqlDbType.Int,  MasterSupplierAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierAccreditationGrade
                            {
                                AccreditationGradeID = d.Field<int>("AccreditationGradeID"),
                                MasterSupplierAccreditationID = d.Field<int>("MasterSupplierAccreditationID"),
                                LinkMasterSupplierAccreditationGradeID = d.Field<int>("LinkMasterSupplierAccreditationGradeID"),
                                Classes = classObj.GetListByGrade(d.Field<int>("LinkMasterSupplierAccreditationGradeID"))
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierAccreditationGrade.GeListByAccreditation");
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
        /// Inserts or updates the specified LinkMasterSupplierAccreditationGrade
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierAccreditationGrade", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterSupplierAccreditationID),
                    SQL.SQLParameter("AccreditationGradeID", SqlDbType.Int, AccreditationGradeID),
                    SQL.SQLParameter("LinkMasterSupplierAccreditationGradeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                });


                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["LinkMasterSupplierAccreditationGradeIDOut"].Value != DBNull.Value)
                    {
                        LinkMasterSupplierAccreditationGradeID = (int)sqlManager.CurrentCommand.Parameters["LinkMasterSupplierAccreditationGradeIDOut"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterAccreditation.AddUpdateLinkMasterSupplierAccreditationGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }


        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierAccreditationGrade", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterSupplierAccreditationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterAccreditation.DeleteLinkMasterSupplierAccreditationGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}