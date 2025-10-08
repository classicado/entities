using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.MasterData
{
    public class MDAssociationType : EntityBase
    {
        public int AssociationTypeID { get; set; }
        public string AssociationName { get; set; }
        public string Code { get; set; }

        public List<MDAssociationType> GetAssociationTypeList()
        {
            List<MDAssociationType> list = new List<MDAssociationType>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMDAssociationType", CommandType.StoredProcedure, new List<SqlParameter>());

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new MDAssociationType
                            {
                                AssociationTypeID = d.Field<int>("AssociationID"),
                                AssociationName = d.Field<string>("Name"),
                                Code = d.Field<string>("Code")
                            }).ToList<MDAssociationType>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, " CentralSupplierDatabase.Entities.MDAssociationType.MDAssociationTypeList");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        } 
    }
}
