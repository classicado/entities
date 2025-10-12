USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierCommodityCommodityProvinceDistrictMunicipalityCount_X]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:           Jacob Teunissen
-- Create date: 2017-08-10
-- Description:      View of supplier segment and supplier count
-- =============================================

CREATE   VIEW [dbo].[vSupplierCommodityCommodityProvinceDistrictMunicipalityCount_X]
AS
select 
       count(distinct lc.MasterSupplierIdentificationID) [Supplier Count]
      -- , s.Name [Segment]
	  ,c.Name [Commodity]
       ,ADDRESS.Province
       --,ADDRESS.District
       --,ADDRESS.Municipality
       from MasterCommodityGroup mcg
inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
inner join LinkMasterSupplierCommodity lc on lc.MasterCommodityID=mc.MasterCommodityID
inner join MDCommoditySegment s on s.CommoditySegmentID=mcg.SegmentID
inner join MDCommodityFamily cf on cf.SegmentID = s.CommoditySegmentID
inner join MDCommodityClass cc on cc.FamilyID = cf.CommodityFamilyID
inner join MDCommodity c on c.ClassID = cc.CommodityClassID
inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lc.MasterSupplierIdentificationID
outer apply
       (
              select top 1 p.Name [Province], d.Name [District], m.Name [Municipality] from LinkMasterSupplierAddress la
              inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
              inner join MDProvince p on p.ProvinceID=ma.ProvinceID
              inner join MDDistrict d on d.DistrictID=ma.DistrictID
              inner join MDMunicipality m on m.MunicipalityID=ma.MunicipalityID
              where la.MasterSupplierID=msi.MasterSupplierIdentificationID
              order by ma.AddressTypeID
       )ADDRESS
where mc.IsActive=1
       and msi.IsActive=1
group by C.Name
       ,ADDRESS.Province
       --,ADDRESS.District
       --,ADDRESS.Municipality
--Order by count(distinct lc.MasterSupplierIdentificationID) desc
GO
