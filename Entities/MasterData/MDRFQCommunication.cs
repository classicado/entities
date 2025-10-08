using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDRFQCommunication : EntityBase
    {
        #region Properties

        public int MDRFQCommunicationId { get; set; }
        public string Name { get; set; }

        #endregion

        #region Select Methods

        /// <summary>
        /// Selects a list of all MDRFQStatus for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<MDRFQCommunication> GetList()
        {
            List<MDRFQCommunication> list = new List<MDRFQCommunication>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDRFQCommunicationList", CommandType.StoredProcedure, new List<SqlParameter>(){});

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDRFQCommunication
                            {
                                MDRFQCommunicationId = d.Field<int>("MDRFQCommunicationId"),
                                Name = d.Field<string>("Name")
                            }).ToList<MDRFQCommunication>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MDRFQCommunication.GetList");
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
