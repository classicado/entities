USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDCommoditiesSearchDrill]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDCommoditiesSearchDrill]
@Commodityid INT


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

		SELECT mc.MasterCommodityID,mc.NationWide,mc.ProvinceWide,lmsc.MasterSupplierIdentificationID
		INTO #COMMODITYRequired
		FROM MasterCommodity mc WITH (NOLOCK)
		INNER JOIN LinkMasterSupplierCommodity lmsc WITH (NOLOCK)
		ON lmsc.MasterCommodityID = mc.MasterCommodityID
		INNER JOIN [dbo].[MasterCommodityGroup] mcg WITH (NOLOCK)
		ON mc.MasterCommodityID = mcg.MasterCommodityID
		and mc.IsActive = 1
		INNER JOIN [dbo].[MasterCommodityGroupItem] mcgi  WITH (NOLOCK)
		ON mcgi.MasterCommodityGroupID =mcg.MasterCommodityGroupID
		INNER JOIN MDCommodity mdc WITH (NOLOCK)
		ON mdc.CommodityID = mcgi.CommodityID
		and mcgi.CommodityID = @commodityid
		INNER JOIN MDCommodityClass mdcc WITH (NOLOCK)
		ON mdcc.CommodityClassID = mdc.ClassID
		INNER JOIN MDCommodityFamily mdcf WITH (NOLOCK)
		ON  mdcf.CommodityFamilyID = mdcc.FamilyID
		INNER JOIN [dbo].[MDCommoditySegment] mdcs WITH (NOLOCK)
		on mdcs.CommoditySegmentID= mdcf.SegmentID


		SELECT cr.MasterCommodityID,cr.NationWide,cr.ProvinceWide,cr.MasterSupplierIdentificationID,msd.LegalName,mdssc.name as SupplierSubClassification,mdct.Name as ContactType,mct.Name, mct.Surname,mct.EmailAddress,mct.TelephoneNumber,mct.CellphoneNumber
		INTO #AddContact
		FROM #COMMODITYRequired cr WITH (NOLOCK)
		INNER JOIN MasterSupplierIdentification msc WITH (NOLOCK)
		on cr.MasterSupplierIdentificationID = msc.MasterSupplierIdentificationID
		and msc.IsActive = 1
		INNER JOIN MasterSupplierDetail msd WITH (NOLOCK)
		ON msd.MasterSupplierIdentificationID = msc.MasterSupplierIdentificationID
		INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK)
		ON lmsc.MasterSupplierID = msc.MasterSupplierIdentificationID
		INNER JOIN MasterContact mct WITH (NOLOCK)
		ON mct.MasterContactID = lmsc.MasterContactID
		and mct.IsActive = 1
		INNER JOIN MDContactType mdct WITH (NOLOCK)
		ON mdct.ContactTypeID= mct.ContactTypeID
		and mct.IsPreferred = 1
		INNER JOIN MDSupplierSubClassification mdssc WITH (NOLOCK)
		ON mdssc.SupplierSubClassificationID = msd.SupplierSubClassificationID

		SELECT adc.MasterCommodityID,adc.NationWide,adc.ProvinceWide,adc.MasterSupplierIdentificationID,adc.LegalName,adc.SupplierSubClassification,
		adc.ContactType,adc.Name, adc.Surname,adc.EmailAddress,adc.TelephoneNumber,adc.CellphoneNumber,mdpro.Name as IndivProvince, null as Province
		INTO #addedProvince
		FROM  #AddContact adc WITH (NOLOCK)
		INNER JOIN [dbo].[MasterCommodityLocation] mcl
		ON mcl.MasterCommodityID = adc.MasterCommodityID
		INNER JOIN MDDistrict mdd WITH (NOLOCK)
		ON mdd.DistrictID = mcl.DistrictID
		INNER JOIN MDProvince mdpro WITH (NOLOCK)
		ON mdpro.ProvinceID =mdd.ProvinceID
		and adc.ProvinceWide = 0

		union 

		SELECT adc.MasterCommodityID,adc.NationWide,adc.ProvinceWide,adc.MasterSupplierIdentificationID,adc.LegalName,adc.SupplierSubClassification,
		adc.ContactType,adc.Name, adc.Surname,adc.EmailAddress,adc.TelephoneNumber,adc.CellphoneNumber,mdpro.Name as IndivProvince, null as Province
		FROM  #AddContact adc
		INNER JOIN  [dbo].[MasterCommodityProvince] mcpe WITH (NOLOCK)
		ON mcpe.MasterCommodityID = adc.MasterCommodityID
		INNER JOIN MDProvince mdpro WITH (NOLOCK)
		ON mdpro.ProvinceID = mcpe.ProvinceID
		and adc.ProvinceWide = 1

		union 

		SELECT MasterCommodityID,NationWide,ProvinceWide,MasterSupplierIdentificationID,LegalName,SupplierSubClassification,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber,null as IndivProvince,
		'Nationwide' as Province
		FROM  #AddContact 
		where NationWide = 1


		SELECT DISTINCT  ST2.MasterCommodityID,MasterSupplierIdentificationID,
							(
								SELECT  ST1.IndivProvince + '; ' AS [text()]
								FROM #addedProvince ST1
								Where ST1.MasterCommodityID = ST2.MasterCommodityID
								ORDER BY ST1.MasterCommodityID
								For XML PATH ('')
							) [Province]
							INTO #final
						FROM #addedProvince ST2
						WHERE ST2.[NationWide]= 0

		SELECT DISTINCT  LegalName,SupplierSubClassification as Supplier_Sub_Type,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber, fl.Province
		FROM #addedProvince adp
		INNER JOIN #final fl
		ON fl.MasterCommodityID = adp.MasterCommodityID
		and fl.MasterSupplierIdentificationID = adp.MasterSupplierIdentificationID

		union 

		SELECT DISTINCT  LegalName,SupplierSubClassification as Supplier_Sub_Type,
		ContactType,Name, Surname,EmailAddress,TelephoneNumber,CellphoneNumber, Province
		FROM #addedProvince 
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
