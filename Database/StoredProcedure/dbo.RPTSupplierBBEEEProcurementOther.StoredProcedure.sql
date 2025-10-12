USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierBBEEEProcurementOther]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		ELSABE
-- Create date: 
-- Description:	Get Supplier BBEEE DETAILS 
-- =======================================================================

CREATE   PROCEDURE [dbo].[RPTSupplierBBEEEProcurementOther] --[dbo].[RPTSupplierBBEEEProcurementOther]  'MAAA0000947','9B6C9A99-64D4-4045-86DD-1552BA3DE0B5'
---[dbo].[RPTSupplierBBEEEProcurementOther] 'MAAA0000922','D504967F-6070-467F-B8BC-88E39DDCB2DC'
@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		declare @supplierId int = (select top 1 MasterSupplierIdentificationID
								from MasterSupplierIdentification 
								where SupplierNumber = @SupplierNumber)


		declare @OtherFormsOfOwnership_OOS_Count int = 0
		declare @OtherFormsOfOwnership_Non_OOS_Count int = 0



		--		 SELECT     monn.MasterOwnershipNonNaturalID
		--			,monn.LegalName
		--			,CASE WHEN monn.SupplierNumber = '' THEN NULL ELSE monn.SupplierNumber END AS SupplierNumber
		--		   ,CASE WHEN monn.[IsActive] = 0 THEN 'InActive'  
		--				 WHEN monn.[IsActive] = '' THEN NULL   
		--				 WHEN monn.[IsActive] = 1 THEN 'Active' END AS [IsActive]
		--		   ,cdc.Email AS CreatedUser
		--		   ,convert(varchar,monn.CreatedDate,113) AS CreatedDate
		--		   ,cde.Email AS EditUser
		--		   ,convert(varchar,monn.EditDate,113) AS EditDate
		--		   ,CONVERT(VARCHAR(18),monn.SharesInterestPercentage)  +'%' AS SharesInterestPercentage 
		--   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		--INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
		--	   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		--INNER JOIN (SELECT
		--						[MasterSupplierIdentificationID]
		--					FROM
		--						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
		--					WHERE
		--						MasterSupplierIdentificationID = @supplierId
		--				   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		-- INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
		--		ON   cdc.UserID = monn.CreatedUserID
		-- INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
		--		ON   cde.UserID = monn.EditUserID
	 --    INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = lmonn.[MasterSupplierIdentificationID]
		--				where  monn.[IsActive] = 1
		--and B.SupplierClassificationID in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 



        SELECT @OtherFormsOfOwnership_OOS_Count = count(B.[MasterSupplierIdentificationID])
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @supplierId
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
	     INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = lmonn.[MasterSupplierIdentificationID]
						where  monn.[IsActive] = 1
		and B.SupplierClassificationID in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 
  
   --     FROM
			--[dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
			--INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			--INNER JOIN [dbo].MDBBBEETotalAnnualTurnover C WITH (NOLOCK) ON ISNULL(B.[TotalAnnualTurnoverID],0) = C.TotalAnnualTurnoverID 
   --     WHERE
   --         A.[MasterSupplierIdentificationID] = @supplierId
			--and B.SupplierClassificationID in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 

        SELECT @OtherFormsOfOwnership_Non_OOS_Count = count(B.[MasterSupplierIdentificationID])
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @supplierId
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
	     INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = lmonn.[MasterSupplierIdentificationID]
						where  monn.[IsActive] = 1
         and B.SupplierClassificationID not in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 

   --     FROM
			--[dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
			--INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			--INNER JOIN [dbo].MDBBBEETotalAnnualTurnover C WITH (NOLOCK) ON ISNULL(B.[TotalAnnualTurnoverID],0) = C.TotalAnnualTurnoverID 
   --     WHERE
   --         A.[MasterSupplierIdentificationID] = @supplierId
			--and B.SupplierClassificationID not in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 

	select distinct OwnershipPercentage, mo1.MasterOwnershipID INTO #TempTableForeign from MasterOwnership mo1
	inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
	left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
	left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
	left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
	left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
	where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
	and MSI.SupplierNumber = @SupplierNumber
	and mo1.IsOwner=1
	and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))

	select distinct  mo1.OwnershipPercentage, mo1.MasterOwnershipID INTO #TempTableWomanOwnership from MasterOwnership mo1
	inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
	inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
	inner join MDGender MDG on MDG.GenderID = MO.GenderID
	left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
	left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
	--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
	left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
	where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
	and MSI.SupplierNumber = @SupplierNumber
	and mo1.IsOwner=1
	and MDG.EventCode = 'GENDER_FEMALE'
	and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
	and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009')) 


	select distinct  mo1.OwnershipPercentage, mo1.MasterOwnershipID INTO #TempTableBlackOwnership from MasterOwnership mo1
	inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
	left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
	left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
	--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
	left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
	where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
	and MSI.SupplierNumber = @SupplierNumber
	and mo1.IsOwner=1
	and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
	and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
		
 
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber


--select * from mastersupplieridentification where SupplierNumber = 'maaa0000461'
if	@OtherFormsOfOwnership_OOS_Count > 0  
begin

;WITH CTE AS ( 
	select * from (

SELECT 
--TOP 1 
   msi.SupplierNumber mastersuppliernumber
   ,msi.MasterSupplierIdentificationID
  ,(SELECT DISTINCT MDBECT.NAME
  FROM MDBBBEECertificateType MDBECT,MasterBBBEEDetails TED ,MasterSupplierIdentification msi, MasterSupplierDetail msd, LinkMasterSupplierBBBEEDetails lmbed 
WHERE TED.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
AND msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND MDBECT.Code = TED.CertificateTypeID
AND MSI.SupplierNumber = @SupplierNumber) AS [CertificateType]
   ,Case when mbed.[CertificateSignByName] = '' THEN NULL ELSE mbed.[CertificateSignByName]   END AS [CertificateSignByName]
   ,mbed.CertificateIssueExpiryDate
	,Case when mbed.[VerificationRegulatorName] = '' THEN NULL ELSE mbed.[VerificationRegulatorName]  END AS [VerificationRegulatorName]
  ,Case when mbed.[VerificationRegulatorFirmName] = '' THEN NULL ELSE mbed.[VerificationRegulatorFirmName]  END AS  [VerificationRegulatorFirmName]
, mbed.[CertificateTypeID]
, MSI.MasterSupplierIdentificationID masterID
, convert(varchar(15),ISNULL((select sum (OwnershipPercentage)  from #TempTableBlackOwnership),'0')) + '%' as [BlackOwnership]
, convert(varchar(15),isnull((select sum (OwnershipPercentage)  from #TempTableWomanOwnership),'0')) + '%' as [BlackWomanOwnership]
, mbed.MasterBBBEEDetailsID

, convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackDisabled

,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackLivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select distinct IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as BlackLivingInTownships
,convert(varchar(15), ISNULL((select sum  (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%' as BlackMilitaryVeterans
, convert(varchar(15),mbed.BlackUnemployed) + '%' as BlackUnemployed
, convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber 
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_YOUTH')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),0)) + '%' as BlackYouth,
 convert(varchar(15), isnull((select sum(isnull(OwnershipPercentage,0)) from #TempTableForeign),0)) + '%' as ForeignOwershipPer,

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%' as 'OwnedByPeople',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
inner join MDGender MDG on MDG.GenderID = MO.GenderID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and MDG.EventCode = 'GENDER_FEMALE'
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%'  as 'OwnedByWoman',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_YOUTH')),'0')) + '%' as 'OwnedByYouth',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')),'0')) + '%' as 'OwnedByDisabled',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))),'0')) + '%' as 'MilitaryVeterans',

convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as LivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select distinct IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as LivingInTownships
,
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')),'0')) + '%' as 'BlackRuralOrTownship'
,
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')),'0')) + '%' as 'RuralOrTownship'


, mbed.Editdate
, mdvebr.Name as [B-BBEE Verification Regulator]
	, c.Name AS StatusLevelOfContributor
	, e.code as EnterpriseType
	,mbed.CertificateSignDate
	,mbed.SwornAffidavitExpiryDate
	, s.name as status 
	, s.BBBEEStatusID

	
					

FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
LEFT JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
LEFT JOIN (SELECT 
                        [MasterSupplierIdentificationID], SupplierNumber
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                   WHERE 
				
				   MASTERSUPPLIERIDENTIFICATIONID = @SupplierIdentificationID
				 --  and  SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
				    
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
				   left join mastersupplierdetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
LEFT JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
LEFT JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID

LEFT JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)

	ON mdbesc.SectorCharterID= mbed.SectorCharterID
	LEFT JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
	LEFT join MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
	left join MDBBBEETurnoverThreshold t on t.SectorCharterID = mdbesc.SectorCharterID
	left join MDBBBEEEnterpriseType e on e.EnterpriseTypeID = t.EnterpriseTypeID
	left join MDBBBEEStatus s on s.BBBEEStatusID = mbed.BBBEEStatusID


	where  msi.SupplierNumber <> '' 
	)x



	outer apply ( 

			 SELECT top 1 'other' as type,   monn.MasterOwnershipNonNaturalID
			         ,msi.MasterSupplierIdentificationID as id
					,monn.LegalName as otherLegalname
					,CASE WHEN monn.SupplierNumber = '' THEN NULL ELSE monn.SupplierNumber END AS  otherSupplierNR
				   ,CASE WHEN monn.[IsActive] = 0 THEN 'InActive'  
						 WHEN monn.[IsActive] = '' THEN NULL   
						 WHEN monn.[IsActive] = 1 THEN 'Active' END AS [otherIsActive]
				   ,cdc.Email AS otherCreatedUser
				   ,convert(varchar,monn.CreatedDate,113) AS otherCreatedDate
				   ,cde.Email AS otherEditUser
				   ,convert(varchar,monn.EditDate,113)  as OtherEditdate
				   ,CONVERT(VARCHAR(18),monn.SharesInterestPercentage)  +'%' AS SharesInterestPercentage 
		      
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
				
				where msi.MasterSupplierIdentificationID = @SupplierIdentificationID and monn.[IsActive] <> 0
	) a 
--where a.id= x.MasterSupplierIdentificationID


)

select * ,@OtherFormsOfOwnership_OOS_Count as OtherFormsOfOwnership_OOS_Count ,@OtherFormsOfOwnership_Non_OOS_Count as OtherFormsOfOwnership_Non_OOS_Count from cte 
end
else if @OtherFormsOfOwnership_Non_OOS_Count > 0
begin

;WITH CTE AS ( 
	select * from (

SELECT 
--TOP 1 
   msi.SupplierNumber mastersuppliernumber
   ,msi.MasterSupplierIdentificationID
  ,(SELECT DISTINCT MDBECT.NAME
  FROM MDBBBEECertificateType MDBECT,MasterBBBEEDetails TED ,MasterSupplierIdentification msi, MasterSupplierDetail msd, LinkMasterSupplierBBBEEDetails lmbed 
WHERE TED.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
AND msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND MDBECT.Code = TED.CertificateTypeID
AND MSI.SupplierNumber = @SupplierNumber) AS [CertificateType]
   ,Case when mbed.[CertificateSignByName] = '' THEN NULL ELSE mbed.[CertificateSignByName]   END AS [CertificateSignByName]
   ,mbed.CertificateIssueExpiryDate
	,Case when mbed.[VerificationRegulatorName] = '' THEN NULL ELSE mbed.[VerificationRegulatorName]  END AS [VerificationRegulatorName]
  ,Case when mbed.[VerificationRegulatorFirmName] = '' THEN NULL ELSE mbed.[VerificationRegulatorFirmName]  END AS  [VerificationRegulatorFirmName]
, mbed.[CertificateTypeID]
, MSI.MasterSupplierIdentificationID masterID
, convert(varchar(15), ISNULL(mbed.[BlackOwnership],0))  + '%' as BlackOwnership
,convert(varchar(15), ISNULL(mbed.[BlackWomanOwnership],0))  + '%' as BlackWomanOwnership
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackDisabled
, mbed.MasterBBBEEDetailsID

,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackLivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as BlackLivingInTownships
,convert(varchar(15), isnull(mbed.BlackMilitaryVeterans,0)) + '%' as BlackMilitaryVeterans
, convert(varchar(15),mbed.BlackUnemployed) + '%' as BlackUnemployed
,convert(varchar(15), isnull(mbed.BlackYouth,0)) + '%' as BlackYouth,
 convert(varchar(15), isnull((select sum(isnull(OwnershipPercentage,0)) from #TempTableForeign),0)) + '%' as ForeignOwershipPer 
 ,
  convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%' as 'OwnedByPeople',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
inner join MDGender MDG on MDG.GenderID = MO.GenderID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and MDG.EventCode = 'GENDER_FEMALE'
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%'  as 'OwnedByWoman',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_YOUTH')),'0')) + '%' as 'OwnedByYouth',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')),'0')) + '%' as 'OwnedByDisabled',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))),'0')) + '%' as 'MilitaryVeterans',

----\\\\\New code from above starts here implimenting the new fields which were missing.....\\\\\

convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as LivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select distinct IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as LivingInTownships
,
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')),'0')) + '%' as 'RuralOrTownship'
,
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')),'0')) + '%' as 'BlackRuralOrTownship'
, mbed.Editdate
, mdvebr.Name as [B-BBEE Verification Regulator]
	, c.Name AS StatusLevelOfContributor
	, e.code as EnterpriseType
	,mbed.CertificateSignDate
	,mbed.SwornAffidavitExpiryDate
	, s.name as status 
	, s.BBBEEStatusID

	
					

FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
LEFT JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
LEFT JOIN (SELECT 
                        [MasterSupplierIdentificationID], SupplierNumber
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                   WHERE 
				
				   MASTERSUPPLIERIDENTIFICATIONID = @SupplierIdentificationID
				 --  and  SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
				    
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
				   left join [dbo].[MasterSupplierDetail] msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
LEFT JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
LEFT JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID

LEFT JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)

	ON mdbesc.SectorCharterID= mbed.SectorCharterID
	LEFT JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
	LEFT join MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
	left join MDBBBEETurnoverThreshold t on t.SectorCharterID = mdbesc.SectorCharterID
	left join MDBBBEEEnterpriseType e on e.EnterpriseTypeID = t.EnterpriseTypeID
	left join MDBBBEEStatus s on s.BBBEEStatusID = mbed.BBBEEStatusID


	where  msi.SupplierNumber <> '' 
	)x



	outer apply ( 

			 SELECT top 1 'other' as type,   monn.MasterOwnershipNonNaturalID
			         ,msi.MasterSupplierIdentificationID as id
					,monn.LegalName as otherLegalname
					,CASE WHEN monn.SupplierNumber = '' THEN NULL ELSE monn.SupplierNumber END AS  otherSupplierNR
				   ,CASE WHEN monn.[IsActive] = 0 THEN 'InActive'  
						 WHEN monn.[IsActive] = '' THEN NULL   
						 WHEN monn.[IsActive] = 1 THEN 'Active' END AS [otherIsActive]
				   ,cdc.Email AS otherCreatedUser
				   ,convert(varchar,monn.CreatedDate,113) AS otherCreatedDate
				   ,cde.Email AS otherEditUser
				   ,convert(varchar,monn.EditDate,113)  as OtherEditdate
				   ,CONVERT(VARCHAR(18),monn.SharesInterestPercentage)  +'%' AS SharesInterestPercentage 
		      
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
				
				where msi.MasterSupplierIdentificationID = @SupplierIdentificationID and monn.[IsActive] <> 0
	) a 
--where a.id= x.MasterSupplierIdentificationID


)

select  * ,@OtherFormsOfOwnership_OOS_Count as OtherFormsOfOwnership_OOS_Count ,@OtherFormsOfOwnership_Non_OOS_Count as OtherFormsOfOwnership_Non_OOS_Count  
from cte 
--where [status] = 'Active'



end
else
begin

;WITH CTE AS ( 
	select * from (

SELECT DISTINCT
--TOP 1 
   msi.SupplierNumber mastersuppliernumber
   ,msi.MasterSupplierIdentificationID
  ,(SELECT DISTINCT MDBECT.NAME
  FROM MDBBBEECertificateType MDBECT,MasterBBBEEDetails TED ,MasterSupplierIdentification msi, MasterSupplierDetail msd, LinkMasterSupplierBBBEEDetails lmbed 
WHERE TED.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
AND msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND MDBECT.CertificateTypeID = TED.CertificateTypeID
AND MSI.SupplierNumber = @SupplierNumber) AS [CertificateType] 
   ,Case when mbed.[CertificateSignByName] = '' THEN NULL ELSE mbed.[CertificateSignByName]   END AS [CertificateSignByName]
   ,mbed.CertificateIssueExpiryDate
	,Case when mbed.[VerificationRegulatorName] = '' THEN NULL ELSE mbed.[VerificationRegulatorName]  END AS [VerificationRegulatorName]
  ,Case when mbed.[VerificationRegulatorFirmName] = '' THEN NULL ELSE mbed.[VerificationRegulatorFirmName]  END AS  [VerificationRegulatorFirmName]
, mbed.[CertificateTypeID]
, MSI.MasterSupplierIdentificationID masterID
, convert(varchar(15),ISNULL((select sum (OwnershipPercentage)  from #TempTableBlackOwnership),'0')) + '%' as [BlackOwnership]
, convert(varchar(15),isnull((select sum (OwnershipPercentage)  from #TempTableWomanOwnership),'0')) + '%' as [BlackWomanOwnership]
, mbed.MasterBBBEEDetailsID

, convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackDisabled

,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as BlackLivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select DISTINCT IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as BlackLivingInTownships
,convert(varchar(15), ISNULL((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%' as BlackMilitaryVeterans
, '0.00%' as BlackUnemployed
, convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
AND MDD.EventCode IN ('DEM_YOUTH')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),0)) + '%' as BlackYouth,
 convert(varchar(15), isnull((select sum(isnull(OwnershipPercentage,0)) from #TempTableForeign),0)) + '%' as ForeignOwershipPer,
 
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%' as 'OwnedByPeople',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MasterOwnership MO on MO.MasterOwnershipID = lo1.MasterOwnershipID
inner join MDGender MDG on MDG.GenderID = MO.GenderID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and MDG.EventCode = 'GENDER_FEMALE'
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
),'0')) + '%'  as 'OwnedByWoman',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_YOUTH')),'0')) + '%' as 'OwnedByYouth',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
left join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))
AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')),'0')) + '%' as 'OwnedByDisabled',

 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage) from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
and mo1.IDTypeID in (select IDTypeID from MDIDType where Code in ('001'))),'0')) + '%' as 'MilitaryVeterans',

----\\\\\New code from above starts here implimenting the new fields which were missing.....\\\\\

convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Rural = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select IDTypeID from MDIDType where Code in ('005','002','003','008','009'))
),'0')) + '%' as LivingInRuralAreas
,convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb sub on sub.SuburbID = mo1.SuburbID
inner join Linkmastersupplieraddress li on li.MasterSupplierID = msi.MasterSupplierIdentificationID
inner join MasterAddress a on a.MasterAddressID = li.MasterAddressID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and sub.Township = 1
and a.IsPreferred =1
and mo1.IDTypeID = 1
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')
and mo1.IDTypeID not in (select distinct IDTypeID from MDIDType where Code in ('005','002','003','008','009'))),'0')) + '%'  as LivingInTownships
,
 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED','ETHNIC_WHITE','ETHNIC_ASIAN')),'0')) + '%' as 'RuralOrTownship'
,

	---\\\Code from above ends here.....\\\\\\




 convert(varchar(15), isnull((select sum (mo1.OwnershipPercentage)  from MasterOwnership mo1
inner join LinkMasterSupplierOwnership lo1 on lo1.MasterOwnershipID=mo1.MasterOwnershipID
--inner join LinkMasterOwnershipDemographics lod1 on lod1.MasterOwnershipID=mo1.MasterOwnershipID
left join MDEthnicGroup mde on mde.EthnicGroupID=mo1.EthnicGroupID
--left JOIN MDDemographics MDD ON MDD.DemographicsID=lod1.DemographicsID
left join MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = lo1.MasterSupplierID
inner join MDSuburb mds on mds.SuburbID = mo1.SuburbID
where lo1.MasterSupplierID=MSI.MasterSupplierIdentificationID 
and MSI.SupplierNumber = @SupplierNumber
and mo1.IsOwner=1
and mo1.IsActive = 1
and mo1.IDTypeID = 1
and (mds.Rural = 1 or mds.Township = 1)
and mo1.DirectorStatusID = (select top 1 DirectorStatusID from MDDirectorStatus where Code = 'A')
and mde.EventCode in ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')),'0')) + '%' as 'BlackRuralOrTownship'

, mbed.Editdate
, mdvebr.Name as [B-BBEE Verification Regulator]
	, c.Name AS StatusLevelOfContributor
	, e.code as EnterpriseType
	,mbed.CertificateSignDate
	,mbed.SwornAffidavitExpiryDate
	, s.name as status 
	, s.BBBEEStatusID

	
 
					

FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
LEFT JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
LEFT JOIN (SELECT 
                        [MasterSupplierIdentificationID], SupplierNumber
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                   WHERE 
				
				   MASTERSUPPLIERIDENTIFICATIONID = @SupplierIdentificationID
	   
				 --  and  SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
				    
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
				   left join mastersupplierdetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
LEFT JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
LEFT JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID

LEFT JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)

	ON mdbesc.SectorCharterID= mbed.SectorCharterID
	LEFT JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
	LEFT join MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
	left join MDBBBEETurnoverThreshold t on t.SectorCharterID = mdbesc.SectorCharterID
	left join MDBBBEEEnterpriseType e on e.EnterpriseTypeID = t.EnterpriseTypeID
	left join MDBBBEEStatus s on s.BBBEEStatusID = mbed.BBBEEStatusID


	where  msi.SupplierNumber <> '' 
	)x



	outer apply ( 

			 SELECT top 1 'other' as type,   monn.MasterOwnershipNonNaturalID
			         ,msi.MasterSupplierIdentificationID as id
					,monn.LegalName as otherLegalname
					,CASE WHEN monn.SupplierNumber = '' THEN NULL ELSE monn.SupplierNumber END AS  otherSupplierNR
				   ,CASE WHEN monn.[IsActive] = 0 THEN 'InActive'  
						 WHEN monn.[IsActive] = '' THEN NULL   
						 WHEN monn.[IsActive] = 1 THEN 'Active' END AS [otherIsActive]
				   ,cdc.Email AS otherCreatedUser
				   ,convert(varchar,monn.CreatedDate,113) AS otherCreatedDate
				   ,cde.Email AS otherEditUser
				   ,convert(varchar,monn.EditDate,113)  as OtherEditdate
				   ,CONVERT(VARCHAR(18),monn.SharesInterestPercentage)  +'%' AS SharesInterestPercentage 
		      
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
				
				where msi.MasterSupplierIdentificationID = @SupplierIdentificationID and monn.[IsActive] <> 0
	) a 
--where a.id= x.MasterSupplierIdentificationID


)

select  * ,@OtherFormsOfOwnership_OOS_Count as OtherFormsOfOwnership_OOS_Count ,@OtherFormsOfOwnership_Non_OOS_Count as OtherFormsOfOwnership_Non_OOS_Count  from cte 

end


end
GO
