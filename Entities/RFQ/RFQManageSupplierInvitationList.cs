using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response.RFQ;
using KooBoo.Framework;
using CentralSupplierDatabase.Models.Request;
using System.IO;
using System.Configuration;
using CentralSupplierDatabase.Models;

namespace CentralSupplierDatabase.Entities.RFQ
{
    public class RFQManageSupplierInvitationList : EntityBase
    {
        public RFQManageSupplierInvitationList()
        {
            sqlManager = new SqlDataManager("DB_CSD_RFQ", null);
            sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["RFQSqlCommandTimeout"]);
        }

        #region Select Methods
        public List<RFQAddSupplierMotivationResponseData> GetRFQAddSupplierMotivations()
        {
            List<RFQAddSupplierMotivationResponseData> list = new List<RFQAddSupplierMotivationResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQAddSupplierMotivationList", CommandType.StoredProcedure, new List<SqlParameter>(){
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQAddSupplierMotivationResponseData
                            {
                                MDRFQAddSupplierMotivationID = d.Field<int>("MDRFQAddSupplierMotivationID"),
                                Motivation = d.Field<string>("Motivation")
                            }).ToList<RFQAddSupplierMotivationResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetRFQAddSupplierMotivations");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQRemoveSupplierMotivationResponseData> GetRFQRemoveSupplierMotivations()
        {
            List<RFQRemoveSupplierMotivationResponseData> list = new List<RFQRemoveSupplierMotivationResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQRemoveSupplierMotivationList", CommandType.StoredProcedure, new List<SqlParameter>(){
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQRemoveSupplierMotivationResponseData
                            {
                                MDRFQRemoveSupplierMotivationID = d.Field<int>("MDRFQRemoveSupplierMotivationID"),
                                Motivation = d.Field<string>("Motivation")
                            }).ToList<RFQRemoveSupplierMotivationResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetRFQRemoveSupplierMotivations");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<RFQIncludeSupplierMotivationResponseData> GetRFQIncludeSupplierMotivationList()
        {
            List<RFQIncludeSupplierMotivationResponseData> list = new List<RFQIncludeSupplierMotivationResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQIncludeSupplierMotivationList", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQIncludeSupplierMotivationResponseData
                            {
                                MDRFQIncludeSupplierMotivationID = d.Field<int>("MDRFQIncludeSupplierMotivationID"),
                                Motivation = d.Field<string>("Motivation")
                            }).ToList<RFQIncludeSupplierMotivationResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.GetRFQRemoveSupplierMotivations");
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
