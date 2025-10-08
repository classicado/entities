using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkRequestSupplierAccreditationGrade : EntityBase
    {
        #region Properties

        public int LinkRequestSupplierAccreditationGradeID { get; set; }
        public int RequestSupplierAccreditationID { get; set; }
        public int AccreditationGradeID { get; set; }
        public int AccreditationClassID { get; set; }

        public List<LinkRequestSupplierAccreditationClass> Classes { get; set; }

        #endregion


        #region Select Methods

        /// <summary>
        /// Gets LinkRequestSupplierAccreditationGrade details.
        /// </summary>
        public List<LinkRequestSupplierAccreditationGrade> GetDetails()
        {
            List<LinkRequestSupplierAccreditationGrade> accreditationGradeList = new List<LinkRequestSupplierAccreditationGrade>();

            try
            {
                var dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAccreditationGrade", CommandType.StoredProcedure, new List<SqlParameter> {
                    SQL.SQLParameter("@RequestAccreditationID", SqlDbType.Int, RequestSupplierAccreditationID),
                });

                if (dt.Rows.Count > 0)
                {
                    accreditationGradeList = (from d in dt.AsEnumerable()
                                              select new LinkRequestSupplierAccreditationGrade
                                              {
                                                  LinkRequestSupplierAccreditationGradeID = d.Field<int>("LinkRequestSupplierAccreditationGradeID"),
                                                  RequestSupplierAccreditationID = d.Field<int>("RequestSupplierAccreditationID"),
                                                  AccreditationGradeID = d.Field<int>("AccreditationGradeID"),
                                              }).ToList<LinkRequestSupplierAccreditationGrade>();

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

        public List<LinkRequestSupplierAccreditationGrade> GetListByAccreditation()
        {
            List<LinkRequestSupplierAccreditationGrade> list = new List<LinkRequestSupplierAccreditationGrade>();
            LinkRequestSupplierAccreditationClass classObj = new LinkRequestSupplierAccreditationClass();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkRequestSupplierAccreditationGradeByAccreditation", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RequestSupplierAccreditationID", SqlDbType.Int,  RequestSupplierAccreditationID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkRequestSupplierAccreditationGrade
                            {
                                AccreditationGradeID = d.Field<int>("AccreditationGradeID"),
                                RequestSupplierAccreditationID = d.Field<int>("RequestSupplierAccreditationID"),
                                LinkRequestSupplierAccreditationGradeID = d.Field<int>("LinkRequestSupplierAccreditationGradeID"),
                                Classes = classObj.GetListByGrade(d.Field<int>("LinkRequestSupplierAccreditationGradeID"))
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
        /// Inserts or updates the specified LinkRequestSupplierAccreditationGrade
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkRequestSupplierAccreditationGrade", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestSupplierAccreditationID),
                    SQL.SQLParameter("AccreditationGradeID", SqlDbType.Int, AccreditationGradeID),
                    SQL.SQLParameter("LinkRequestSupplierAccreditationGradeIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });


            //Set output values
            if (sqlManager.CurrentCommand != null)
            {
                if (sqlManager.CurrentCommand.Parameters["LinkRequestSupplierAccreditationGradeIDOut"].Value != DBNull.Value)
                {
                        LinkRequestSupplierAccreditationGradeID = (int)sqlManager.CurrentCommand.Parameters["LinkRequestSupplierAccreditationGradeIDOut"].Value;
                }
            }
        }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.AddUpdateLinkRequestSupplierAccreditationGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion

        #region Delete Methods
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteLinkRequestSupplierAccreditationGrade", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RequestAccreditationID", SqlDbType.Int, RequestSupplierAccreditationID),

                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkRequestAccreditation.DeleteLinkRequestSupplierAccreditationGrade");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
        #endregion
    }
}