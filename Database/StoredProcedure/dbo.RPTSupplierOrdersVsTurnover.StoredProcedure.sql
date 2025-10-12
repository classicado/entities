USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOrdersVsTurnover]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ===================================================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	list of Suppliers displaying their OrdersVsTurnover
-- ===================================================================
CREATE PROCEDURE [dbo].[RPTSupplierOrdersVsTurnover] 

AS
BEGIN


	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

						IF OBJECT_ID('tempdb..#SumUp') IS NOT NULL
						DROP TABLE #SumUp;

				SELECT  mo.[MasterSupplierIdentificationID]
						,sum(mo.[TotalOrderAmount]) [TotalOrderAmount]
						,( 
								Select  A.Name + '; ' AS [text()]
								From (SELECT DISTINCT ST1.MasterSupplierIdentificationID,ST2.Name
									FROM MasterSupplierOrders ST1
									inner join MDGovernmentType ST2 ON ST2.GovernmentTypeID = ST1.GovernmentTypeID
									AND ST1.MasterSupplierIdentificationID = mo.MasterSupplierIdentificationID
									GROUP BY  ST2.Name,ST1.MasterSupplierIdentificationID)A
							For XML PATH ('')
							) [OrderFromOrganOfState]
				INTO #SumUp
				FROM [dbo].[MasterSupplierOrders] mo
				group by mo.[MasterSupplierIdentificationID]

SELECT  Distinct 
       mo.[MasterSupplierIdentificationID]
      ,mo.[SupplierNumber]
      ,msd.LegalName [Supplier Legal Name]
	  ,msd.TradingName [Trading Name]
	  ,CASE WHEN MSD.IDTYPEID = 1 THEN msd.SAIDNumber
			WHEN MSD.IDTYPEID = 2 THEN msd.ForeignIDNumber
			WHEN MSD.IDTYPEID = 3 THEN msd.ForeignPassportNumber
			WHEN MSD.IDTYPEID = 4 THEN msd.SACompanyNumber
			WHEN MSD.IDTYPEID = 5 THEN msd.ForeignCompanyRegistrationNumber
			WHEN MSD.IDTYPEID = 6 THEN msd.InternationalSecuritiesIdentificationNumber	
			WHEN MSD.IDTYPEID = 7 THEN msd.SATrustRegistrationNumber
			WHEN MSD.IDTYPEID = 8 THEN msd.ForeignTrustRegistrationNumber
			WHEN MSD.IDTYPEID = 9 THEN msd.WorkPermitNumber
			WHEN MSD.IDTYPEID = 10 THEN mdsc.Name
			WHEN MSD.IDTYPEID = 11 THEN msd.NonProfitOrganisationNumber END SupplierIdentification	
      ,su.[TotalOrderAmount]
	  ,mtat.Name TotalAnnualTurnover
	  ,mc.Name+' '+mc.Surname as [Supplier_Contact_Person]
	  ,mc.CellphoneNumber as [Supplier_Contact_Number]
	  ,mc.EmailAddress as [Supplier_Contact_Email]
	  ,su.[OrderFromOrganOfState]
FROM [dbo].[MasterSupplierOrders] mo
	INNER join #SumUp su on su.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID 
	INNER join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID
	INNER JOIN MDSupplierClassification MDSC ON mdsc.SupplierClassificationID = msd.SupplierClassificationID
	INNER JOIN LinkMasterSupplierContact lmsc on lmsc.MasterSupplierID = mo.MasterSupplierIdentificationID
	INNER JOIN MasterContact mc on mc.MasterContactID=lmsc.MasterContactID AND  mc.IsPreferred = 1
	inner join MDBBBEETotalAnnualTurnover  mtat ON mtat.TotalAnnualTurnoverID =msd.TotalAnnualTurnoverID

	group by mo.[MasterSupplierIdentificationID],mo.[SupplierNumber]
      ,msd.LegalName,MSD.IDTYPEID,msd.SAIDNumber,msd.ForeignIDNumber,msd.ForeignPassportNumber
	 ,msd.SACompanyNumber,msd.ForeignCompanyRegistrationNumber,msd.InternationalSecuritiesIdentificationNumber	
	,msd.SATrustRegistrationNumber,msd.ForeignTrustRegistrationNumber, msd.WorkPermitNumber,mdsc.Name
	, msd.NonProfitOrganisationNumber,mtat.Name,mtat.Name ,mc.Name, mc.Surname
	  ,mc.CellphoneNumber,mc.EmailAddress,msd.TradingName ,MO.GovernmentTypeID,su.[TotalOrderAmount],su.[OrderFromOrganOfState]
	  order by [TotalOrderAmount] desc

		IF OBJECT_ID('tempdb..#SumUp') IS NOT NULL
		DROP TABLE #SumUp;

END 
GO
