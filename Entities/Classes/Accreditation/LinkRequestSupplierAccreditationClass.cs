using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkRequestSupplierAccreditationClass : EntityBase
    {
        #region Properties

        public int RequestSupplierAccreditationID { get; set; }
        public int LinkRequestSupplierAccreditationClassID { get; set; }
        public int LinkRequestSupplierAccreditationGradeID { get; set; }
        public int AccreditationClassID { get; set; }

        #endregion


        #region Select Methods

        /// <summary>
        /// Inserts or updates the specified LinkRequestSupplierAccreditationGrade
        /// </summary>
        public List<LinkRequestSupplierAccreditationClass> GetDetails()
        {
            List<LinkRequestSupplierAccreditationClass> accreditationGradeList = new List<LinkRequestSupplierAccreditationClass>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAccreditationClass", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("RequestAccreditationGradeID", SqlDbType.Int, LinkRequestSupplierAccreditationGradeID),
                });

                if (dt.Rows.Count > 0)
                {
                    accreditationGradeList = (from d in dt.AsEnumerable()
                                              select new LinkRequestSupplierAccreditationClass
                                              {
                                                  AccreditationClassID = d.Field<int>("AccreditationClassID"),
                                              }).ToList<LinkRequestSupplierAccreditationClass>();

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.GetLinkRequestSupplierAccreditationGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
            return accreditationGradeList;
        }

        #region Select Methods

        public List<LinkRequestSupplierAccreditationClass> GetListByGrade(int linkRequestSupplierAccreditationGradeID)
        {
            List<LinkRequestSupplierAccreditationClass> list = new List<LinkRequestSupplierAccreditationClass>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAccreditationClassByGrade", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkRequestSupplierAccreditationGradeID", SqlDbType.Int,  linkRequestSupplierAccreditationGradeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierAccreditationClass
                            {
                                AccreditationClassID = d.Field<int>("AccreditationClassID"),
                                LinkRequestSupplierAccreditationClassID = d.Field<int>("LinkRequestSupplierAccreditationClassID"),
                                LinkRequestSupplierAccreditationGradeID = d.Field<int>("LinkRequestSupplierAccreditationGradeID")
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterSupplierAccreditationClass.GetListByGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #endregion

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified AddUpdateLinkRequestSupplierAccreditationClass
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierAccreditationClass", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkRequestSupplierAccreditationGradeID", SqlDbType.Int, LinkRequestSupplierAccreditationGradeID),
                    SQL.SQLParameter("AccreditationClassID", SqlDbType.Int, AccreditationClassID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.AddUpdateLinkRequestSupplierAccreditationClass");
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
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierAccreditationClass", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestSupplierAccreditationID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.AddUpdateLinkRequestSupplierAccreditationClass");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}