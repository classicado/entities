USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vCSDSupplierCommodity]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vCSDSupplierCommodity]
AS
	
	 SELECT --top 10
						msi.MasterSupplierIdentificationID
						,msi.SupplierNumber
                        ,mc.MasterCommodityID [CommodityID]
                        ,mc.[Name]
                        ,mc.Description
                        ,mc.IsActive
						,mc.NationWide
						,mc.ProvinceWide
						,g.MasterCommodityGroupID
						,S.Name SegmentName
						--,Comm.NumberOfCommodities
						--,Loc.NumberOfLocations
                        ,mc.CreatedDate
                        ,mc.[EditDate]

                     FROM	MasterSupplierIdentification MSI
					 INNER JOIN MasterSupplierDetail MSD ON MSI.MasterSupplierIdentificationID=MSD.MasterSupplierIdentificationID
					 INNER JOIN LinkMasterSupplierCommodity LC ON LC.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
					 INNER JOIN MasterCommodity MC ON MC.MasterCommodityID=LC.MasterCommodityID
					 INNER JOIN MasterCommodityGroup G ON G.MasterCommodityID=MC.MasterCommodityID
					 INNER JOIN MDCommoditySegment S ON S.CommoditySegmentID=G.SegmentID
					 --outer apply
					 --(
						--select count(i1.CommodityID) NumberOfCommodities From MasterCommodityGroupItem i1 
						--where i1.MasterCommodityGroupID=g.MasterCommodityGroupID
					 --)Comm
					 --outer apply
					 --(
						--select count(l1.WardID) NumberOfLocations From MasterCommodityLocation l1 
						--where l1.MasterCommodityID=mc.MasterCommodityID
					 --)Loc


GO
