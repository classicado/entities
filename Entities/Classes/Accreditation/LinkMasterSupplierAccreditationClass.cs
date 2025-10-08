using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Classes.Accreditation
{
    public class LinkMasterSupplierAccreditationClass : EntityBase
    {
        #region Properties

        public int MasterSupplierAccreditationID { get; set; }
        public int LinkMasterSupplierAccreditationClassID { get; set; }

        public int LinkMasterSupplierAccreditationGradeID { get; set; }
        public int AccreditationClassID { get; set; }

        #endregion

        #region Select Methods
        
        public List<LinkMasterSupplierAccreditationClass> GetListByGrade(int linkMasterSupplierAccreditationGradeID)
        {
            List<LinkMasterSupplierAccreditationClass> list = new List<LinkMasterSupplierAccreditationClass>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetLinkMasterSupplierAccreditationClassByGrade", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("LinkMasterSupplierAccreditationGradeID", SqlDbType.Int,  linkMasterSupplierAccreditationGradeID)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new LinkMasterSupplierAccreditationClass
                            {
                                AccreditationClassID = d.Field<int>("AccreditationClassID"),
                                LinkMasterSupplierAccreditationClassID = d.Field<int>("LinkMasterSupplierAccreditationClassID"),
                                LinkMasterSupplierAccreditationGradeID = d.Field<int>("LinkMasterSupplierAccreditationGradeID")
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

        #region Insert Update Methods

        /// <summary>
        /// Inserts or updates the specified AddUpdateLinkMasterSupplierAccreditationClass
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateLinkMasterSupplierAccreditationClass", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("LinkMasterSupplierAccreditationGradeID", SqlDbType.Int, LinkMasterSupplierAccreditationGradeID),
                    SQL.SQLParameter("AccreditationClassID", SqlDbType.Int, AccreditationClassID),
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterAccreditation.AddUpdateLinkMasterSupplierAccreditationClass");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete
            public void Delete()
            {
                try
                {
                    sqlManager.ExcecuteNonQuery("DeleteLinkMasterSupplierAccreditationClass", CommandType.StoredProcedure, new List<SqlParameter>()
                    {
                        SQL.SQLParameter("MasterAccreditationID", SqlDbType.Int, MasterSupplierAccreditationID),
                    });
                }
                catch (Exception ex)
                {
                    LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.LinkMasterAccreditation.AddUpdateLinkMasterSupplierAccreditationClass");
                }
                finally
                {
                    sqlManager.CloseConnectionNoTransaction();
                }
            }
        #endregion
    }
}