USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierDemographics]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--exec [RPTExecSupplierDemographics]'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierDemographics]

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

		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;
		IF OBJECT_ID('tempdb..#DemoGraTemp') IS NOT NULL
			DROP TABLE #DemoGraTemp;

--Get data
declare @Demographics table(
id  [int] IDENTITY(1,1) NOT NULL ,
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
		,Case when lmody.DemographicsID = 1 then 'x' else '-' end as [Youth]
		,Case when lmodd.DemographicsID = 2 then 'x' else '-' end as [Disabled]
		,Case when lmodmv.DemographicsID = 3 then 'x' else '-' end as [MilitaryVeteran]
		,mo.SuburbID
		,CASE WHEN mds.CityID = 0 THEN '-' WHEN mds.CityID = null THEN '_' ELSE mds.CityID END AS RuralAddress
		,CASE WHEN mds.CityID = 0 THEN '-' WHEN mds.CityID = null THEN '-' ELSE mds.CityID END AS TownshipAddress
from MasterOwnership mo 
INNER JOIN LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID =mo.MasterOwnershipID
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
and  mo.isowner = 1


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



declare @FinalDemographics table(
[Gender] varchar(10),
[Youth] varchar(10),
[Military] varchar(10),
[Disabilities]varchar(10)
)

insert into  @FinalDemographics ([Gender],[Youth],[Military],[Disabilities])
select Case when (select sum([% share on interest])from @Demographics)> 0 THEN 'Yes' else 'No' end,
	   Case when (select count([Youth ])from @Demographics where [Youth ] = 'x') > 0 THEN 'Yes' else 'No' end,
	   Case when (select count([Military])from @Demographics where [Military] = 'x') > 0 THEN 'Yes' else 'No' end,
	   Case when (select count([Disabled])from @Demographics where [Disabled] = 'x') > 0 THEN 'Yes' else 'No' end


		-- Pivot Data --
		SELECT   
			TempPivot.Property,
			TempPivot.Value 
			INTO #SupplierIdentificationPvt
		FROM   
			(SELECT
				 CONVERT(SQL_VARIANT,[Gender]) AS [Gender demographics available?]
				,CONVERT(SQL_VARIANT,[Military])  AS [Military veteran demographics available?]
				,CONVERT(SQL_VARIANT,[Youth]) AS [Youth demographics available?]
				,CONVERT(SQL_VARIANT,[Disabilities]) AS [Disabilities demographics available?]
			FROM @FinalDemographics) Person
			UNPIVOT (Value For Property In (
				[Gender demographics available?],
				[Military veteran demographics available?],
				[Youth demographics available?],
				[Disabilities demographics available?]
					)) AS TempPivot;


		-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY C ORDER BY R) AS R,
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY R) AS C,
							 R,
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS R,
										  Property,
										  Value
								   FROM
										  #SupplierIdentificationPvt
							 ) AS A
			   ) AS B
		), FINAL AS (
		SELECT 
				0 AS C
				,0 AS R
				,'DEMOGRAPHIC INFORMATION' AS Col1Property
				,'' AS Ba
				,'' AS Col1Val
				,'' AS Blank
				,'' AS Col2Property
				,'' AS Bi
				,'' AS Col2Val

            UNION
		SELECT      CTE1.C AS C,
					CTE1.R AS R,
					CTE1.Property AS Col1Property,
					NULL AS Ba,
					CTE1.Value AS Col1Val,
					NULL AS Blank,
					CTE2.Property  AS Col2Property,
					NULL AS Bi,
					CTE2.Value  AS Col2Val
		FROM        CTE AS CTE1
		LEFT JOIN   CTE AS CTE2
					ON     CTE2.C = 2
					AND    CTE2.R = CTE1.R
		WHERE       CTE1.C = 1)
				
		SELECT	Col1Property
				,Ba
				,Col1Val
				,Blank
				,Col2Property
				,Bi
				,Col2Val
		  FROM   FINAL

		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;
		IF OBJECT_ID('tempdb..#DemoGraTemp') IS NOT NULL
			DROP TABLE #DemoGraTemp;
    END
GO
