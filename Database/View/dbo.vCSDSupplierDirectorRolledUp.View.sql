USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vCSDSupplierDirectorRolledUp]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/****** Object:  View [dbo].[vCSDSupplierDirectorRolledUp]    Script Date: 2018/11/28 12:32:23 PM ******/


CREATE VIEW [dbo].[vCSDSupplierDirectorRolledUp]
AS
	
	SELECT
        msi.MasterSupplierIdentificationID
		,msi.SupplierNumber
		,OWOMANPERC.*
		,OYOUTHPERC.*
		,ODISABLEDPERC.*
		,OMILPERC.*
		,OBLACK.*
    FROM MasterSupplierIdentification msi
	INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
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
				end [BlackOwned]
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackOwnerPercentage
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDSuburb s on s.SuburbID = mo1.SuburbID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						and s.Rural=1
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackRuralPercentage
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDSuburb s on s.SuburbID = mo1.SuburbID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						and s.Township=1
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackTownshipPercentage
			from MasterSupplierIdentification msi1 
		where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	)OBLACK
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
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Youth Owned'
				else 'NOT Youth Owned'
				end [YouthOwned]
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_YOUTH')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackYouthPercentage
			from MasterSupplierIdentification msi1 
		where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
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
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Military Veteran Owned'
				else 'NOT Military Veteran Owned'
				end [MilitaryVeteranOwned]
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackMilitaryVetPercentage
			from MasterSupplierIdentification msi1 
		where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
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
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Disabled Owned'
				else 'NOT Disabled Owned'
				end [DisabledOwned]
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackDisabledPercentage
			from MasterSupplierIdentification msi1 
		where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID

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
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_FEMALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Women Owned'
				else 'NOT Women Owned'
				end [WomenOwned]
				,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_FEMALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
						BlackWomanPercentage
			from MasterSupplierIdentification msi1
		where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	)OWOMANPERC


GO
