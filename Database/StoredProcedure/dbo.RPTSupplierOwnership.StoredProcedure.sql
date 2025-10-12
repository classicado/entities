USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnership]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--  [dbo].[RPTSupplierOwnership] 'MAAA0003163','D2585ADE-8980-4E7C-A0FA-C2DD3EBE9332'
 -- [dbo].[RPTSupplierOwnership] 'MAAA0003163','D2585ADE-8980-4E7C-A0FA-C2DD3EBE9332'

--select * from MasterSupplierIdentification where SupplierNumber='MAAA0003163'
--

CREATE PROCEDURE [dbo].[RPTSupplierOwnership]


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


		IF OBJECT_ID('tempdb..#SupplierOwn') IS NOT NULL
			DROP TABLE #SupplierOwn;
		IF OBJECT_ID('tempdb..#SupplierOwnPvt') IS NOT NULL
			DROP TABLE #SupplierOwnPvt;


--testing flag

DECLARE  @TempDirector   table (MasterOwnershipID INT NULL,
					RestrictedSupplier VARCHAR(800) NULL,
					RestrictionReason VARCHAR(800) NULL,
					RestrictionLastVerificationDate DATETIME NULL,
					GovernmentEmployee VARCHAR(800) NULL,	
					Department VARCHAR(800) NULL,
					LastVerificationDate DATETIME NULL)

insert into @TempDirector (MasterOwnershipID,
					RestrictedSupplier,
					RestrictionReason,
					RestrictionLastVerificationDate,
					GovernmentEmployee,	
					Department,
					LastVerificationDate)
  EXEC [RPTGetDirectorFlag] @SupplierIdentificationID

  Declare @CompaniesInvolvedIn table 
(
	MasterOwnershipID int,
	legalname varchar(8000)
)

insert into @CompaniesInvolvedIn (MasterOwnershipID, legalname)
  EXEC [RPTGetDirectorsCompanyInvolvement] @SupplierIdentificationID


---end testing flag


		-- Get Data --
		 SELECT     mo.MasterOwnershipID,
					CASE WHEN mo.[IsRegistered] = 0 THEN 'Inactive' 
						 WHEN mo.[IsRegistered] = '' THEN NULL  
						 WHEN mo.[IsRegistered] = 1 THEN 'Active' END AS [IsRegistered]
				    ,CAST((SELECT STUFF((SELECT 
						',' + Y.[Name]
					 FROM [dbo].[MasterOwnershipDirectorType] Z
					 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 and z.DirectorTypeID not in (6,8)
					 GROUP BY Y.[Name]
					 ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
				   ,mdcry.Name AS [Country]
				   ,mdit.Name AS [IDType]
				   ,mdds.Name AS [DirectorStatus]
				   ,CASE WHEN mo.[IDNumber] = '' 
						THEN NULL ELSE mo.[IDNumber] END AS [IDNumber]
				   ,CASE WHEN mo.[SAIDNumber] = '' 
						THEN NULL ELSE mo.[SAIDNumber] END AS [SAIDNumber]
				   ,CASE WHEN mo.[ForeignIDNUmber] = '' 
						THEN NULL ELSE mo.[ForeignIDNUmber] END AS [ForeignIDNUmber]
				   ,CASE WHEN mo.[ForeignPassportNumber] = '' 
						THEN NULL ELSE mo.[ForeignPassportNumber] END AS [ForeignPassportNumber]
				   ,CASE WHEN mo.[WorkPermitNumber] = '' 
						THEN NULL ELSE mo.[WorkPermitNumber] END AS [WorkPermitNumber]
				   ,CASE WHEN mo.[SACompanyRegistrationNumber] = '' OR mo.[SACompanyRegistrationNumber] is null
						THEN NULL ELSE mo.[SACompanyRegistrationNumber] END AS [SACompanyRegistrationNumber]
				   ,CASE WHEN mo.[SATrustNumber] = '' OR mo.[SATrustNumber] is null
						THEN NULL ELSE mo.[SATrustNumber] END AS [SATrustNumber]
				   ,CASE WHEN mo.[NonProfitOrganisationNumber] = '' OR mo.[NonProfitOrganisationNumber] is null
						THEN NULL ELSE mo.[NonProfitOrganisationNumber] END AS [NonProfitOrganisationNumber]
				   ,CASE WHEN mo.[Name] = '' 
						THEN NULL ELSE mo.[Name] END AS [Name]
				   ,CASE WHEN mo.[Surname] = '' 
						THEN NULL ELSE mo.[Surname] END AS [Surname]
				   ,CASE WHEN mo.[AppointmentDate] = '' 
						THEN NULL ELSE convert(varchar,mo.[AppointmentDate],113) END AS [AppointmentDate]
				   ,CASE WHEN mo.[IsActive] = 0 THEN 'No'  
						 WHEN mo.[IsActive] = '' THEN NULL   
						 WHEN mo.[IsActive] = 1 THEN 'Yes' END AS [IsActive]
				   ,cdc.Email AS CreatedUser
				   ,convert(varchar,mo.CreatedDate,113) AS CreatedDate
				   ,cde.Email AS EditUser
				   ,convert(varchar,mo.EditDate,113) AS EditDate
					,tsi.RestrictedSupplier,
	                 (SELECT top 1  convert(varchar(200), isnull(a.Name, ''))  
					 from MDSupplierRestrictionRejectionReason a
					inner join SupplierRestriction b on b.MDSupplierRestrictionRejectionReasonID = a.MDSupplierRestrictionRejectionReasonID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where tsi.RestrictedSupplier = 'Yes'
					AND b.SupplierNumber = msi.[SupplierNumber]
					ORDER BY b.CreatedDate ASC) AS RestrictionReason
					,
					(SELECT top 1  convert(varchar(200), isnull(a.Name, ''))
					 from MDSupplierRestrictionType a
					inner join SupplierRestriction b on b.MDSupplierRestrictionTypeID = a.MDSupplierRestrictionTypeID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where tsi.RestrictedSupplier = 'Yes'
					AND b.SupplierNumber = msi.SupplierNumber
					ORDER BY b.CreatedDate ASC) AS RestrictionType
					,convert(varchar,tsi.RestrictionLastVerificationDate,113) AS RestrictionLastVerificationDate
					,tsi.GovernmentEmployee	
					,CASE WHEN tsi.Department  ='N/A' THEN NULL ELSE tsi.Department  END AS Department 
					,convert(varchar,tsi.LastVerificationDate,113) AS LastVerificationDate
					,CONVERT(VARCHAR(500),null) [VerifiedSAIDNumber]
					,CONVERT(VARCHAR(500),null)SAIDNumaberValidationDate
					,CONVERT(VARCHAR(500),null)DateOfDeath
					
					,cii.legalname As CompaniesInvolvedIn
					,(SELECT mdd.Name+', '+mds.Name
					 FROM [dbo].[MasterOwnership] mop
					 INNER JOIN MDSuburb mds  on mop.SuburbID = mds.SuburbID AND MOP.MasterOwnershipID = MO.MasterOwnershipID
					 inner join MDCity mdc on mds.CityID = mdc.CityID 
					 inner join MDMunicipality mdm on  mdc.MunicipalityID = mdm.MunicipalityID
					 inner join MDDistrict mdd on mdm.DistrictID =mdd.DistrictID)  OwnerSuburb 
					,Case when mo.IsSIImport = 1 THEN 'Yes' When  mo.IsSIImport = 0 THEN 'No' END AS  IsSIImport	
					,CASE WHEN mo.IsOwner = 1 THEN 'Yes' WHEN  mo.IsOwner =0 THEN 'No' END AS IsOwner
					,(SELECT '' --mds.IsRural
					 FROM [dbo].[MasterOwnership] mop
					 INNER JOIN MDSuburb mds  on mop.SuburbID = mds.SuburbID 
					 AND MOP.MasterOwnershipID = MO.MasterOwnershipID)  RuralArea 
					,(SELECT '' --mds.IsTownship
					 FROM [dbo].[MasterOwnership] mop
					 INNER JOIN MDSuburb mds  on mop.SuburbID = mds.SuburbID 
					 AND MOP.MasterOwnershipID = MO.MasterOwnershipID) TownshipArea 
					,CASE WHEN mo.CellphoneNumber = '' THEN NULL ELSE mo.CellphoneNumber END AS CellphoneNumber
					,CASE WHEN mo.Email	 = '' THEN NULL ELSE mo.Email END AS Email
					,CASE WHEN mo.GenderID	=1 THEN 'Male' WHEN mo.GenderID	= 2 THEN 'Female' ELSE NULL END AS Gender
					,CONVERT(VARCHAR(18),mo.OwnershipPercentage)  +'%' AS OwnershipPercentage
					,CASE WHEN mo.EthnicGroupID = 1 THEN 'Black African'
						  WHEN mo.EthnicGroupID = 2 THEN 'Indian'
						  WHEN mo.EthnicGroupID = 3 THEN 'Coloured'
						  WHEN mo.EthnicGroupID = 4 THEN 'Asian'
						  WHEN mo.EthnicGroupID = 5 THEN 'White'
						  ELSE NULL END AS EthnicGroupID
					,CONVERT(VARCHAR(500),'No') as youth   
					,CONVERT(VARCHAR(500),'No') as [disability]
					,CONVERT(VARCHAR(500),'No') as veteran
					,CASE WHEN mo.[OwnershipSource] = 'CSD' THEN 'Manual Verification Required' ELSE 'Verified by CIPC' END as OwnershipSource
					,CONVERT(VARCHAR,mo.[OwnershipLastValidationDate],113) as OwnershipLastValidationDate
			INTO #SupplierOwn
		   FROM    [dbo].[MasterOwnership]  mo  WITH (NOLOCK)
		INNER JOIN [dbo].[LinkMasterSupplierOwnership]  lmo
			   ON  mo.MasterOwnershipID= lmo.MasterOwnershipID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
								AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmo.MasterSupplierID
		 INNER JOIN [dbo].[MDCountry] mdcry  WITH (NOLOCK)
			   ON  mdcry.CountryID = mo.CountryID
		 INNER JOIN [dbo].[MDIDType] mdit  WITH (NOLOCK)
			   ON  mdit.IDTypeID = mo.IDTypeID
		 INNER JOIN [dbo].[MDDirectorStatus] mdds  WITH (NOLOCK)
			   ON  mdds.DirectorStatusID = mo.DirectorStatusID
			   AND mo.DirectorStatusID NOT IN (7,10)
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = mo.CeatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = mo.EditUserID
		LEFT JOIN @TempDirector tsi
		ON		tsi.MasterOwnershipID = mo.MasterOwnershipID
		LEFT JOIN @CompaniesInvolvedIn cii
		ON cii.MasterOwnershipID = mo.MasterOwnershipID;


		  DELETE FROM  #SupplierOwn WHERE DirectorType IS NULL

Update a
set a.[VerifiedSAIDNumber] = dod.VerifiedSAIDNumber,
a.SAIDNumaberValidationDate = dod.SAIDNumaberValidationDate,
a.DateOfDeath =dod.[DateOfDeath]
from  #SupplierOwn a
INNER JOIN (  select
					 CASE WHEN A.Value  = 1 THEN 'Yes' WHEN A.Value  = 0 THEN 'No'  ELSE NULL END AS [VerifiedSAIDNumber]
					,B.MasterOwnershipID
					,CASE WHEN a.LastValidationDate = '1900-01-01 00:00:00.000' THEN NULL 
						  ELSE CONVERT (VARCHAR,a.LastValidationDate,113)  END AS [SAIDNumaberValidationDate]
					,left(CONVERT (VARCHAR,cast(D.[Value] as datetime),113),11)  AS [DateOfDeath]
					,b.MasterSupplierID
					  from MasterSupplierFlag  A -- 
					  INNER JOIN LinkMasterSupplierOwnership B ON A.MasterSubsetID =  B.MasterOwnershipID
					  INNER JOIN MasterSupplierIdentification C ON B.MasterSupplierID = C.MasterSupplierIdentificationID
					  AND A.SupplierFlagTypeID = 3
					  AND A.SubsetID = 6
					  Left JOIN MasterSupplierFlagDetail D ON D.MasterSupplierFlagID = A.MasterSupplierFlagID) DOD
					  ON a.MasterOwnershipID = dod.MasterOwnershipID


--SELECT * FROM #SupplierOwn
update #SupplierOwn 
set EthnicGroupID = null,
OwnershipPercentage = null,
OwnerSuburb = null,
RuralArea = null,
TownshipArea = null,
Youth = null,
Disability =null,
Veteran = null,
Gender = null
where [IsOwner] = 'No'



update a set a. youth = 'Yes'  from #SupplierOwn a 
inner join LinkMasterOwnershipDemographics d on d.MasterOwnershipID = a.MasterOwnershipID
INNER JOIN MDDEMOGRAPHICS B ON B.DEMOGRAPHICSID = d.DemographicsID and d.DemographicsID = 1
AND a.IsOwner = 'Yes'

update a set a. disability = 'Yes'  from #SupplierOwn a 
inner join LinkMasterOwnershipDemographics d on d.MasterOwnershipID = a.MasterOwnershipID
INNER JOIN MDDEMOGRAPHICS B ON B.DEMOGRAPHICSID = d.DemographicsID and d.DemographicsID = 2
AND a.IsOwner = 'Yes'

update a set a. veteran = 'Yes'  from #SupplierOwn a 
inner join LinkMasterOwnershipDemographics d on d.MasterOwnershipID = a.MasterOwnershipID
INNER JOIN MDDEMOGRAPHICS B ON B.DEMOGRAPHICSID = d.DemographicsID and d.DemographicsID = 3
AND a.IsOwner = 'Yes'

		-- Pivot Data --
		SELECT   
		  [MasterOwnershipID], TempPivot.Property, TempPivot.Value 
		  INTO #SupplierOwnPvt
		FROM   
		  (SELECT   [MasterOwnershipID],
					--CONVERT(SQL_VARIANT,[IsActive]) AS [Status],
					CONVERT(SQL_VARIANT,[DirectorType]) AS [Director type],
					CONVERT(SQL_VARIANT,[Country]) AS [Country],
					CONVERT(SQL_VARIANT,[Name]) AS [Name(s)],
					CONVERT(SQL_VARIANT,[Surname]) AS [Surname] ,
					CONVERT(SQL_VARIANT,[IDType]) AS [Identification type] ,
					CONVERT(SQL_VARIANT,IDNumber) AS [Identification number] ,
					CONVERT(SQL_VARIANT,SAIDNumber) AS [South African identification number] ,
					CONVERT(SQL_VARIANT,SACompanyRegistrationNumber) AS [South African company/CC registration number] ,
					CONVERT(SQL_VARIANT,SATrustNumber) AS [South African Trust Number] ,
					CONVERT(SQL_VARIANT,NonProfitOrganisationNumber) AS [Non Profit Organisation Number] ,
					CONVERT(SQL_VARIANT,ForeignIDNumber) AS [Foreign identification number],
					CONVERT(SQL_VARIANT,ForeignPassportNumber) AS  [Foreign passport number],
					CONVERT(SQL_VARIANT,WorkPermitNumber) AS [Work permit],
					CONVERT(SQL_VARIANT,[DirectorStatus]) AS [Director status],
					CONVERT(SQL_VARIANT,[AppointmentDate]) AS [Appointment date] ,
					CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
					CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
					CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
					CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
					,CONVERT(SQL_VARIANT,RestrictedSupplier) AS [Restricted Director]
					,CONVERT(SQL_VARIANT,RestrictionType) AS [Restriction Type]
					,CONVERT(SQL_VARIANT,RestrictionReason) AS [Restriction Reason]
					,CONVERT(SQL_VARIANT,RestrictionLastVerificationDate) AS [Restriction Last Verification Date]
					,CONVERT(SQL_VARIANT,GovernmentEmployee) AS [Government Employee]	
					,CONVERT(SQL_VARIANT,Department) AS Department
					,CONVERT(SQL_VARIANT,LastVerificationDate) AS [Government Employee Last Verification Date]
					,CONVERT(SQL_VARIANT,CompaniesInvolvedIn) AS [Companies involved in]
					,CONVERT(SQL_VARIANT,OwnerSuburb) AS 	[Living areas of owner]
					,CONVERT(SQL_VARIANT,[IsSIImport]	) AS IsSIImport
					,CONVERT(SQL_VARIANT,[IsOwner]	) AS [Owner]
					,CONVERT(SQL_VARIANT,CellphoneNumber	) AS [Cellphone number]
					,CONVERT(SQL_VARIANT,Email	) AS [Email address]
					,CONVERT(SQL_VARIANT,Gender	) AS [Owner's gender]
					,CONVERT(SQL_VARIANT,OwnershipPercentage) AS 	[Ownership %]
					,CONVERT(SQL_VARIANT,EthnicGroupID) AS [Owner's ethnic group]
					,CONVERT(SQL_VARIANT,Youth	) AS [Owner youth]
					,CONVERT(SQL_VARIANT,Disability) AS 	[Owner person with disabilities]
					,CONVERT(SQL_VARIANT,Veteran) AS [Owner military veteran]
					,CONVERT(SQL_VARIANT,RuralArea) AS 	[Owner living in rural area]
					,CONVERT(SQL_VARIANT,TownshipArea) AS [Owner living in township]
					,CONVERT(SQL_VARIANT,VerifiedSAIDNumber) AS [SA identification number Verified]
					,CONVERT(SQL_VARIANT,SAIDNumaberValidationDate) AS [SA identification number verification date]
					,CONVERT(SQL_VARIANT,DateOfDeath) AS [Date of death]
					,CONVERT(SQL_VARIANT,OwnershipSource) AS [Ownership verification status]
					,CONVERT(SQL_VARIANT,OwnershipLastValidationDate) AS [Ownership last verification date]
		   FROM #SupplierOwn) Person
		  UNPIVOT (Value For Property In (
					[Director Type],
				[Director Status],
				[Name(s)],
				[Surname] ,
				[Country],
				[Identification Type] ,
				[Identification Number] ,
				[South African Identification Number] ,
				[South African company/CC registration number],
				[South African Trust Number],
				[Non Profit Organisation Number],
				[Foreign Identification Number],
				[Foreign Passport Number],
				[Work Permit],
				[Appointment Date] 
				,[Email address]
				,[Cellphone number]
				,[Owner]	
				,[Ownership %]
				,[Living areas of owner]	
				,[Owner's ethnic group]
				,[Owner's gender]	
				,[Owner youth]
				,[Owner person with disabilities]
				,[Owner military veteran]
				--,[Owner living in rural area]
				--,[Owner living in township]
				,[Created by]
				,[Created Date]
				,[Edit by]
				,[Edit Date]
				,[Restricted Director]
				,[Restriction Reason]
				,[Restriction Type]
				,[Restriction Last Verification Date]
				,[Government Employee]
				,Department
				,[Government Employee Last Verification Date]
				,[SA identification number Verified]
				,[SA identification number verification date]
				,[Date of death]
				,[Ownership verification status]
				,[Ownership last verification date]
				,[Companies involved in])) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterOwnershipID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterOwnershipID]) AS B,
					  [MasterOwnershipID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterOwnershipID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterOwnershipID] ORDER BY (SELECT 0)) AS SR,
										  [MasterOwnershipID],
										  Property,
										  Value
								   FROM
										  #SupplierOwnPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS (
			SELECT 
						CTE1.MasterOwnershipID,
						CTE1.B,
						CTE1.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			LEFT JOIN   CTE AS CTE2
						ON     CTE2.C = 2
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.MasterOwnershipID,
						CTE2.B,
						CTE2.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			RIGHT JOIN   CTE AS CTE2
						ON     CTE1.C = 1
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE2.C = 2
			UNION
			SELECT DISTINCT CTE.MasterOwnershipID,
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),CTEOwnType AS (
		SELECT  Sop.[MasterOwnershipID], 
				CASE WHEN CTEWITHBLANKS.B <= 10 THEN 'DIRECTOR/MEMBER ' + CAST(CTEWITHBLANKS.B AS varchar)  
				ELSE  'DIRECTOR/MEMBER ' + CAST(CTEWITHBLANKS.B AS varchar) END AS AddressType,
				'' AS Col2, 
				'' AS Col3, 
				'' AS Col4, 
				'' AS Col5, 
				'' AS Col6, 
				'' AS Col7 
		FROM #SupplierOwn Sop 
		INNER JOIN CTEWITHBLANKS 
		ON CTEWITHBLANKS.[MasterOwnershipID] = Sop.[MasterOwnershipID]
		),
		FinalCTE AS (
		SELECT DISTINCT
					CTEOwnType.[MasterOwnershipID],
					0 AS B,
					0 AS R,
					AddressType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEOwnType
		INNER JOIN CTEWITHBLANKS
				ON CTEOwnType.[MasterOwnershipID] = CTEWITHBLANKS.[MasterOwnershipID]
		UNION
		SELECT	[MasterOwnershipID],
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
		)
		SELECT
			Col1Property,
			Ba,
			Col1Val,
			Blank,
			Col2Property,
			Bi,
			Col2Val
		FROM	FinalCTE
		ORDER BY	[MasterOwnershipID],B,R


			-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#SupplierOwn') IS NOT NULL
				DROP TABLE #SupplierOwn;
			IF OBJECT_ID('tempdb..#SupplierOwnPvt') IS NOT NULL
				DROP TABLE #SupplierOwnPvt;

    END
GO
