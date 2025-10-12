USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDCommodities]
@Segment varchar(8000),
@Family varchar(8000),
@Class varchar(8000),
@Commodity varchar(8000)


AS
	BEGIN
		IF OBJECT_ID('tempdb..#COMMODITYRequired') IS NOT NULL
			DROP TABLE #COMMODITYRequired    
		IF OBJECT_ID('tempdb..#AddContact') IS NOT NULL
			DROP TABLE #AddContact
		IF OBJECT_ID('tempdb..#addedProvince') IS NOT NULL
			DROP TABLE #addedProvince
		IF OBJECT_ID('tempdb..#final') IS NOT NULL
			DROP TABLE #final
PRINT 'IN HERE'
PRINT @Segment
PRINT @Family
PRINT @Class
PRINT @Commodity

				SET transaction isolation level read uncommitted;

		select mc.MasterCommodityID,mc.NationWide,mc.ProvinceWide,lmsc.MasterSupplierIdentificationID
		into #COMMODITYRequired
		from MasterCommodity mc  WITH (NOLOCK)
		inner join LinkMasterSupplierCommodity lmsc WITH (NOLOCK)
		on lmsc.MasterCommodityID = mc.MasterCommodityID
		inner join [dbo].[MasterCommodityGroup] mcg WITH (NOLOCK)
		on mc.MasterCommodityID = mcg.MasterCommodityID
		and mc.IsActive = 1
		inner join [dbo].[MasterCommodityGroupItem] mcgi WITH (NOLOCK)
		on mcg.MasterCommodityGroupID = mcgi.MasterCommodityGroupID and mcg.SegmentID in (SELECT Value FROM dbo.FnSplit(@Segment,','))
		inner join MDCommodityFamily mdcf WITH (NOLOCK)
		on  mdcf.SegmentID = mcg.SegmentID and mdcf.CommodityFamilyID in (SELECT Value FROM dbo.FnSplit(@Family,','))
		inner join MDCommodityClass mdcc WITH (NOLOCK)
		on mdcc.FamilyID = mdcf.CommodityFamilyID  AND mdcc.CommodityClassID in (SELECT Value FROM dbo.FnSplit(@Class,','))
		inner join MDCommodity mdc WITH (NOLOCK)
		on mdc.ClassID = mdcc.CommodityClassID and mdc.CommodityID = mcgi.CommodityID and  mdc.CommodityID  in (SELECT Value FROM dbo.FnSplit(@Commodity,','))


		select cr.MasterCommodityID,cr.NationWide,cr.ProvinceWide,cr.MasterSupplierIdentificationID,msd.LegalName,mdssc.name as SupplierSubClassification,mdct.Name as ContactType,mct.Name, mct.Surname,mct.EmailAddress,mct.TelephoneNumber,mct.CellphoneNumber
		into #AddContact
		from #COMMODITYRequired cr
		inner join MasterSupplierIdentification msc
		on cr.MasterSupplierIdentificationID = msc.MasterSupplierIdentificationID
		and msc.IsActive = 1
		inner join MasterSupplierDetail msd WITH (NOLOCK)
		on msd.MasterSupplierIdentificationID = msc.MasterSupplierIdentificationID
		inner join LinkMasterSupplierContact lmsc WITH (NOLOCK)
		on lmsc.MasterSupplierID = msc.MasterSupplierIdentificationID
		inner join MasterContact mct WITH (NOLOCK)
		on mct.MasterContactID = lmsc.MasterContactID
		and mct.IsActive = 1
		inner join MDContactType mdct WITH (NOLOCK)
		on mdct.ContactTypeID= mct.ContactTypeID
		and mct.IsPreferred = 1
		inner join MDSupplierSubClassification mdssc WITH (NOLOCK)
		on mdssc.SupplierSubClassificationID = msd.SupplierSubClassificationID

		select adc.MasterCommodityID,adc.NationWide,adc.ProvinceWide,adc.MasterSupplierIdentificationID,adc.LegalName,adc.SupplierSubClassification,
		adc.ContactType,adc.Name, adc.Surname,adc.EmailAddress,adc.TelephoneNumber,adc.CellphoneNumber,mdpro.Name as IndivProvince, null as Province
		into #addedProvince
		from  #AddContact adc
		inner join [dbo].[MasterCommodityLocation] mcl WITH (NOLOCK)
		on mcl.MasterCommodityID = adc.MasterCommodityID
		inner join MDDistrict mdd WITH (NOLOCK)
		on mdd.DistrictID = mcl.DistrictID
		inner join MDProvince mdpro WITH (NOLOCK)
		on mdpro.ProvinceID =mdd.ProvinceID
		and adc.ProvinceWide = 0

		union 

		select adc.MasterCommodityID,adc.NationWide,adc.ProvinceWide,adc.MasterSupplierIdentificationID,adc.LegalName,adc.SupplierSubClassification,
		adc.ContactType,adc.Name, adc.Surname,adc.EmailAddress,adc.TelephoneNumber,adc.CellphoneNumber,mdpro.Name as IndivProvince, null as Province
		from  #AddContact adc
		inner join  [dbo].[MasterCommodityProvince] mcpe WITH (NOLOCK)
		on mcpe.MasterCommodityID = adc.MasterCommodityID
		inner join MDProvince mdpro WITH (NOLOCK)
		on mdpro.ProvinceID = mcpe.ProvinceID
		and adc.ProvinceWide = 1

		union 

		select MasterCommodityID,NationWide,ProvinceWide,MasterSupplierIdentificationID,LegalName,SupplierSubClassification,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber,null as IndivProvince,
		'Nationwide' as Province
		from  #AddContact 
		where NationWide = 1


		Select distinct ST2.MasterCommodityID,MasterSupplierIdentificationID,
							(
								Select  ST1.IndivProvince + '; ' AS [text()]
								From #addedProvince ST1
								Where ST1.MasterCommodityID = ST2.MasterCommodityID
								ORDER BY ST1.MasterCommodityID
								For XML PATH ('')
							) [Province]
							into #final
						From #addedProvince ST2
						WHERE ST2.[NationWide]= 0

		select distinct LegalName,SupplierSubClassification as Supplier_Sub_Type,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber, fl.Province
		from #addedProvince adp
		inner join #final fl
		on fl.MasterCommodityID = adp.MasterCommodityID
		and fl.MasterSupplierIdentificationID = adp.MasterSupplierIdentificationID

		union 

		select distinct LegalName,SupplierSubClassification as Supplier_Sub_Type,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber, Province
		from #addedProvince 
		where NationWide = 1


		IF OBJECT_ID('tempdb..#COMMODITYRequired') IS NOT NULL
			DROP TABLE #COMMODITYRequired    
		IF OBJECT_ID('tempdb..#AddContact') IS NOT NULL
			DROP TABLE #AddContact
		IF OBJECT_ID('tempdb..#addedProvince') IS NOT NULL
			DROP TABLE #addedProvince
		IF OBJECT_ID('tempdb..#final') IS NOT NULL
			DROP TABLE #final



	END
GO
