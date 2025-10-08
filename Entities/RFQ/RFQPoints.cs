using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using KooBoo.Framework;
using KooBoo.Framework.Data;

namespace CentralSupplierDatabase.Entities
{
    public class RFQPoints : EntityBase
    {
        #region Properties

        public int RFQPointID { get; set; }
        public int RFQID { get; set; }
        public int GoalId { get; set; }
        public string Description { get; set; }
        public int Points { get; set; }
        public int TotalPoints { get; set; }
        public int People { get; set; }
        public int BlackPeople { get; set; }
        public int Youth { get; set; }
        public int BlackYouth { get; set; }
        public int Women { get; set; }
        public int BlackWomen { get; set; }
        public int Disabled { get; set; }
        public int BlackDisabled { get; set; }
        public int MilitaryVeterans { get; set; }
        public int BlackMilitaryVeterans { get; set; }
        public int Cooperatives { get; set; }
        public int BlackCooperatives { get; set; }
        public int RuralAreasOrTownships { get; set; }
        public int BlackRuralAreasOrTownships { get; set; }
        public int Other { get; set; }
        public int BlackOther { get; set; }
        public int EME { get; set; }
        public int QSE { get; set; }
        public bool Deleted { get; set; }
        public string ProcurementGoal { get; set; }
        public int GE { get; set; }
        
        #endregion

        #region Select Methods

        /// <summary>
        /// Selects the details for the specifiedRFQPoints
        /// </summary>
        /// <returns></returns>
        public void GetDetails()
        {
            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQPointsDetails", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQPointID", SqlDbType.Int, RFQPointID)
                    
                });

                if (dt.Rows.Count > 0)
                {
                    RFQPointID = dt.GetDataCellValue(0, "RFQPointID").ToInt32();
                    RFQID = dt.GetDataCellValue(0, "RFQID").ToInt32();
                    GoalId = dt.GetDataCellValue(0, "GoalId").ToInt32();
                    Description = dt.GetDataCellValue(0, "Description");
                    Points = dt.GetDataCellValue(0, "Points").ToInt32();
                    TotalPoints = dt.GetDataCellValue(0, "TotalPoints").ToInt32();
                    People = dt.GetDataCellValue(0, "People").ToInt32();
                    BlackPeople = dt.GetDataCellValue(0, "BlackPeople").ToInt32();
                    Youth = dt.GetDataCellValue(0, "Youth").ToInt32();
                    BlackYouth = dt.GetDataCellValue(0, "BlackYouth").ToInt32();
                    Women = dt.GetDataCellValue(0, "Women").ToInt32();
                    BlackWomen = dt.GetDataCellValue(0, "BlackWomen").ToInt32();
                    Disabled = dt.GetDataCellValue(0, "Disabled").ToInt32();
                    BlackDisabled = dt.GetDataCellValue(0, "BlackDisabled").ToInt32();
                    MilitaryVeterans = dt.GetDataCellValue(0, "MilitaryVeterans").ToInt32();
                    BlackMilitaryVeterans = dt.GetDataCellValue(0, "BlackMilitaryVeterans").ToInt32();
                    Cooperatives = dt.GetDataCellValue(0, "Cooperatives").ToInt32();
                    BlackCooperatives = dt.GetDataCellValue(0, "BlackCooperatives").ToInt32();
                    RuralAreasOrTownships = dt.GetDataCellValue(0, "RuralAreasOrTownships").ToInt32();
                    BlackRuralAreasOrTownships = dt.GetDataCellValue(0, "BlackRuralAreasOrTownships").ToInt32();
                    Other = dt.GetDataCellValue(0, "Other").ToInt32();
                    BlackOther = dt.GetDataCellValue(0, "BlackOther").ToInt32();
                    EME = dt.GetDataCellValue(0, "EME").ToInt32();
                    QSE = dt.GetDataCellValue(0, "QSE").ToInt32();
                    Deleted = dt.GetDataCellValue(0, "Deleted").ToBoolean();
                    ProcurementGoal = dt.GetDataCellValue(0, "ProcurementGoal");
                    GE = dt.GetDataCellValue(0, "GE").ToInt32();
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQPoints.SelectRFQPointsDetails");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        /// <summary>
        /// Selects a list of all RFQPoints for the search criteria
        /// </summary>
        /// <returns></returns>
        public List<RFQPoints> GetListSearch(string searchValue)
        {
            List<RFQPoints> list = new List<RFQPoints>();

            try
            {
                DataTable dt = sqlManager.ExcecuteDataTable("GetRFQPointsListSearch", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("SearchValue", SqlDbType.VarChar, searchValue)
                });

                if (dt.Rows.Count > 0)
                {
                    list = (from d in dt.AsEnumerable()
                            select new RFQPoints
                            {
                                RFQPointID = d.Field<int>("RFQPointID"),
                                RFQID = d.Field<int>("RFQID"),
                                GoalId = d.Field<int>("GoalId"),
                                Description = d.Field<string>("Description"),
                                Points = d.Field<int>("Points"),
                                TotalPoints = d.Field<int>("TotalPoints"),
                                People = d.Field<int>("People"),
                                BlackPeople = d.Field<int>("BlackPeople"),
                                Youth = d.Field<int>("Youth"),
                                BlackYouth = d.Field<int>("BlackYouth"),
                                Women = d.Field<int>("Women"),
                                BlackWomen = d.Field<int>("BlackWomen"),
                                Disabled = d.Field<int>("Disabled"),
                                BlackDisabled = d.Field<int>("BlackDisabled"),
                                MilitaryVeterans = d.Field<int>("MilitaryVeterans"),
                                BlackMilitaryVeterans = d.Field<int>("BlackMilitaryVeterans"),
                                Cooperatives = d.Field<int>("Cooperatives"),
                                BlackCooperatives = d.Field<int>("BlackCooperatives"),
                                RuralAreasOrTownships = d.Field<int>("RuralAreasOrTownships"),
                                BlackRuralAreasOrTownships = d.Field<int>("BlackRuralAreasOrTownships"),
                                Other = d.Field<int>("Other"),
                                BlackOther = d.Field<int>("BlackOther"),
                                EME = d.Field<int>("EME"),
                                QSE = d.Field<int>("QSE"),
                                Deleted = d.Field<bool>("Deleted"),
                                ProcurementGoal = d.Field<string>("ProcurementGoal"),
                                GE = d.Field<int>("GE"),
                                
                            }).ToList<RFQPoints>();
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQPoints.SelectRFQPointsListSearch");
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
        /// Inserts or updates the specified RFQPoints
        /// </summary>
        public void AddUpdate()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("AddUpdateRFQPoints", CommandType.StoredProcedure, new List<SqlParameter>()
                {
                    SQL.SQLParameter("RFQPointID", SqlDbType.Int, RFQPointID),
                    SQL.SQLParameter("RFQID", SqlDbType.Int, RFQID),
                    SQL.SQLParameter("GoalId", SqlDbType.Int, GoalId),
                    SQL.SQLParameter("Description", SqlDbType.VarChar, Description),
                    SQL.SQLParameter("Points", SqlDbType.Int, Points),
                    SQL.SQLParameter("TotalPoints", SqlDbType.Int, TotalPoints),
                    SQL.SQLParameter("People", SqlDbType.Int, People),
                    SQL.SQLParameter("BlackPeople", SqlDbType.Int, BlackPeople),
                    SQL.SQLParameter("Youth", SqlDbType.Int, Youth),
                    SQL.SQLParameter("BlackYouth", SqlDbType.Int, BlackYouth),
                    SQL.SQLParameter("Women", SqlDbType.Int, Women),
                    SQL.SQLParameter("BlackWomen", SqlDbType.Int, BlackWomen),
                    SQL.SQLParameter("Disabled", SqlDbType.Int, Disabled),
                    SQL.SQLParameter("BlackDisabled", SqlDbType.Int, BlackDisabled),
                    SQL.SQLParameter("MilitaryVeterans", SqlDbType.Int, MilitaryVeterans),
                    SQL.SQLParameter("BlackMilitaryVeterans", SqlDbType.Int, BlackMilitaryVeterans),
                    SQL.SQLParameter("Cooperatives", SqlDbType.Int, Cooperatives),
                    SQL.SQLParameter("BlackCooperatives", SqlDbType.Int, BlackCooperatives),
                    SQL.SQLParameter("RuralAreasOrTownships", SqlDbType.Int, RuralAreasOrTownships),
                    SQL.SQLParameter("BlackRuralAreasOrTownships", SqlDbType.Int, BlackRuralAreasOrTownships),
                    SQL.SQLParameter("Other", SqlDbType.Int, Other),
                    SQL.SQLParameter("BlackOther", SqlDbType.Int, BlackOther),
                    SQL.SQLParameter("EME", SqlDbType.Int, EME),
                    SQL.SQLParameter("QSE", SqlDbType.Int, QSE),
                    SQL.SQLParameter("Deleted", SqlDbType.Bit, Deleted),
                    SQL.SQLParameter("ProcurementGoal", SqlDbType.VarChar, ProcurementGoal),
                    SQL.SQLParameter("GE", SqlDbType.Int, GE),
                    SQL.SQLParameter("RFQPointIDOut", SqlDbType.Int, 4, ParameterDirection.Output)
                    
                });

                //Set output values
                if (sqlManager.CurrentCommand != null)
                {
                    
                        if (sqlManager.CurrentCommand.Parameters["RFQPointIDOut"].Value != DBNull.Value)
                        {
                            RFQPointID = (int)sqlManager.CurrentCommand.Parameters["RFQPointIDOut"].Value;
                        }
                    
                }
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQPoints.InsertUpdateRFQPoints");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion

        #region Delete Methods

        /// <summary>
        /// Deletes the specified RFQPoints
        /// </summary>
        public void Delete()
        {
            try
            {
                sqlManager.ExcecuteNonQuery("DeleteRFQPoints", CommandType.StoredProcedure, new List<SqlParameter>() {
                    SQL.SQLParameter("RFQPointID", SqlDbType.Int, RFQPointID)
                    
                });
            }
            catch (Exception ex)
            {
                LogError(ex.Message, ex, "CentralSupplierDatabase.Entities.RFQPoints.DeleteRFQPoints");
            }
            finally
            {
                sqlManager.CloseConnectionNoTransaction();
            }
        }

        #endregion
    }
}