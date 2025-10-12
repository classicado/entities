USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vComplianceData_X]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



 CREATE         VIEW [dbo].[vComplianceData_X]
AS
	SELECT  

	MSII.MasterSupplierIdentificationID,
	MSII.SupplierNumber,
	MSII.IsActive 'SupplierStatus',
	msd.LegalName,
	msd.TradingName,
	MSD.SAIDNumber,
	MSD.ForeignIDNumber,
	MSD.ForeignPassportNumber,
	MSD.WorkPermitNumber,
	MSD.SACompanyNumber,
	MSD.ForeignCompanyRegistrationNumber ,
	MSD.SATrustRegistrationNumber,


	--MASTERADDRESSSUB.MasterAddressID,
	--MASTERADDRESSSUB.IsActive [AddressActive],
	MASTERADDRESSSUB.ProvinceName,
	MASTERADDRESSSUB.DistrictName,
	MASTERADDRESSSUB.MunicipalityName,
	MASTERADDRESSSUB.CityName,
	MASTERADDRESSSUB.SuburbName,
	/*MASTERADDRESSSUB.CountryName,
	MASTERADDRESSSUB.PostalCode,
	MASTERADDRESSSUB.IsPreferred,*/

	TAT.[Name] [TotalAnnualTurnover],




--Decide what to base ownership on. If has 100% natual ownership then
(
	CASE
	    WHEN 
	    	(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
			inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
			--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
			left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
			--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
			left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
			where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
			and MSI.SupplierNumber = MSII.SupplierNumber
			and mo1.IsOwner=1
			and mo1.IsActive = 1
			and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
			and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
		) = 100.00 

		THEN 'Natural Ownership'
	    
	    WHEN 
	    	 ( select   sss.Name from MDBBBEEStatus sss 
	    	   where sss.BBBEEStatusID = MBD.BBBEEStatusID
	    	 )
	    	  = 'Active' 
	    	THEN 'Active BBBEE'
	    WHEN 
	    	 ( select   sss.Name from MDBBBEEStatus sss 
	    	   where sss.BBBEEStatusID = MBD.BBBEEStatusID
	    	 )
	    	  = 'Expired' 
	    	THEN 'Expired BBBEE'
	    ELSE 'No BBBEE Certificate'
	END
) 'OwernshipBasedOn'


 ,
 SLC.Name as [BBBEE Level]
 ,









	/*	0 AS [RequestBBBEEDetailsID],
		MBD.[CertificateTypeID],
		CT.Code [CertificateTypeCode],
		CT.Name [CertificateType],
		MBD.[SectorCharterID],
		SC.Code [SectorCharterCode],
		SC.Name [SectorCharter],
		MBD.[SubSectorCharterID],
		SSC.Code [SubSectorCharterCode],
		SSC.Name [SubSectorCharter],
		MBD.[BBBEEVerificationRegulatorID],
		VR.Code [BBBEEVerificationRegulatorCode],
		VR.Name [BBBEEVerificationRegulator],
		MBD.[CertificateNumber],
		CASE WHEN MBD.[CertificateTypeID] = 2 THEN MBD.CertificateSignDate ELSE MBD.[CertificateIssueDate]  END AS CertificateIssueDate,
		CASE WHEN MBD.[CertificateTypeID] = 2 THEN MBD.SwornAffidavitExpiryDate ELSE MBD.[CertificateIssueExpiryDate]  END AS CertificateIssueExpiryDate,
		MBD.[VerificationRegulatorName],
		MBD.[VerificationRegulatorFirmName],
		MBD.[VerificationRegulatorFirmPracticeNumber],
		MBD.[VerificationRegulatorStatus],
		MBD.[BBBEEStatusLevelOfContributorID],		
		SLC.Code [BBBEEStatusLevelOfContributorCode],
		SLC.Name [BBBEEStatusLevelOfContributor],*/
--			(SELECT SUM( 
--	ISNULL(mo.OwnershipPercentage, 0.00))
--FROM MasterOwnership MO 
--	LEFT JOIN MDDirectorType DT WITH(NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
--	LEFT JOIN MDCountry MC WITH(NOLOCK) ON MC.CountryID = mo.CountryID
--	LEFT JOIN MDIDType MDT WITH(NOLOCK) ON MDT.IDTypeID = MO.IDTypeID
--	LEFT JOIN MDDirectorStatus MDS WITH(NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID
--	LEFT JOIN LinkMasterSupplierOwnership LMO WITH(NOLOCK) ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
--	LEFT JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
--	LEFT JOIN MDGender MDGEN WITH(NOLOCK) ON MDGEN.GenderID = MO.GenderID
--	LEFT JOIN MDEthnicGroup MDETH WITH(NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID
--	LEFT JOIN LinkRequestOwnershipDemographics LMS ON LMS.RequestOwnershipID = MO.MasterOwnershipID
--WHERE  
--	MSI.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID 
--	AND MDETH.Code IN ('B','I','C')) AS 'BBBEE_BlackOwnership',
--		(SELECT SUM( 
--	ISNULL(mo.OwnershipPercentage, 0.00))'OwnershipPercentage'
--FROM MasterOwnership MO 
--	LEFT JOIN MDDirectorType DT WITH(NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
--	LEFT JOIN MDCountry MC WITH(NOLOCK) ON MC.CountryID = mo.CountryID
--	LEFT JOIN MDIDType MDT WITH(NOLOCK) ON MDT.IDTypeID = MO.IDTypeID
--	LEFT JOIN MDDirectorStatus MDS WITH(NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID
--	LEFT JOIN LinkMasterSupplierOwnership LMO WITH(NOLOCK) ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
--	LEFT JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
--	LEFT JOIN MDGender MDGEN WITH(NOLOCK) ON MDGEN.GenderID = MO.GenderID
--	LEFT JOIN MDEthnicGroup MDETH WITH(NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID
--	LEFT JOIN LinkRequestOwnershipDemographics LMS ON LMS.RequestOwnershipID = MO.MasterOwnershipID
--WHERE  
--	MSI.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID 
--	AND MDGEN.Code = 'F'
--	AND MDETH.Code IN ('B','I','C')) AS 'BBBEE_BlackWomanOwnership',
--	  convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
--inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
--left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
--left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
--where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
--AND MSI.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID 
--and mo1.IsOwner=1
--AND MDD.EventCode IN ('DEM_YOUTH')
--and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
--and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),0)) as BBBEE_BlackYouth,
		mbd.BlackWomanOwnership as 'BBBEE_BlackWomanOwnership',
		mbd.blackownership as 'BBBEE_BlackOwnership',
		MBD.BLACKYOUTH AS 'BBBEE_BlackYouth',
        MBD.BlackDisabled as 'BBBEE_BlackDisabled',
        MBD.BlackUnemployed as 'BBBEE_BlackUnemployed',
        MBD.BlackMilitaryVeterans as 'BBBEE_BlackMilitaryVeterans',
        MBD.BlackLivingInRuralAreas as 'BBBEE_BlackLivingInRuralAreas',
        MBD.BlackLivingInTownships as 'BBBEE_BlackLivingInTownships',
        ( select top 1 sss.Name from MDBBBEEStatus sss where sss.BBBEEStatusID = MBD.BBBEEStatusID) as BBBEE_Status
/*        ,
		MBD.BBBEEStatusID,
		MBD.[IsAcceptUnderstandAffidavid],
		MBD.[ValueAddingSupplier],
		MBD.[AccountingOfficer],
		MBD.[SAIPANumber],
		MBD.[SAICANumber],
		MBD.[CertificateSignByName],
		MBD.[CertificateSignDate],
		MBD.[EditDate],
		MBD.[EditUserID],
		MBD.[CreatedDate],
		MBD.[CreatedUserID],
		MBD.[MasterBBBEEDetailsID],
		MBD.[IRBARegisteredAuditorID],
		IRBA.Code [IRBARegisteredAuditorCode],
		IIF(MBD.[IRBARegisteredAuditorID]>0,CONCAT(IRBA.AuditorName, ' from ',IRBA.AuditFirm, ' (',IRBA.PracticeNumber,')'),'') [IRBARegisteredAuditor],
		MBD.[SANASAccreditedAgencyID],
		SANAS.Code [SANASAccreditedAgencyCode],
		IIF(MBD.[SANASAccreditedAgencyID]>0,CONCAT(SANAS.Name, ' (',SANAS.Code,')'),'') SANASAccreditedAgency,
		MBD.[OwnershipScore],
		MBD.[ManagementControlScore],
		MBD.[EmploymentEquityScore],
		MBD.[SkillsDevelopmentScore],
		MBD.[PreferentialProcurementScore],
		MBD.[EnterpriseDevelopmentScore],
		MBD.[SocioEconomicDevelopmentScore],
		MBD.[EnterpriseSupplierDevelopmentScore],
		MBD.[LandOwnershipScore],
		MBD.[EmpowermentFinancingScore],
		MBD.[AccessFinancialServicesScore],
		MBD.[EconomicDevelopmentScore],
		MBD.[ForeignOwnershipScore],    
		MSD.[TotalAnnualTurnoverID],
		TAT.[Code] [TotalAnnualTurnoverCode],
		TAT.[Name] [TotalAnnualTurnover],
		MSD.[FinancialYearStartDate],
		MBD.[FinancialYearEndDate],
		MBD.[EmpoweringSupplier]   */  












,
--'BREAK RIGHT -> based on Onwership' as 'BREAK',

 
(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackOwnership',


(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
inner join MDGender MDG on MDG.GenderID = MO.GenderID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and MDG.EventCode = 'GENDER_FEMALE'
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackWomanOwnership',


(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_YOUTH')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackYouthOwnership',

(select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackMilitaryVeterans' ,


(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackPeopleWithDisability',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
--and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
) as 'BasedOnOwnership_ForeignOwnershipPer',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
) as 'BasedOnOwnership_OwnedByPeople',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
inner join MDGender MDG on MDG.GenderID = MO.GenderID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and MDG.EventCode = 'GENDER_FEMALE'
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
) as 'BasedOnOwnership_OwnedByWoman',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_YOUTH')) as 'BasedOnOwnership_OwnedByYouth',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')) as 'BasedOnOwnership_OwnedByDisabled',


(select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))) as 'BasedOnOwnership_MilitaryVeterans',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')) as 'BasedOnOwnership_BlackRuralOrTownship',

(select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = MSII.SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
) as 'BasedOnOwnership_RuralOrTownship'


















	FROM 
		MasterSupplierIdentification MSII  WITH(NOLOCK) 
		INNER JOIN MasterSupplierDetail MSD WITH (NOLOCK) ON MSD.MasterSupplierIdentificationID = MSII.MasterSupplierIdentificationID
		LEFT JOIN LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK) ON MSII.MasterSupplierIdentificationID = LMSBD.MasterSupplierIdentificationID
		left JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID 
		LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
		LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
		LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
		LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
		LEFT JOIN MDBBBEETotalAnnualTurnover TAT WITH(NOLOCK) ON TAT.TotalAnnualTurnoverID = MSD.TotalAnnualTurnoverID
		LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
		LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
		LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
	 
 OUTER APPLY
	(
		SELECT TOP 1
			MA.MasterAddressID
			,MA.IsActive
			,MA.AddressLine1
			,C.Name [CountryName]
			,P.Name [ProvinceName]
			,D.Name [DistrictName]
			,M.Name [MunicipalityName]
			,CI.Name [CityName]
			,S.Name [SuburbName]
			,MA.PostalCode 
			,MA.IsPreferred
		FROM LinkMasterSupplierAddress LA
		INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
		INNER JOIN MDCountry C ON MA.CountryID = C.CountryID
		INNER JOIN MDProvince P ON MA.ProvinceID = P.ProvinceID 
		INNER JOIN MDDistrict D ON MA.DistrictID = D.DistrictID 
		INNER JOIN MDMunicipality M ON MA.MunicipalityID=M.MunicipalityID
		INNER JOIN MDCity CI ON MA.CityID = CI.CityID
		INNER JOIN MDSuburb S ON MA.SuburbID = S.SuburbID 
		WHERE LA.MasterSupplierID=LMSBD.MasterSupplierIdentificationID 
		--AND MA.AddressTypeID=1
		ORDER BY MA.AddressTypeID
	) MASTERADDRESSSUB
GO
