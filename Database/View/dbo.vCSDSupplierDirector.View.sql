USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vCSDSupplierDirector]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vCSDSupplierDirector]
AS
	
	SELECT
                           msi.MasterSupplierIdentificationID
						   ,msi.SupplierNumber
						   ,mo.MasterOwnershipID [DirectorID]
                           ,mo.[Name]
                           ,mo.[Surname]
                           ,mo.[AppointmentDate]
                           ,CASE WHEN mo.[IsActive]= 1 THEN 'true' WHEN mo.[IsActive] = 0 THEN 'false' END AS [IsActive]
                           ,mdco.Name  as CountryType
                           ,mddt.Name  as IDType
                           ,mds.Name as DirectorStatusType
                           ,mo.[SAIDNumber]
                           ,mo.[ForeignIDNumber]
                           ,mo.[ForeignPassportNumber]
                           ,mo.[WorkPermitNumber]
                           ,mo.LastValidationDate  [LastVerificationDate]
							,(
								SELECT SUBSTRING((
													select '; ' + mdtp.Name AS [text()] 
													from MasterOwnershipDirectorType mosdt 
																	INNER JOIN  [dbo].[MDDirectorType] mdtp
																	ON mosdt.DirectorTypeID = mdtp.DirectorTypeID
																	where mosdt.MasterOwnershipID = mo.MasterOwnershipID
																	FOR XML PATH('')) , 3, 8000)
							) DirectorType
							,CASE WHEN mo.IsOwner= 1 THEN 'true' WHEN mo.IsOwner = 0 THEN 'false' END AS IsOwner -- v2 2017-01-14
						   ,mo.CellphoneNumber
						   ,mo.Email
						   ,mdg.Name [Gender]
						   ,mde.Name [EthnicGroup]
						   ,mo.OwnershipPercentage
						   ,mdsub.Name [Suburb]
						   ,mdsub.Rural
						   ,mdsub.Township
						   ,DemoDisabled.PersonDisabled
						   ,DemoVeteran.MilitaryVeteran
						   ,DemoYouth.Youth
							--,
							--(
							--	SELECT SUBSTRING((
							--						select ''; '' + mdd.Code AS [text()] 
							--						from LinkMasterOwnershipDemographics ld 
							--						inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
							--						WHERE ld.MasterOwnershipID=mo.MasterOwnershipID
							--										FOR XML PATH(''''))
							--										, 3, 8000)
							--) OwnershipDemographicCodes
						   ,GOVEMPFLAG.*
						   ,OWOMANPERC.*
						   ,OYOUTHPERC.*
						   ,ODISABLEDPERC.*
						   ,OMILPERC.*
						   ,OBLACK.*
						   ,mo.CreatedDate
                           ,mo.[EditDate]
                     FROM [dbo].[MasterOwnership] mo
                     INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) ON lmsc.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lmsc.MasterSupplierID
					 INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                     INNER JOIN [dbo].[MDDirectorStatus] mds ON mo.[DirectorStatusID] = mds.DirectorStatusID
                     INNER JOIN [dbo].[MDCountry] mdco ON mo.CountryID =mdco.CountryID
                     INNER JOIN [dbo].[MDIDType] mddt ON mo.IDTypeID = mddt.IDTypeID
					 left join MDGender mdg on mdg.GenderID=mo.GenderID
					 left join MDEthnicGroup mde on mde.EthnicGroupID=mo.EthnicGroupID
					 left join MDSuburb mdsub on mdsub.SuburbID=mo.SuburbID
					 outer apply
					 (
						 select top 1 mdd.Name PersonDisabled from LinkMasterOwnershipDemographics LD 
						 inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
						 where LD.MasterOwnershipID=MO.MasterOwnershipID
							and mdd.DemographicsID=2
					 )DemoDisabled
					 outer apply
					 (
						 select mdd.Name MilitaryVeteran from LinkMasterOwnershipDemographics LD 
						 inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
						 where LD.MasterOwnershipID=MO.MasterOwnershipID
							and mdd.DemographicsID=3
					 )DemoVeteran
					 outer apply
					 (
						 select mdd.Name Youth from LinkMasterOwnershipDemographics LD 
						 inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
						 where LD.MasterOwnershipID=MO.MasterOwnershipID
							and mdd.DemographicsID=1
					 )DemoYouth
					 outer apply
					 (
						select top 1
							--msf.MasterSupplierFlagID
							mdsf.Name [SupplierFlagType]
							,mdsf.Description [SupplierFlagDescription]
							--,Case when msf.Value  = 0 then ''false'' when msf.Value  = 1 then ''true'' END  AS [SupplierFlagValue] 
							,msf.LastValidationDate [SupplierFlagLastVerificationDate]
							--,msfd.Department [SupplierFlagDetail]
							,(
								SELECT SUBSTRING((
													select '; ' + msfd.Department AS [text()] 
													from MasterGovEmployeeDepartment msfd
													WHERE  msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																	FOR XML PATH(''))
																	, 3, 8000)
							) [SupplierFlagDetail]
						from MasterSupplierFlag msf
						left join MDSupplierFlag mdsf on mdsf.SupplierFlagID=msf.SupplierFlagTypeID
						where msf.MasterSubsetID=mo.MasterOwnershipID
							and msf.SubsetID=6
							and msf.SupplierFlagTypeID=1
							and mds.Name<> 'Removed'
							and msf.IsActive=1
							and msf.Value=1
							--and mo.IDTypeID=1
					 )GOVEMPFLAG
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
											left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
											left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
											left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
											where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
											and mo1.IsOwner=1
											and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))>=50.5 then 'Black Owned'
									else 'NOT Black Owned'
									end [BlackOwned]
									,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
											inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
											left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
											left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
											left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
											where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
											and mo1.IsOwner=1
											and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
											BlackOwnerPercentage
									,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
											inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
											left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
											left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
											left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
											left JOIN MDSuburb s on s.SuburbID = mo1.SuburbID
											where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
											and mo1.IsOwner=1
											and s.Rural=1
											and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
											BlackRuralPercentage
									,(select sum (mo1.OwnershipPercentage) [a] from MasterOwnership mo1
											inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
											left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
											left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
											left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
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
											inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
											left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
											left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
											where lo1.MasterSupplierID=msi.MasterSupplierIdentificationID
											and mo1.IsOwner=1
											AND MDD.EventCode IN ('GENDER_FEMALE')
											and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED'))
											BlackWomanPercentage
								from MasterSupplierIdentification msi1
							where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						)OWOMANPERC



GO
