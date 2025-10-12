USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnershipInformation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--exec [RPTSupplierOwnershipInformation]'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnershipInformation]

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
[Type] varchar(25),
[Owner's name and surname/ Legal name] varchar(max)null,
[Owner's Identification number] varchar(max)null,
[RSA Citizen] varchar(5)null,
EthnicGroupID int null,
[Ethnic group] varchar(max)null,
Genderid int null,
[Gender] varchar(max)null,
[% share on interest] numeric(18,2) null,
[Youth ]varchar(max)null,
[Disabled] varchar(max)null,
[Military] varchar(max)null,
[suburbid] int null,
[Rural address]varchar(max)null,
[Townshipaddress] varchar(max)null
)




insert into @Demographics (
[Type],
[Owner's name and surname/ Legal name] ,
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
select 'Natural' as Type,
mo.name +' '+mo.Surname  AS OwnerName
	   ,CASE WHEN mo.IDTypeID =1 THEN mo.SAIDNumber
			 WHEN mo.IDTypeID =2 THEN mo.ForeignIDNUmber
			 WHEN mo.IDTypeID =3 THEN mo.ForeignPassportNumber
			 WHEN mo.IDTypeID =9 THEN mo.WorkPermitNumber
			 WHEN mo.IDTypeID =4 THEN mo.SACompanyRegistrationNumber
			 WHEN mo.IDTypeID =11 THEN mo.NonProfitOrganisationNumber
			 WHEN mo.IDTypeID =7 THEN mo.SATrustNumber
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
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmo.MasterSupplierID
LEFT join MDSuburb mds on mds.SuburbID = mo.SuburbID
left join LinkMasterOwnershipDemographics lmody on lmody.MasterOwnershipID = mo.MasterOwnershipID and lmody.DemographicsID = 1
left join LinkMasterOwnershipDemographics lmodd on lmodd.MasterOwnershipID = mo.MasterOwnershipID  and lmodd.DemographicsID = 2
left join LinkMasterOwnershipDemographics lmodmv on lmodmv.MasterOwnershipID = mo.MasterOwnershipID  and lmodmv.DemographicsID = 3
left join [dbo].[MDEthnicGroup] mde on mde.EthnicGroupID = mo.EthnicGroupID
left join [dbo].[MDGender] mdg on mdg.GenderID = mo.GenderID




insert into @Demographics ([Type],
[Owner's name and surname/ Legal name] ,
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
select  'Other' as Type,
monn.LegalName  AS OwnerName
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
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
						   AND monn.isactive =1

						    

insert into @Demographics ([Type],
[Owner's name and surname/ Legal name] ,
[Owner's Identification number]  ,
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
select '',
'Total' ,
'' ,
'',
'' ,
'',
'' ,
'' ,
sum([% share on interest]),
'',
'',
'',
'',
'',
''
from @Demographics

	select  [Type],
	[Owner's name and surname/ Legal name] ,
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
			[Townshipaddress]
 from @Demographics
 order by ID 


    END
GO
