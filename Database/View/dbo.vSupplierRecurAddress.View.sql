USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierRecurAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vSupplierRecurAddress]
AS


select distinct
	msi.SupplierNumber
	,msd.LegalName
	,msd.TradingName
	,msd.SACompanyNumber
	,DuplicateSupplierAddress.AddressLine1
	,DuplicateSupplierAddress.AddressLine2
	,mdc.Name [Country]
	,mdp.Name [Province]
	,mdd.Name [District]
	,mdm.Name [Municipality]
	,mdci.Name [City]
	,mds.Name [Suburb]
	--,mda.Name [AddressType]
	,DuplicateSupplierAddress.Type
	,DuplicateSupplierAddress.AddressCount
	,DuplicateSupplierAddress.SupplierAddressCount
	,BINARY_CHECKSUM(DuplicateSupplierAddress.AddressCount,DuplicateSupplierAddress.SupplierAddressCount) [Sort1]
	,REPLACE(STR(DuplicateSupplierAddress.AddressCount, 3), SPACE(1), '0') + REPLACE(STR(DENSE_RANK() OVER(partition by DuplicateSupplierAddress.AddressCount order by DuplicateSupplierAddress.AddressCount desc,ma.AddressLine1 desc, msd.LegalName desc,msd.TradingName desc,msi.suppliernumber desc), 6), SPACE(1), '0') Sort2
from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierAddress la on la.MasterSupplierID=msi.MasterSupplierIdentificationID
inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
inner join 
(
	select --top 10 
		--msi.MasterSupplierIdentificationID
		--,msi.SupplierNumber
		msd1.SACompanyNumber
		--,msd1.SAIDNumber
		--,msd1.SATrustRegistrationNumber
		--,msd1.NonProfitOrganisationNumber
		,ma1.AddressLine1
		,ma1.AddressLine2
		,ma1.CountryID
		,ma1.ProvinceID
		,ma1.DistrictID
		,ma1.MunicipalityID
		,ma1.CityID
		,ma1.SuburbID
		,mda1.Name [AddressType]
		,DuplicateAddress.[AddressCount]
		,count(*) [SupplierAddressCount]
		,case 
			when count(*)>1 then 'Branch/Regional'
						else 'Associated suppliers'
		end [Type]
	from MasterSupplierIdentification msi1
	inner join MasterSupplierDetail msd1 on msd1.MasterSupplierIdentificationID=msi1.MasterSupplierIdentificationID
	inner join LinkMasterSupplierAddress la1 on la1.MasterSupplierID=msi1.MasterSupplierIdentificationID
	inner join MasterAddress ma1 on ma1.MasterAddressID=la1.MasterAddressID
	inner join MDAddressType mda1 on mda1.AddressTypeID=ma1.AddressTypeID
	inner join
	(
		select --top 20
		 ma2.AddressLine1
		,ma2.AddressLine2
		,ma2.CountryID
		,ma2.ProvinceID
		,ma2.DistrictID
		,ma2.MunicipalityID
		,ma2.CityID
		,ma2.SuburbID
		, count(*) [AddressCount]
		from --#t1 
		(

			select
		 msi2.SupplierNumber
		 ,msd2.LegalName
		 ,msd2.TradingName
		,ma2.AddressLine1
		,ma2.AddressLine2
		,ma2.CountryID
		,ma2.ProvinceID
		,ma2.DistrictID
		,ma2.MunicipalityID
		,ma2.CityID
		,ma2.SuburbID
		--into #t1
		from MasterSupplierIdentification msi2
		inner join MasterSupplierDetail msd2 on msd2.MasterSupplierIdentificationID=msi2.MasterSupplierIdentificationID
		inner join LinkMasterSupplierAddress la2 on la2.MasterSupplierID=msi2.MasterSupplierIdentificationID
		inner join MasterAddress ma2 on ma2.MasterAddressID=la2.MasterAddressID
		where msi2.IsActive=1 and msi2.SupplierStateID=1 and msd2.IDTypeID=4
			--and ma2.AddressLine1 like ''%10 Curran street%''
		group by 
			 msi2.SupplierNumber
		 ,msd2.LegalName
		 ,msd2.TradingName
			,ma2.AddressLine1
			,ma2.AddressLine2
			,ma2.CountryID
			,ma2.ProvinceID
			,ma2.DistrictID
			,ma2.MunicipalityID
			,ma2.CityID
			,ma2.SuburbID

		)ma2
		group by 
			ma2.AddressLine1
			,ma2.AddressLine2
			,ma2.CountryID
			,ma2.ProvinceID
			,ma2.DistrictID
			,ma2.MunicipalityID
			,ma2.CityID
			,ma2.SuburbID
		having count(*)>1
		--order by count(*) desc
	)DuplicateAddress
		on	DuplicateAddress.AddressLine1	 =ma1.AddressLine1  
		and	DuplicateAddress.AddressLine2	 =ma1.AddressLine2
		and	DuplicateAddress.CountryID		 =ma1.CountryID
		and	DuplicateAddress.ProvinceID		 =ma1.ProvinceID
		and	DuplicateAddress.DistrictID		 =ma1.DistrictID
		and	DuplicateAddress.MunicipalityID	 =ma1.MunicipalityID
		and	DuplicateAddress.CityID			 =ma1.CityID
		and	DuplicateAddress.SuburbID		 =ma1.SuburbID
	where msi1.IsActive=1 and msi1.SupplierStateID=1  and msd1.IDTypeID=4
	Group by 
		msd1.SACompanyNumber
		,msd1.SAIDNumber
		,msd1.SATrustRegistrationNumber
		,msd1.NonProfitOrganisationNumber
		,ma1.AddressLine1
		,ma1.AddressLine2
		,ma1.CountryID
		,ma1.ProvinceID
		,ma1.DistrictID
		,ma1.MunicipalityID
		,ma1.CityID
		,ma1.SuburbID
		,mda1.Name
		,DuplicateAddress.[AddressCount]

	--order by 
	--	DuplicateAddress.[AddressCount] desc
	--	,count(*) desc
	--	,msd1.SACompanyNumber
) DuplicateSupplierAddress
 on DuplicateSupplierAddress.SACompanyNumber=msd.SACompanyNumber --and DuplicateSupplierAddress.SACompanyNumber <> ''''
	and DuplicateSupplierAddress.AddressLine1	 =ma.AddressLine1  
	and	DuplicateSupplierAddress.AddressLine2	 =ma.AddressLine2
	and	DuplicateSupplierAddress.CountryID		 =ma.CountryID
	and	DuplicateSupplierAddress.ProvinceID		 =ma.ProvinceID
	and	DuplicateSupplierAddress.DistrictID		 =ma.DistrictID
	and	DuplicateSupplierAddress.MunicipalityID	 =ma.MunicipalityID
	and	DuplicateSupplierAddress.CityID			 =ma.CityID
	and	DuplicateSupplierAddress.SuburbID		 =ma.SuburbID
 
 inner join MDAddressType mda on mda.AddressTypeID=ma.AddressTypeID
 inner join MDCountry mdc on mdc.CountryID=ma.CountryID
 inner join MDProvince mdp on mdp.ProvinceID=ma.ProvinceID
 inner join MDDistrict mdd on mdd.DistrictID=ma.DistrictID
 inner join MDMunicipality mdm on mdm.MunicipalityID=ma.MunicipalityID
 inner join MDCity mdci on mdci.CityID=ma.CityID
 inner join MDSuburb mds on mds.SuburbID=ma.SuburbID
 where msi.IsActive=1 and msi.SupplierStateID=1  and msd.IDTypeID=4
	--and msd.SACompanyNumber=''2016/128595/07''
 --order by DuplicateSupplierAddress.AddressCount desc
	--		,DuplicateSupplierAddress.AddressLine1
	--		,msd.SACompanyNumber
	--		,msi.SupplierNumber
 
	--DuplicateSupplierAddress.AddressCount desc
	--,DuplicateSupplierAddress.SupplierAddressCount desc
	--,msd.SACompanyNumber

 
GO
