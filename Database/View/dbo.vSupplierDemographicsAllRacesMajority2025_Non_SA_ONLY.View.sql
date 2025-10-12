USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDemographicsAllRacesMajority2025_Non_SA_ONLY]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO















 

 

 
 

CREATE     VIEW [dbo].[vSupplierDemographicsAllRacesMajority2025_Non_SA_ONLY]
AS

      select	
	 
	 
	 
	Supplier.MasterSupplierIdentificationID
	,Supplier.SupplierNumber
	 
	,Supplier.Turnover
	,Supplier.SupplierType
	,Supplier.SupplierSubType
	 
	 
	,BLACK.[PPPFA Black Owned]
	,case 
		when DEMOGRAPHICS.[Rural OR Township] = 1 then 'Rural or Township'
		when DEMOGRAPHICS.[Rural OR Township] = 0 then 'NON Rural or Township'
		else 'Unspecified'
		end [Rural OR Township]
	,OYOUTHPERC.Youth
	,OMILPERC.[Military Veteran]
	,ODISABLEDPERC.[Disabled]
	,OWOMANPERC.Women
	,OMALEPERC.Male
	,case 
		when OOSBEE.[Bee Level] is null then 'Unspecified'
		else OOSBEE.[Bee Level]
		end [Bee Level]
	,case 
		when OOSBEE.[Certificate Type] = '' then 'Unspecified'
		when OOSBEE.[Certificate Type] IS NULL then 'Unspecified'
		else OOSBEE.[Certificate Type]
		end [Certificate Type]
	,NONNATURAL.MasterOwnershipNonNaturalID
	,Supplier.IsListedOnStockExchange
	,case 
		when (Supplier.IsListedOnStockExchange = 0 or Supplier.IsListedOnStockExchange is null)
			and NONNATURAL.MasterOwnershipNonNaturalID is null
			and (BLACK.[PPPFA Black Owned] = 'Unspecified' or BLACK.[PPPFA Black Owned] is null) then 'NOT Completed'
		else 'Completed'
		end [Ownership Completed]
	 
	,case 
		when OOSTYPE.GovernmentTypeID is null then 'NOT Organ of State'
		else 'Organ of State'
		end [Organ of State Type]
	 
	 
	 
	 
	 
	 
	 
	 
	from
	(
		select  
			b.MasterSupplierIdentificationID
			,b.SupplierNumber
			,b.LegalName
			,b.SupplierType
			,b.SupplierSubType
			,b.GovernmentType
			,b.GovernmentTypeID
			 
			,b.EditDate
			,b.Turnover
			,b.IsListedOnStockExchange
			 
			 

		 from
		(
			select msi.MasterSupplierIdentificationID
				,msi.SupplierNumber
				,msd.LegalName
				 
				,msi.EditDate
				,msd.GovernmentTypeID
				,msd.IsListedOnStockExchange
				 
				,case 
							when t.Code = '01' then '1 EME (0 - R10M)'
							when t.Code = '02' then '2 QSE (R10M - R50M)'
							when t.Code = '03' then '3 GE (More than R50M)'
							when t.Code = '00' then '0 Not Applicable'
							else 'Unspecified'
							end [Turnover]
				,c.Name [SupplierType]
				,sc.Name [SupplierSubType]
				,g.Name [GovernmentType]
				from MasterSupplierIdentification msi
			inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
			inner join MDSupplierClassification c on c.SupplierClassificationID=msd.SupplierClassificationID
			inner join MDSupplierSubClassification sc on sc.SupplierSubClassificationID=msd.SupplierSubClassificationID
			inner join MDGovernmentType g on g.GovernmentTypeID=msd.GovernmentTypeID
			 
			 
			left join MDBBBEETotalAnnualTurnover t on t.TotalAnnualTurnoverID=msd.TotalAnnualTurnoverID
			where msi.IsActive=1
		)b  
		 
		 
	)Supplier
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
OUTER APPLY
	(
		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5
						then 'Black Owned'
				else 'NOT Black Owned'
				end [PPPFA Black Owned]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)BLACK
OUTER APPLY
	(
		SELECT 
			MAX(iif(mdsu1.Rural = 1 or mdsu1.Township=1,1,0)) [Rural OR Township]
		FROM LinkMasterSupplierOwnership LMO1
		INNER JOIN MasterOwnership MO1 ON MO1.MasterOwnershipID=LMO1.MasterOwnershipID
		 
		 
		LEFT JOIN MDSuburb MDSU1 ON MDSU1.SuburbID=MO1.SuburbID
		WHERE LMO1.MasterSupplierID=Supplier.MasterSupplierIdentificationID and mo1.IsOwner=1 and mo1.CountryID <> 249 
		group by lmo1.MasterSupplierID
	)DEMOGRAPHICS
	OUTER APPLY
	(

		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						AND MDD.EventCode IN ('DEM_YOUTH')
						)>=50.5 then 'Youth Owned'
				else 'NOT Youth Owned'
				end [Youth]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)OYOUTHPERC
	OUTER APPLY
	(

		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
						)>=50.5 then 'Military Veteran Owned'
				else 'NOT Military Veteran Owned'
				end [Military Veteran]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)OMILPERC
	OUTER APPLY
	(

		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						)>=50.5 then 'Disabled Owned'
				else 'NOT Disabled Owned'
				end [Disabled]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID

	)ODISABLEDPERC
	OUTER APPLY
	(

	select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						AND mdg.EventCode IN ('GENDER_FEMALE')
						)>=50.5 then 'Women Owned'
				else 'NOT Women Owned'
				end [Women]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)OWOMANPERC
	OUTER APPLY
	(

	select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 ) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1 and mo1.CountryID <> 249 
						AND mdg.EventCode IN ('GENDER_MALE')
						)>=50.5 then 'Male Owned'
				else 'NOT Male Owned'
				end [Male]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)OMALEPERC
	outer apply
	(
		select l.Name [Bee Level]
			
			,t.Name [Certificate Type]  
			from LinkMasterSupplierBBBEEDetails lb
		inner join MasterBBBEEDetails be on be.MasterBBBEEDetailsID=lb.MasterBBBEEDetailsID
		left join MDBBBEEStatusLevelOfContributor l on l.BBBEEStatusLevelOfContributorID=be.BBBEEStatusLevelOfContributorID
		left join MDBBBEECertificateType t on t.CertificateTypeID=be.CertificateTypeID
		where lb.MasterSupplierIdentificationID=supplier.MasterSupplierIdentificationID
	)OOSBEE
	Outer apply
	(
		select top 1 mn.MasterOwnershipNonNaturalID from LinkMasterSupplierOwnershipNonNatural ln
		inner join MasterOwnershipNonNatural mn on mn.MasterOwnershipNonNaturalID=ln.MasterOwnershipNonNaturalID
		where ln.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)NONNATURAL
	outer apply 
	(
		select distinct li.GovernmentTypeID from LinkIndicator li
		inner join MDSupplierClassification c on c.SupplierClassificationID=li.SupplierClassificationID
		inner join MDSupplierSubClassification sc on sc.SupplierSubClassificationID=li.SupplierSubClassificationID
		inner join MDGovernmentType g on g.GovernmentTypeID=li.GovernmentTypeID
		where (c.SupplierClassificationID in (6,5))  
			and li.GovernmentTypeID=Supplier.GovernmentTypeID
	)OOSTYPE
	  
	  
		 
		 
		 
		 
		 
	  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


 

 
 
 
 
 
group by

Supplier.MasterSupplierIdentificationID
	,Supplier.SupplierNumber
	,Supplier.LegalName
	,Supplier.Turnover
	,BLACK.[PPPFA Black Owned]
	,DEMOGRAPHICS.[Rural OR Township]
	,OYOUTHPERC.Youth
	,OMILPERC.[Military Veteran]
	,ODISABLEDPERC.[Disabled]
	,OWOMANPERC.Women
	,OMALEPERC.Male
	,OOSBEE.[Bee Level]
	,OOSBEE.[Certificate Type]
	,NONNATURAL.MasterOwnershipNonNaturalID
	,Supplier.IsListedOnStockExchange
	,Supplier.SupplierType
	,Supplier.SupplierSubType
	,OOSTYPE.GovernmentTypeID










GO
