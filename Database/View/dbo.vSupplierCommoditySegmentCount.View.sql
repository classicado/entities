USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierCommoditySegmentCount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-08-10
-- Description:	View of supplier segment and supplier count
-- =============================================

CREATE VIEW [dbo].[vSupplierCommoditySegmentCount]
AS
select count(distinct lc.MasterSupplierIdentificationID) [Supplier Count], s.Name [Segment] from MasterCommodityGroup mcg
inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
inner join LinkMasterSupplierCommodity lc on lc.MasterCommodityID=mc.MasterCommodityID
inner join MDCommoditySegment s on s.CommoditySegmentID=mcg.SegmentID
group by mcg.SegmentID, s.Name
--Order by count(distinct lc.MasterSupplierIdentificationID) desc


GO
