using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Ownership
{
    public class OwnershipDemographics : EntityBase
    {
        #region Properties
        public int MasterDirectorID { get; set; }
        public string OwnershipDemographicCode { get; set; }

        #endregion

        #region Select Methods
    
        public List<OwnershipDemographics> GetMasterOwnershipDemographic()
        {
            List<OwnershipDemographics> list = new List<OwnershipDemographics>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetMasterOwnershipDemographicV2", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("OwnershipID", SqlDbType.Int, MasterDirectorID)
                    });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new OwnershipDemographics
                            {
                                OwnershipDemographicCode = d.Field<string>("Code")
                               
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.Ownership.OwnershipDemographics.GetMasterOwnershipDemographic");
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
