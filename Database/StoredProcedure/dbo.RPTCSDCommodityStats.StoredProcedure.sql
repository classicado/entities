USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDCommodityStats]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDCommodityStats]
	
AS
	BEGIN

									SET transaction isolation level read uncommitted;

			--===Top 10 Commodities Regidtered

select distinct top 10 b.FamilyName as Commodities , sum(b.c) as NumberOfCommodities from
		(
			   select TOP 99.99999 PERCENT v.CommodityName, v.FamilyName, a.c from 
			   (
					  select top 99.99999 percent i.CommodityID, count(i.CommodityID) c from MasterCommodityGroupItem i
					  where i.MasterCommodityGroupID in
					  (
							 select mcg.MasterCommodityGroupID from 
							 (
								   select msi.mastersupplieridentificationid 
								   from mastersupplieridentification msi
								   where msi.IsActive=1
								   group by  msi.mastersupplieridentificationid
							 ) a
							 inner join LinkMasterSupplierCommodity lc on lc.MasterSupplierIdentificationID=a.mastersupplieridentificationid
							 inner join MasterCommodity mc on mc.MasterCommodityID=lc.MasterCommodityID
							 inner join MasterCommodityGroup mcg on mcg.MasterCommodityID=mc.MasterCommodityID
					  )
					  group by i.CommodityID
					  order by count(i.CommodityID) desc
			   ) a
			   inner join vFTSMDCommodityXML v on v.CommodityID=a.CommodityID
			   order by a.c desc
			   -- 0:20, 0:04 76452 r
		) b
		group by b.FamilyName
		order by sum(b.c) desc



    END
GO
