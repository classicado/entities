//using System;
//using System.Collections.Generic;
//using System.Linq;
//using System.Data;
//using System.Data.SqlClient;
//using KooBoo.Framework;
//using KooBoo.Framework.Data;

//namespace CentralSupplierDatabase.Entities.MasterData
//{
//    public class MDCellNetworkNumberPrefix : EntityBase
//    {
//        #region Properties
//        public int NumberPrefixID { get; set; }
//        public int NetworkID { get; set; }
//        public string Prefix { get; set; }
//        public string CellphoneNumber  { get; set; }
//        public bool IsLocal { get; set; }
//        #endregion

//        #region Select Methods

//        /// <summary>
//        /// Selects the details for the specifiedMDCellNetworkNumberPrefix
//        /// </summary>
//        /// <returns></returns>
//        public void GetMDCellNetworkNumberPrefixDetails()
//        {
//            try
//            {
//                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCellNetworkNumberPrefixDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
//                    SQL.SQLParameter("NumberPrefixID", SqlDbType.Int, NumberPrefixID)
//                });

//                if (dt.Rows.Count > 0)
//                {
//                    NumberPrefixID = dt.GetDataCellValue(0, "NumberPrefixID").ToInt32();
//                    NetworkID = dt.GetDataCellValue(0, "NetworkID").ToInt32();
//                    Prefix = dt.GetDataCellValue(0, "Prefix");
//                }
//            }
//            catch (Exception ex)
//            {
//                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworkNumberPrefix.SelectMDCellNetworkNumberPrefixDetails");
//            }
//            finally
//            {
//                sqlManager.CloseConnectionNoTransaction();
//            }
//        }

//        /// <summary>
//        /// Selects a list of all MDCellNetworkNumberPrefix for the search criteria
//        /// </summary>
//        /// <returns></returns>
//        public List<MDCellNetworkNumberPrefix> GetMDCellNetworkNumberPrefixListSearch(string searchValue)
//        {
//            List<MDCellNetworkNumberPrefix> list = new List<MDCellNetworkNumberPrefix>();

//            try
//            {
//                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCellNetworkNumberPrefixListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
//                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
//                });

//                if (dt.Rows.Count > 0)
//                {
//                    list = (from d in dt.AsEnumerable()
//                            select new MDCellNetworkNumberPrefix
//                            {
//                                NumberPrefixID = d.Field<int>("NumberPrefixID"),
//                                NetworkID = d.Field<int>("NetworkID"),
//                                Prefix = d.Field<string>("Prefix"),

//                            }).ToList<MDCellNetworkNumberPrefix>();
//                }
//            }
//            catch (Exception ex)
//            {
//                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworkNumberPrefix.SelectMDCellNetworkNumberPrefixListSearch");
//            }
//            finally
//            {
//                sqlManager.CloseConnectionNoTransaction();
//            }

//            return list;
//        }


//        public void GetGetMDCellNetworkLocal()
//        {
//            try
//            {
//                DataTable dt = sqlManager.ExcecuteDataTable("GetMDCellNetworkLocal", CommandType.StoredProcedure, new List<SqlParameter>() {
//                    SQL.SQLParameter("CellphoneNumber", SqlDbType.VarChar, CellphoneNumber),
//                     SQL.SQLParameter("IsLocalOut", SqlDbType.Bit, 1, ParameterDirection.Output)
//                });

//                if (sqlManager.CurrentCommand != null)
//                {
//                    if (sqlManager.CurrentCommand.Parameters["IsLocalOut"].Value != DBNull.Value)
//                    {
//                        IsLocal = (bool)sqlManager.CurrentCommand.Parameters["IsLocalOut"].Value;
//                    }
//                }
//            }
//            catch (Exception ex)
//            {
//                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworkNumberPrefix.SelectMDCellNetworkNumberPrefixDetails");
//            }
//            finally
//            {
//                sqlManager.CloseConnectionNoTransaction();
//            }
//        }
//        #endregion

//        #region Insert Update Methods

//        /// <summary>
//        /// Inserts or updates the specified MDCellNetworkNumberPrefix
//        /// </summary>
//        public void AddUpdateMDCellNetworkNumberPrefix()
//        {
//            try
//            {
//                sqlManager.ExcecuteNonQuery("AddUpdateMDCellNetworkNumberPrefix", CommandType.StoredProcedure, new List<SqlParameter>()
//                {
//                    SQL.SQLParameter("NumberPrefixID", SqlDbType.Int, NumberPrefixID),
//                    SQL.SQLParameter("NetworkID", SqlDbType.Int, NetworkID),
//                    SQL.SQLParameter("Prefix", SqlDbType.VarChar, Prefix),
//                    SQL.SQLParameter("NumberPrefixIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
//                });

//                //Set output values
//                if (sqlManager.CurrentCommand != null)
//                {
//                    if (sqlManager.CurrentCommand.Parameters["NumberPrefixIDOut"].Value != DBNull.Value)
//                    {
//                        NumberPrefixID = (int)sqlManager.CurrentCommand.Parameters["NumberPrefixIDOut"].Value;
//                    }
//                }
//            }
//            catch (Exception ex)
//            {
//                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworkNumberPrefix.InsertUpdateMDCellNetworkNumberPrefix");
//            }
//            finally
//            {
//                sqlManager.CloseConnectionNoTransaction();
//            }
//        }

//        #endregion

//        #region Delete Methods

//        /// <summary>
//        /// Deletes the specified MDCellNetworkNumberPrefix
//        /// </summary>
//        public void DeleteMDCellNetworkNumberPrefix()
//        {
//            try
//            {
//                sqlManager.ExcecuteNonQuery("DeleteMDCellNetworkNumberPrefix", CommandType.StoredProcedure, new List<SqlParameter>() {
//                    SQL.SQLParameter("NumberPrefixID", SqlDbType.Int, NumberPrefixID)
//                });
//            }
//            catch (Exception ex)
//            {
//                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.MasterData.MDCellNetworkNumberPrefix.DeleteMDCellNetworkNumberPrefix");
//            }
//            finally
//            {
//                sqlManager.CloseConnectionNoTransaction();
//            }
//        }

//        #endregion
//    }
//}
