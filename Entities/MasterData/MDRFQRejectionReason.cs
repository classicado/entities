using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;
using CentralSupplierDatabase.Models.Response;

namespace CentralSupplierDatabase.Entities
{
    public class MDRFQRejectionReason : EntityBase
    {
        #region Properties

        #endregion

        #region Select Methods


        public List<RFQRejectionReasonsResponseData> GetRFQRejectionReasonList()
        {
            List<RFQRejectionReasonsResponseData> list = new List<RFQRejectionReasonsResponseData>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQRejectionReasonList", CommandType.StoredProcedure, new List<SqlParameter>()
                {

                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQRejectionReasonsResponseData
                            {
                                RFQRejectionReasonID = d.Field<int>("MDRFQRejectionReasonID"),
                                Reason = d.Field<string>("Reason")
                            }).ToList<RFQRejectionReasonsResponseData>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.RFQRejectionReason.GetRFQRejectionReasonList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }
        #endregion

        #region Insert Update Methods

        #endregion

        #region Delete Methods

        #endregion
    }
}