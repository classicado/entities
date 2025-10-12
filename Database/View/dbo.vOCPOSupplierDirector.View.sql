USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierDirector]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier director incl owner 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierDirector]
AS
	
	SELECT
                           msi.MasterSupplierIdentificationID
						   ,msi.SupplierNumber
						   ,mo.MasterOwnershipID [DirectorID]
                           ,mo.[Name]
                           ,mo.[Surname]
                           ,mo.[AppointmentDate]
                           ,CASE WHEN mo.[IsActive]= 1 THEN 'true' WHEN mo.[IsActive] = 0 THEN 'false' END AS [IsActive]
                           ,mdco.Code  as CountryTypeCode
                           ,mddt.Code  as IDTypeCode
                           ,mds.code as DirectorStatusTypeCode
                           ,mo.[SAIDNumber]
                           ,mo.[ForeignIDNumber]
                           ,mo.[ForeignPassportNumber]
                           ,mo.[WorkPermitNumber]
                           ,mo.LastValidationDate  [LastVerificationDate]
							,(
								SELECT SUBSTRING((
													select '; ' + mdtp.Code AS [text()] 
													from MasterOwnershipDirectorType mosdt 
																	INNER JOIN  [dbo].[MDDirectorType] mdtp
																	ON mosdt.DirectorTypeID = mdtp.DirectorTypeID
																	where mosdt.MasterOwnershipID = mo.MasterOwnershipID
																	FOR XML PATH('')) , 3, 8000)
							) DirectorTypeCodes
							,CASE WHEN mo.IsOwner= 1 THEN 'true' WHEN mo.IsOwner = 0 THEN 'false' END AS IsOwner -- v2 2017-01-14
						   ,mo.CellphoneNumber
						   ,mo.Email
						   ,mdg.Code [GenderCode]
						   ,mde.Code [EthnicGroupCode]
						   ,mo.OwnershipPercentage
						   ,mdsub.Code [SuburbCode]
							--,
							--(
							--	SELECT SUBSTRING((
							--						select '; ' + mdd.Code AS [text()] 
							--						from LinkMasterOwnershipDemographics ld 
							--						inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
							--						WHERE ld.MasterOwnershipID=mo.MasterOwnershipID
							--										FOR XML PATH(''))
							--										, 3, 8000)
							--) OwnershipDemographicCodes
						   --,GOVEMPFLAG.MasterSupplierFlagID
						   --,GOVEMPFLAG.SupplierFlagType
						   --,GOVEMPFLAG.SupplierFlagDescription
						   --,GOVEMPFLAG.SupplierFlagValue
						   --,GOVEMPFLAG.SupplierFlagDetail
						   --,GOVEMPFLAG.SupplierFlagLastVerificationDate
                           ,'FuturePlaceHolder' [Field1] 
 						   ,'FuturePlaceHolder' [Field2]
						   ,'FuturePlaceHolder' [Field3]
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
						select 
							msf.MasterSupplierFlagID
							,mdsf.Name [SupplierFlagType]
							,mdsf.Description [SupplierFlagDescription]
							,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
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
							and msi.IsActive=1
							and msf.IsActive=1
							and msi.[SupplierNumber] IS NOT NULL
							--and mo.IDTypeID=1
					 )GOVEMPFLAG

GO
