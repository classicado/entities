using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RequestActionWorkflowValidation : EntityBase
    {
        #region Properties

        public int RequestActionID { get; set; }
        public bool IsRequired { get; set; }
        public bool OnFailContinue { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        public List<RequestActionWorkflowValidation> GetDetails(RequestActionWorkflowValidation requestActionWorkflowValidation)
        {
            List<RequestActionWorkflowValidation> list = new List<RequestActionWorkflowValidation>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRequestActionWorkflowValidation", CommandType.StoredProcedure, new List<SqlParameter>() {
					SQL.SQLParameter("RequestActionID", SqlDbType.Int, requestActionWorkflowValidation.RequestActionID)
				});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RequestActionWorkflowValidation
                            {
                                RequestActionID = d.Field<int>("RequestActionID"),
                                IsRequired = d.Field<bool>("IsRequired"),
                                OnFailContinue = d.Field<bool>("OnFailContinue"),
                                Name = d.Field<string>("Name"),
                            }).ToList<RequestActionWorkflowValidation>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RequestActionWorkflowValidation.GetDetails");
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
