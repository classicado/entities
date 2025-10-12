USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMOBSupplierBBBEEProvince_Gauteng]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vMOBSupplierBBBEEProvince_Gauteng]
AS
SELECT					 dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, MasterSupplierIdentification.SupplierNumber,
                          mdp.Name AS ProvinceName,
						  --dis.Name as DistrictName,
						 -- mun.Name as MunicipalityName,
						 -- ct.Name as CityName,
						 -- sub.Name as SuburbName,
						  MasterBBBEEDetails.BlackOwnership,
						  MasterBBBEEDetails.BlackWomanOwnership,
						  MasterBBBEEDetails.BlackYouth,
						  MasterBBBEEDetails.BlackMilitaryVeterans,
						  MasterBBBEEDetails.BlackDisabled,
						  MasterBBBEEDetails.BlackLivingInRuralAreas,
						  MasterBBBEEDetails.BlackUnemployed, 
						  (select sum( mo1.OwnershipPercentage) from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						--left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID 
	
						and mo1.IsOwner=1
						and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))) 
						as ForeignOwnership
						  ,
						  (select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDGender mdg on mdg.GenderID=mo1.GenderID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND mdg.EventCode IN ('GENDER_FEMALE')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN')
						  ) as WomenOwnership,
						  (
						  select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN')
						  ) as MilitaryOwnership,
						  (
						  select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_YOUTH')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN')
						  ) as YouthOwnership,
						  (
						  select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID
						and mo1.IsOwner=1
						AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED', 'ETHNIC_WHITE', 'ETHNIC_ASIAN')
						  ) as DisabledOwnership,
						  (
						  select sum( mo1.OwnershipPercentage) from MasterOwnership mo1
						inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
						left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
						left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
						left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
						--left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
						inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
						where lo1.MasterSupplierID=MasterSupplierIdentification.MasterSupplierIdentificationID 
	
						and mo1.IsOwner=1
						and mo1.IsActive = 1
						and mo1.IDTypeID = 1
						and (mds.Rural = 1 or mds.Township = 1)
						and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
						and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
						  ) AS RuralorTownship
						--CASE WHEN dbo.MasterBBBEEDetails.MasterBBBEEDetailsID IS NULL THEN 'Not Captured' 
						--WHEN dbo.MasterBBBEEDetails.CertificateTypeID = 4 THEN 'No Certificate' 
						--WHEN dbo.MasterBBBEEDetails.BlackOwnership = 100 THEN 'Fully Black Owned' 
						--ELSE 'Other' END AS BlackOwned
FROM            dbo.MasterSupplierIdentification LEFT OUTER JOIN
                         dbo.LinkMasterSupplierBBBEEDetails ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterSupplierBBBEEDetails.MasterSupplierIdentificationID LEFT OUTER JOIN
                         dbo.MasterBBBEEDetails ON dbo.LinkMasterSupplierBBBEEDetails.MasterBBBEEDetailsID = dbo.MasterBBBEEDetails.MasterBBBEEDetailsID LEFT OUTER JOIN
                         dbo.MDBBBEESectorCharter ON dbo.MasterBBBEEDetails.SectorCharterID = dbo.MDBBBEESectorCharter.SectorCharterID LEFT OUTER JOIN
                         dbo.MDBBBEEStatusLevelOfContributor ON dbo.MasterBBBEEDetails.BBBEEStatusLevelOfContributorID = dbo.MDBBBEEStatusLevelOfContributor.BBBEEStatusLevelOfContributorID LEFT OUTER JOIN
                         dbo.MDBBBEETotalAnnualTurnover ON dbo.MasterBBBEEDetails.TotalAnnualTurnoverID = dbo.MDBBBEETotalAnnualTurnover.TotalAnnualTurnoverID LEFT OUTER JOIN
                         dbo.MDBBBEEVerificationRegulator ON dbo.MasterBBBEEDetails.BBBEEVerificationRegulatorID = dbo.MDBBBEEVerificationRegulator.BBBEEVerificationRegulatorID LEFT OUTER JOIN
                         dbo.MDBBBEECertificateType ON dbo.MasterBBBEEDetails.CertificateTypeID = dbo.MDBBBEECertificateType.CertificateTypeID INNER JOIN
                         dbo.LinkMasterSupplierAddress AS la ON la.MasterSupplierID = dbo.MasterSupplierIdentification.MasterSupplierIdentificationID INNER JOIN
                         dbo.MasterAddress AS ma ON ma.MasterAddressID = la.MasterAddressID AND ma.IsPreferred = 1 INNER JOIN
                         dbo.MDProvince AS mdp ON mdp.ProvinceID = ma.ProvinceID 
						 --LEFT JOIN
						 --MDDistrict AS dis on dis.ProvinceID = mdp.ProvinceID LEFT JOIN
						 --MDMunicipality AS mun on mun.DistrictID = dis.DistrictID LEFT join
						 --MDCity as ct on ct.MunicipalityID = mun.MunicipalityID LEFT join
						 --MDSuburb as sub on sub.CityID = ct.CityID
GO
