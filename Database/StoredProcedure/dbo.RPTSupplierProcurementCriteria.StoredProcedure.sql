USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierProcurementCriteria]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierOwnership Data per supplier
--EXEC [dbo].[RPTSupplierProcurementCriteria] 'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierProcurementCriteria]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

		IF OBJECT_ID('tempdb..#DemoGraTemp') IS NOT NULL
			DROP TABLE #DemoGraTemp;

--Get data

declare @Demographics table(
id  [int] IDENTITY(1,1) NOT NULL ,
[Owner's name and surname/ Legal name] varchar(max)null,
[Owner's Identification number] varchar(max) null,
[RSA Citizen] varchar(5) null,
EthnicGroupID int null,
[Ethnic group] varchar(max) null,
Genderid int null,
[Gender] varchar(max) null,
[% share on interest] NUMERIC(18,2) null,
[Youth ]varchar(max) null,
[Disabled] varchar(max) null,
[Military] varchar(max) null,
[suburbid] int null,
[Rural address]varchar(max) null,
[Townshipaddress] varchar(max) null
)



insert into @Demographics ([Owner's name and surname/ Legal name] ,
[Owner's Identification number] ,
[RSA Citizen],
EthnicGroupID ,
[Ethnic group],
Genderid ,
[Gender] ,
[% share on interest],
[Youth ],
[Disabled],
[Military],
[suburbid],
[Rural address],
[Townshipaddress])
select mo.name +' '+mo.Surname  AS OwnerName
	   ,CASE WHEN mo.IDTypeID =1 THEN mo.SAIDNumber
			 WHEN mo.IDTypeID =2 THEN mo.ForeignIDNUmber
			 WHEN mo.IDTypeID =3 THEN mo.ForeignPassportNumber
			 WHEN mo.IDTypeID =9 THEN mo.WorkPermitNumber
			 ELSE NULL END AS [Identification]
		,CASE WHEN mo.IDTypeID =1 THEN 'Yes' ELSE 'No' END
		,mo.EthnicGroupID
		,CASE WHEN mo.IDTypeID =1 THEN mde.Name ELSE 'N/A' END AS Ethnic
		,mo.GenderID
		,mdg.Name 
		,mo.OwnershipPercentage
		,Case when lmody.DemographicsID = 1 then 'Yes' else 'No' end as [Youth]
		,Case when lmodd.DemographicsID = 2 then 'Yes' else 'No' end as [Disabled]
		,Case when lmodmv.DemographicsID = 3 then 'Yes' else 'No' end as [MilitaryVeteran]
		,mo.SuburbID
		,CASE WHEN mds.Rural = 0 THEN 'No' WHEN mds.Rural = null THEN '' WHEN mds.Rural = 1 THEN 'Yes' END AS RuralAddress
		,CASE WHEN mds.Township = 0 THEN 'No' WHEN mds.rural = null THEN '' WHEN mds.Township = 1 THEN 'Yes' END AS TownshipAddress
from MasterOwnership mo 
INNER JOIN LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID =mo.MasterOwnershipID
and  mo.isowner = 1
INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
								AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmo.MasterSupplierID
LEFT join MDSuburb mds on mds.SuburbID = mo.SuburbID
left join LinkMasterOwnershipDemographics lmody on lmody.MasterOwnershipID = mo.MasterOwnershipID and lmody.DemographicsID = 1
left join LinkMasterOwnershipDemographics lmodd on lmodd.MasterOwnershipID = mo.MasterOwnershipID  and lmodd.DemographicsID = 2
left join LinkMasterOwnershipDemographics lmodmv on lmodmv.MasterOwnershipID = mo.MasterOwnershipID  and lmodmv.DemographicsID = 3
left join [dbo].[MDEthnicGroup] mde on mde.EthnicGroupID = mo.EthnicGroupID
left join [dbo].[MDGender] mdg on mdg.GenderID = mo.GenderID



insert into @Demographics ([Owner's name and surname/ Legal name] ,
[Owner's Identification number] ,
[RSA Citizen],
EthnicGroupID ,
[Ethnic group],
Genderid ,
[Gender] ,
[% share on interest],
[Youth ],
[Disabled],
[Military],
[suburbid],
[Rural address],
[Townshipaddress])
select  monn.LegalName  AS OwnerName
	   ,'' AS [Identification]
	   ,NULL
		,NULL AS EthnicGroupID
		,'N/A' as Ethnic
		,NULL AS GenderID
		,'N/A' as gender
		,monn.SharesInterestPercentage
		,'N/A' as [Youth]
		,'N/A' as [Disabled]
		,'N/A' as [MilitaryVeteran]
		,NULL AS  SuburbID
		,'N/A'AS RuralAddress
		,'N/A' AS TownshipAddress
FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
								AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
						   AND monn.isactive =1				   
						    
				   
				    
 --==========================

 declare @QSEorEME VARCHAR(20) = (SELECT CASE WHEN  a.TotalAnnualTurnoverID = 0 THEN 'N/A'
											  ELSE c.Code  END AS QSEorEME
									FROM MasterSupplierDetail a 
									inner join MDBBBEETotalAnnualTurnover d 
									on d.TotalAnnualTurnoverID = a.TotalAnnualTurnoverID
									and a.MasterSupplierIdentificationID = @SupplierIdentificationID
									left join MDBBBEEEnterpriseType c
									on c.EnterpriseTypeID = d.TotalAnnualTurnoverID)


 declare @LevelBBBEEContributor VARCHAR(20) = (SELECT CASE WHEN  a.BBBEEStatusLevelOfContributorID is NULL THEN 'N/A' ELSE  c.name end
									FROM MasterBBBEEDetails a INNER JOIN LinkMasterSupplierBBBEEDetails b 
									on a.MasterBBBEEDetailsID = b.MasterBBBEEDetailsID
									and b.MasterSupplierIdentificationID = @SupplierIdentificationID
									left join MDBBBEEStatusLevelOfContributor c 
									on c.BBBEEStatusLevelOfContributorID = a.BBBEEStatusLevelOfContributorID)

declare @OwnedByBlackPeople numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3))
declare @OwnedByBlackPeopleYouth  numeric(18,2)= (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and [Youth ] ='Yes')
declare @OwnedByBlackPeoplewomen  numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and Genderid = 2)
declare @OwnedByBlackPeopleDisabled  numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and [Disabled] = 'Yes')
declare @OwnedByBlackPeopleMilitaryVet  numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and Military = 'Yes')
declare @OwnedByBlackPeopleRural  numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and [Rural address] = 'Yes')
declare @OwnedByBlackPeoplTownship  numeric(18,2) = (select ISNULL(sum([% share on interest]),0.00) from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3) and Townshipaddress = 'Yes')
declare @OwnedByBlackPeoplemen  numeric(18,2) = (select ISNULL(sum([% share on interest]) ,0.00)from @Demographics where [RSA Citizen] ='Yes' and  EthnicGroupID in (1,2,3)and Genderid = 1)

declare @OwnedByBlackPeopleLiving  numeric(18,2) = 	(SELECT @OwnedByBlackPeopleRural+		@OwnedByBlackPeoplTownship	)



 SELECT 1 ID, @QSEorEME AS [group Percentage], 'Enterprise type' AS Decsription
			,NULL as [People % Ownership],null as [People Ownership Types]
			,NULL  as [Gender % Ownership],null as [Gender ownership type]
			,NULL as [Living area % ownership],null as [Living area ownership]
			,NULL as [Youth % ownership],null as [Youth ownership type]
			,NULL as [Disabled persons % ownership],null as [Disabled persons ownership]
			,NULL as [Military veteran % ownership],null as [Military veteran ownership]

 union

 select 2 ID, @LevelBBBEEContributor  ,'B-BBEE status level of contributor'
			,NULL,null
			,NULL,null
			,NULL,null
			,@OwnedByBlackPeopleYouth  ,'Black youth' 
			,@OwnedByBlackPeopleDisabled,'Black people with disabilities' 
			,@OwnedByBlackPeopleMilitaryVet,'Black military veterans'

 union 
 select 3 ID, CONVERT(VARCHAR(20),@OwnedByBlackPeople)   +'%' AS BLACK, 'Owned by black people'
			,@OwnedByBlackPeople, 'Black people',@OwnedByBlackPeoplemen,'Black male'
			,NULL,null
			,100- @OwnedByBlackPeopleYouth,'Other group' 
			,100 - @OwnedByBlackPeopleDisabled,'Other group' 
			,100-  @OwnedByBlackPeopleMilitaryVet,'Other group'
 
  union
  select 4 ID, CONVERT(VARCHAR(20),@OwnedByBlackPeopleYouth ) +'%'  AS BLACK, 'Owned by black people who are youth'
			 ,(100 - @OwnedByBlackPeople), 'Other people'
			 ,100- @OwnedByBlackPeople, 'Other group'
			 ,NULL,null
			 ,NULL,NULL
			 ,NULL,NULL
			 ,NULL,NULL

   union
 select 5 ID ,CONVERT(VARCHAR(20),@OwnedByBlackPeoplewomen)   +'%'  AS BLACK, 'Owned by black people who are women'
			 ,NULL,null
			 ,@OwnedByBlackPeoplewomen, 'Black female'
			 ,NULL,null
			 ,NULL,NULL
			 ,NULL,NULL
			 ,NULL,NULL

 union
 select 6 ID,CONVERT(VARCHAR(20),@OwnedByBlackPeopleDisabled)   +'%'  AS BLACK, 'Owned by black people with disabilities'
			,NULL,null
			,NULL,null
			,NULL,null
			,NULL,NULL
			,NULL,NULL
			,NULL,NULL

  union
 select 7 ID, CONVERT(VARCHAR(20),@OwnedByBlackPeopleMilitaryVet)  +'%'  AS BLACK, 'Owned by black people who are military veteran'
			,NULL,null
			,NULL,null
			,100- @OwnedByBlackPeopleLiving,'Other areas'
			,NULL,NULL
			,NULL,NULL
			,NULL,NULL

 union
 select 8 ID,CONVERT(VARCHAR(20),@OwnedByBlackPeopleRural)  +'%'  AS BLACK, 'Owned by black people living in rural or underdeveloped areas'
			,NULL,null
			,NULL,null
			,@OwnedByBlackPeopleRural,'Black in rural areas'
			,NULL,NULL
			,NULL,NULL
			,NULL,NULL

  union 
 select 9 ID, CONVERT(VARCHAR(20),@OwnedByBlackPeoplTownship)  +'%'  AS BLACK,'Owned by black people living in townships'
			,NULL,null
			,NULL,null
			,@OwnedByBlackPeoplTownship,'Black in townships'
			,NULL,NULL
			,NULL,NULL
			,NULL,NULL
	 order by id 

    END
GO
