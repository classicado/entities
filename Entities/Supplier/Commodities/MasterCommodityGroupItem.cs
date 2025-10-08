using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.AccessControl;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities.Supplier.Commodities
{
    public class MasterCommodityGroupItem : EntityBase
    {
        public Int64 MasterCommodityGroupItemID { get; set; }
        public int MasterCommodityGroupID { get; set; }
        public int CommodityID { get; set; }

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateMasterCommodityGroupItem", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("MasterCommodityGroupItemID", SqlDbType.BigInt, MasterCommodityGroupItemID),
                    SQL.SQLParameter("MasterCommodityGroupID", SqlDbType.Int, MasterCommodityGroupID),
                    SQL.SQLParameter("CommodityID", SqlDbType.Int, CommodityID),
                    SQL.SQLParameter("MasterCommodityGroupItemIDOUT", SqlDbType.BigInt, 8, ParameterDirection.Output),

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    if (sqlManager.CurrentCommand.Parameters["MasterCommodityGroupItemIDOUT"].Value != DBNull.Value)
                    {
                        MasterCommodityGroupItemID = (Int64)sqlManager.CurrentCommand.Parameters["MasterCommodityGroupItemIDOUT"].Value;
                    }
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterCommodityGroup.InsertUpdateMasterCommodityGroup");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }
    }
}
