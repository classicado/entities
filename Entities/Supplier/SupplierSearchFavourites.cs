using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using KooBoo.Framework;

namespace CentralSupplierDatabase.Entities.Supplier
{
    public class SupplierSearchFavourites: EntityBase
    {
        #region Properties

        public int SupplierSearchFavouriteID { get; set; }
        public int UserID { get; set; }
        public int GovernmentTypeID { get; set; }
        public string GovernmentTypeName { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string TenderRefNumber { get; set; }
        public bool IsPublishInternal { get; set; }
        public DateTime InternalStartDate { get; set; }
        public DateTime InternalEndDate { get; set; }
        public bool IsPublishExternal { get; set; }
        public DateTime ExternalStartDate { get; set; }
        public DateTime ExternalEndDate { get; set; }
        public int CreatedUserID { get; set; }
        public DateTime CreatedDate { get; set; }
        public int EditUserID { get; set; }
        public DateTime EditDate { get; set; }
        public string EditUser { get; set; }
        public string CreatedUser { get; set; }

        #endregion

        #region Select Methods

        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchFavouriteDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SupplierSearchFavouriteID", SqlDbType.Int, SupplierSearchFavouriteID)
                });

                if (dt.Rows.Count > 0)
                {
                    SupplierSearchFavouriteID = dt.GetDataCellValue(0, "SupplierSearchFavouriteID").ToInt32();
                    UserID = dt.GetDataCellValue(0, "UserID").ToInt32();
                    GovernmentTypeID = dt.GetDataCellValue(0, "GovernmentTypeID").ToInt32();
                    Name = dt.GetDataCellValue(0, "Name");
                    Description = dt.GetDataCellValue(0, "Description");
                    TenderRefNumber = dt.GetDataCellValue(0, "TenderRefNumber");
                    IsPublishInternal = dt.GetDataCellValue(0, "IsPublishInternal").ToBoolean();
                    InternalStartDate = dt.GetDataCellValue(0, "InternalStartDate").ToDateTime();
                    InternalEndDate = dt.GetDataCellValue(0, "InternalEndDate").ToDateTime();
                    IsPublishExternal = dt.GetDataCellValue(0, "IsPublishExternal").ToBoolean();
                    ExternalStartDate = dt.GetDataCellValue(0, "ExternalStartDate").ToDateTime();
                    ExternalEndDate = dt.GetDataCellValue(0, "ExternalEndDate").ToDateTime();
                    CreatedUserID = dt.GetDataCellValue(0, "CreatedUserID").ToInt32();
                    EditUserID = dt.GetDataCellValue(0, "EditUserID").ToInt32();
                    CreatedDate = dt.GetDataCellValue(0, "CreatedDate").ToDateTime();
                    EditDate = dt.GetDataCellValue(0, "EditDate").ToDateTime();
                    EditUser = dt.GetDataCellValue(0, "EditUser");
                    CreatedUser = dt.GetDataCellValue(0, "CreatedUser");
                    GovernmentTypeName = dt.GetDataCellValue(0, "GovernmentTypeName");
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavourites.GetDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        public List<SupplierSearchFavourites> GetUserFavourites(bool myFavourites, bool publishedInternal, bool publishedExternal, string searchQuery)
        {
            List<SupplierSearchFavourites> list = new List<SupplierSearchFavourites>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchFavouritesByUser", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("MyFavourites", SqlDbType.Bit, myFavourites),
                    SQL.SQLParameter("PublishedInternal", SqlDbType.Bit, publishedInternal),
                    SQL.SQLParameter("PublishedExternal", SqlDbType.Bit, publishedExternal),
                    SQL.SQLParameter("SearchQuery", SqlDbType.VarChar, searchQuery)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSearchFavourites
                            {
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                Description = d.Field<string>("Description"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                ExternalEndDate = d.Field<DateTime>("ExternalEndDate"),
                                ExternalStartDate = d.Field<DateTime>("ExternalStartDate"),
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                InternalEndDate = d.Field<DateTime>("InternalEndDate"),
                                InternalStartDate = d.Field<DateTime>("InternalStartDate"),
                                IsPublishExternal = d.Field<bool>("IsPublishExternal"),
                                IsPublishInternal = d.Field<bool>("IsPublishInternal"),
                                Name = d.Field<string>("Name"),
                                SupplierSearchFavouriteID = d.Field<int>("SupplierSearchFavouriteID"),
                                TenderRefNumber = d.Field<string>("TenderRefNumber"),
                                UserID = d.Field<int>("UserID"),
                                EditUser = d.Field<string>("EditUser"),
                                CreatedUser = d.Field<string>("CreatedUser"),
                                GovernmentTypeName = d.Field<string>("GovernmentTypeName"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavourites.GetUserFavourites");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        public List<SupplierSearchFavourites> GetSubcontractorQueries()
        {
            List<SupplierSearchFavourites> list = new List<SupplierSearchFavourites>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetSupplierSearchFavouritesSubcontractor", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("TenderRefNumber", SqlDbType.VarChar, TenderRefNumber)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new SupplierSearchFavourites
                            {
                                CreatedDate = d.Field<DateTime>("CreatedDate"),
                                CreatedUserID = d.Field<int>("CreatedUserID"),
                                Description = d.Field<string>("Description"),
                                EditDate = d.Field<DateTime>("EditDate"),
                                EditUserID = d.Field<int>("EditUserID"),
                                ExternalEndDate = d.Field<DateTime>("ExternalEndDate"),
                                ExternalStartDate = d.Field<DateTime>("ExternalStartDate"),
                                GovernmentTypeID = d.Field<int>("GovernmentTypeID"),
                                InternalEndDate = d.Field<DateTime>("InternalEndDate"),
                                InternalStartDate = d.Field<DateTime>("InternalStartDate"),
                                IsPublishExternal = d.Field<bool>("IsPublishExternal"),
                                IsPublishInternal = d.Field<bool>("IsPublishInternal"),
                                Name = d.Field<string>("Name"),
                                SupplierSearchFavouriteID = d.Field<int>("SupplierSearchFavouriteID"),
                                TenderRefNumber = d.Field<string>("TenderRefNumber"),
                                UserID = d.Field<int>("UserID"),
                                EditUser = d.Field<string>("EditUser"),
                                CreatedUser = d.Field<string>("CreatedUser"),
                                GovernmentTypeName = d.Field<string>("GovernmentTypeName"),
                            }).ToList();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavourites.GetSubcontractorQueries");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }

            return list;
        }

        #endregion

        #region Add Update Methods

        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateSupplierSearchFavourite", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSearchFavouriteID", SqlDbType.Int, SupplierSearchFavouriteID),
                    SQL.SQLParameter("UserID", SqlDbType.Int, UserID),
                    SQL.SQLParameter("GovernmentTypeID", SqlDbType.Int, GovernmentTypeID),
                    SQL.SQLParameter("Name", SqlDbType.VarChar, Name),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("TenderRefNumber", SqlDbType.VarChar, TenderRefNumber),
                    SQL.SQLParameter("IsPublishInternal", SqlDbType.Bit, IsPublishInternal),
                    SQL.SQLParameter("InternalStartDate", SqlDbType.DateTime, InternalStartDate),
                    SQL.SQLParameter("InternalEndDate", SqlDbType.DateTime, InternalEndDate),
                    SQL.SQLParameter("IsPublishExternal", SqlDbType.Bit, IsPublishExternal),
                    SQL.SQLParameter("ExternalStartDate", SqlDbType.DateTime, ExternalStartDate),
                    SQL.SQLParameter("ExternalEndDate", SqlDbType.DateTime, ExternalEndDate),
                    SQL.SQLParameter("CreatedUserID", SqlDbType.Int, CreatedUserID),
                    SQL.SQLParameter("CreatedDate", SqlDbType.DateTime, CreatedDate),
                    SQL.SQLParameter("EditUserID", SqlDbType.Int, EditUserID),
                    SQL.SQLParameter("EditDate", SqlDbType.DateTime, EditDate),
                    SQL.SQLParameter("SupplierSearchFavouriteIDOut", SqlDbType.Int, 4, ParameterDirection.Output)

                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {

                    if (sqlManager.CurrentCommand.Parameters["SupplierSearchFavouriteIDOut"].Value != DBNull.Value)
                    {
                        SupplierSearchFavouriteID = (int)sqlManager.CurrentCommand.Parameters["SupplierSearchFavouriteIDOut"].Value;
                    }

                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavourites.AddUpdate");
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
                sqlManager.ExcecuteNonQuery("DeleteSupplierSearchFavourite", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("SupplierSearchFavouriteID", SqlDbType.Int, SupplierSearchFavouriteID)
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.Supplier.SupplierSearchFavourites.Delete");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}
