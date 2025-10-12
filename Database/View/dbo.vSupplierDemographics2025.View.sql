USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDemographics2025]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO











--select top 20000 * from [vSupplierDemographics] order by [Organ of State Type]

--select top 100 * from [vSupplierDemographics] where SupplierNumber='MAAA0000044'

--select * from [vSupplierBASExpenditureRolledUpFoundPercentage]
--order by turnover

CREATE VIEW [dbo].[vSupplierDemographics2025]
AS

      select	
	--be.BNKACNNO
	--,
	--sum(cast(be.Amount as bigint)) [Total]
	Supplier.MasterSupplierIdentificationID
	,Supplier.SupplierNumber
	,Supplier.LegalName
	,Supplier.Turnover
	,Supplier.SupplierType
	,Supplier.SupplierSubType
	--,Supplier.AccountNumber
	--,g.Name [DepartmentName]
	,BLACK.[PPPFA Black Owned]
	,case 
		when DEMOGRAPHICS.[Rural OR Township] = 1 then 'Rural or Township'
		when DEMOGRAPHICS.[Rural OR Township] = 0 then 'NON Rural or Township'
		else 'Unspecified'
		end [Rural OR Township]
	,OYOUTHPERC.Youth as [All Race Youth] --Youth
	,OMILPERC.[Military Veteran] as [Black Military Veteran] --Black Military
	,ALLRACEOMILPERC.[Military Veteran] as [All Race Military Veteran] --All Race Military Veteran
	,ODISABLEDPERC.[Disabled] as [Black Disabled] --[Black Disabled]
	,ALLRACEODISABLEDPERC.[Disabled] as [All Race Disabled] --[All Race Disabled]
	,OWOMANPERC.Women [Black Women] --[Black Women]
	,ALLRACEOWOMANPERC.[All Race Women] --[All Race Women]
	,OMANPERC.Men [Black Men] --
	,ALLRACEOMANPERC.[Men]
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
	--,OOSTYPE.GovernmentTypeID
	,case 
		when OOSTYPE.GovernmentTypeID is null then 'NOT Organ of State'
		else 'Organ of State'
		end [Organ of State Type]
	--,OOSBEE.[Certificate Type]
	--,OOSBEE.[Bee Level] [Bee Level1]
	--,max(BLACK.Black) Black
	--,max(BLACK.Indian) Indian
	--,max(BLACK.White) White 
	--,max(BLACK.Asian) Asian
	--,max(BLACK.Coloured) Coloured 
	from
	(
		select --a.BNKACNNO
			b.MasterSupplierIdentificationID
			,b.SupplierNumber
			,b.LegalName
			,b.SupplierType
			,b.SupplierSubType
			,b.GovernmentType
			,b.GovernmentTypeID
			--,b.AccountNumber
			,b.EditDate
			,b.Turnover
			,b.IsListedOnStockExchange
			--,b.MasterBankAccountID
			--,ROW_NUMBER() OVER ( PARTITION BY b.AccountNumber ORDER BY b.EditDate desc ) RowNum

		 from
		(
			select msi.MasterSupplierIdentificationID
				,msi.SupplierNumber
				,msd.LegalName
				--, cast(mb.AccountNumber as bigint) AccountNumber
				,msi.EditDate
				,msd.GovernmentTypeID
				,msd.IsListedOnStockExchange
				--,mb.MasterBankAccountID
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
			--inner join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
			--inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID and mb.IsForeignBankAccount=0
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
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Black Owned'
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
		--LEFT JOIN MDEthnicGroup MDE1 ON MDE1.EthnicGroupID=MO1.EthnicGroupID
		--LEFT JOIN MDGender MDG1 ON MDG1.GenderID=MO1.GenderID
		LEFT JOIN MDSuburb MDSU1 ON MDSU1.SuburbID=MO1.SuburbID
		WHERE LMO1.MasterSupplierID=Supplier.MasterSupplierIdentificationID and mo1.IsOwner=1
		group by lmo1.MasterSupplierID
	)DEMOGRAPHICS
	OUTER APPLY
	(

		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_YOUTH')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'Youth Owned'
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
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Black Military Veteran Owned'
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
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'All Race Military Veteran Owned'
				else 'NOT Military Veteran Owned'
				end [Military Veteran]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)ALLRACEOMILPERC
	OUTER APPLY
	(

		select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Black Disabled Owned'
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
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'All Race Disabled Owned'
				else 'NOT Disabled Owned'
				end [Disabled]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID

	)ALLRACEODISABLEDPERC
	OUTER APPLY
	(

	select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_FEMALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Black Women Owned'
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
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_FEMALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'All Race Women Owned'
				else 'NOT Women Owned'
				end [All Race Women]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)ALLRACEOWOMANPERC
	OUTER APPLY
	(

	select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_MALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'Black Men Owned'
				else 'NOT Men Owned'
				end [Men]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)OMANPERC
			OUTER APPLY
	(

	select 
			case 
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1) is null then 'Unspecified'
				when (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_MALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN'))>=50.5 then 'All Race Men Owned'
				else 'NOT Men Owned'
				end [Men]
			from MasterSupplierIdentification msi 
		where msi.MasterSupplierIdentificationID=Supplier.MasterSupplierIdentificationID
	)ALLRACEOMANPERC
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
--where --Supplier.RowNum=1
--	OOSTYPE.GovernmentTypeID is null
----and Supplier.MasterSupplierIdentificationID < 500
----and
----(
----	Ethnicity.Asian > 0
----	or Ethnicity.White > 0
----	or Ethnicity.Coloured > 0
----	or Ethnicity.Indian > 0
----	or Ethnicity.Black > 0
----)
----and
--Supplier.SupplierNumber not in
--(
--'MAAA0103086'
--,'MAAA0393366'
--,'MAAA0211810'
--,'MAAA0136279'
--,'MAAA0149673'
--,'MAAA0470107'
--,'MAAA0431855'
--,'MAAA0486330'
--,'MAAA0462880'
--,'MAAA0468542'
--,'MAAA0403071'
--,'MAAA0476711'
--,'MAAA0171434'
--,'MAAA0449402'
--,'MAAA0151797'
--,'MAAA0459780'
--,'MAAA0485512'
--,'MAAA0442797'
--,'MAAA0136976'
--,'MAAA0366122'
--,'MAAA0473668'
--,'MAAA0476396'
--,'MAAA0165771'
--,'MAAA0371525'
--,'MAAA0224445'
--,'MAAA0142861'
--,'MAAA0201692'
--,'MAAA0486885'
--,'MAAA0177528'
--,'MAAA0425444'
--,'MAAA0211646'


--)

--and Supplier.SupplierNumber in
--('MAAA0000001'
--,'MAAA0000004'
--,'MAAA0000030'
--,'MAAA0000180')
group by

Supplier.MasterSupplierIdentificationID
	,Supplier.SupplierNumber
	,Supplier.LegalName
	,Supplier.Turnover
	,BLACK.[PPPFA Black Owned]
	,DEMOGRAPHICS.[Rural OR Township]
	,OYOUTHPERC.Youth
	,OMILPERC.[Military Veteran]
	,ALLRACEOMILPERC.[Military Veteran]
	,ODISABLEDPERC.[Disabled]
	,ALLRACEODISABLEDPERC.[Disabled]
	,OWOMANPERC.Women
	,ALLRACEOWOMANPERC.[All Race Women]
	,OMANPERC.Men
	,ALLRACEOMANPERC.[Men]
	,OOSBEE.[Bee Level]
	,OOSBEE.[Certificate Type]
	,NONNATURAL.MasterOwnershipNonNaturalID
	,Supplier.IsListedOnStockExchange
	,Supplier.SupplierType
	,Supplier.SupplierSubType
	,OOSTYPE.GovernmentTypeID







GO
