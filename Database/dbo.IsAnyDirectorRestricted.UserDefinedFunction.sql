USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[IsAnyDirectorRestricted]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION  [dbo].[IsAnyDirectorRestricted](@SupplierNumber VARCHAR(50)) --SELECT [dbo].[IsAnyDirectorRestricted]('MAAA0000698')
RETURNS bit
AS
    BEGIN
				
	            Declare @isAnyDirectorRestricted bit = cast(0 as bit);
				declare @SupplierRegistrationSecurityNumber varchar(50);

						-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID],
			@SupplierRegistrationSecurityNumber = SupplierRegistrationSecurityNumber
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;



--testing flag

DECLARE  @TempDirectorA   table (MasterOwnershipID INT NULL,
					RestrictedSupplier VARCHAR(800) NULL,
					RestrictionReason VARCHAR(800) NULL,
					RestrictionLastVerificationDate DATETIME NULL,
					GovernmentEmployee VARCHAR(800) NULL,	
					Department VARCHAR(800) NULL,
					LastVerificationDate DATETIME NULL)


--insert into @TempDirectorA (MasterOwnershipID,
--					RestrictedSupplier,
--					RestrictionReason,
--					RestrictionLastVerificationDate,
--					GovernmentEmployee,	
--					Department,
--					LastVerificationDate)
--  EXEC [RPTGetDirectorFlag] @SupplierIdentificationID


--------------------------------Get director flag-------------------------

				DECLARE  @TempDirector   table (MasterOwnershipID INT NULL,
									RestrictedSupplier VARCHAR(800) NULL,
									RestrictionReason VARCHAR(800) NULL,
									RestrictionLastVerificationDate DATETIME NULL,
									GovernmentEmployee VARCHAR(800) NULL,	
									Department VARCHAR(800) NULL,
									LastVerificationDate DATETIME NULL)

				DECLARE  @DirectorsSI   table (ID INT IDENTITY(1,1),
											   MasterSupplierIdentificationID INT NOT NULL,
											   MasterOwnershipID INT NOT NULL)

				DECLARE  @DirectorDPSAFlagT   table (
									DPSAMasterOwnershipID INT NULL,
									DPSASupplierFlagType VARCHAR(800) NULL,
									SupplierFlagDescription VARCHAR(800) NULL,
									GovernmentEmployee VARCHAR(800) NULL,
									LastVerificationDate datetime NULL,
									Department VARCHAR(800) NULL)

				DECLARE  @DirectorRestrictionFlagT   table (
									IdentificationNumber VARCHAR(800) NULL,
									RestrictedMasterOwnershipID int NULL,
									RestrictedSupplierFlagType VARCHAR(800) NULL,
									SupplierFlagDescription VARCHAR(800) NULL,
									RestrictedSupplier VARCHAR(800) NULL,
									RestrictionLastVerificationDate datetime null,
									RestrictionReason VARCHAR(800) NULL)


				INSERT INTO @DirectorsSI (MasterSupplierIdentificationID,MasterOwnershipID)
				select a.MasterSupplierIdentificationID,lmso.MasterOwnershipID
				from MasterSupplierIdentification a
				inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = a.MasterSupplierIdentificationID
				and a.MasterSupplierIdentificationID = @SupplierIdentificationID
				INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID = lmso.MasterOwnershipID and mo.IsActive = 1
				INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = mo.[DirectorStatusID]
															AND D.[Name] <> 'Removed'
	
			


DECLARE @MinID INT = 1
DECLARE @MaxID INT = (SELECT MAX(ID) FROM @DirectorsSI )

WHILE (@MinID < @MaxID+1)
BEGIN
 BEGIN
	
		--PRINT  @MinID
			DECLARE @MasterOwnershipID INT = (select MasterOwnershipID from @DirectorsSI where id = @MinID)


			INSERT INTO	@DirectorRestrictionFlagT
			SELECT  distinct mdrs.IdentificationNumber, 
			    @MasterOwnershipID as RestrictedMasterOwnershipID,
				mdsf.name AS RestrictedSupplierFlagType,
				mdsf.[Description] AS SupplierFlagDescription,
				CASE WHEN msf.Value = 1 THEN 'Yes' 
				WHEN msf.Value = 0 THEN 'No' END AS RestrictedSupplier
				,msf.LastValidationDate AS RestrictionLastVerificationDate
				,CASE WHEN mdrs.Reason IS NULL THEN 'N/A' 
					 ELSE mdrs.Reason END AS RestrictionReason
			from MasterSupplierFlag msf
			inner join  MDSubset  mdssf
			on (msf.SubsetID = mdssf.SubsetID
			AND msf.SubsetID = 6)
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = msf.MasterSubsetID
			AND mo.MasterOwnershipID = (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID )
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 2
			LEFT join MDRestrictedSuppliers mdrs
			on mdrs.IdentificationNumber = mo.SAIDNumber

			INSERT INTO @DirectorDPSAFlagT
			select distinct @MasterOwnershipID AS DPSAMasterOwnershipID,
							mdsf.name AS DPSASupplierFlagType,
							mdsf.[Description] AS SupplierFlagDescription,
							CASE WHEN msf.Value = 1 THEN 'Yes' 
								WHEN msf.Value = 0 THEN 'No' 
								END AS GovernmentEmployee
							,msf.LastValidationDate AS LastVerificationDate,
							CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
									   FROM MasterGovEmployeeDepartment ST1
									   WHERE ST1.MasterSupplierFlagID = msf.MasterSupplierFlagID
									   ORDER BY ST1.MasterSupplierFlagID
									   FOR XML PATH ('')) = '' THEN 'N/A'
								 ELSE (SELECT  ST1.Department + '; ' AS [text()]
									   FROM MasterGovEmployeeDepartment ST1
									   WHERE ST1.MasterSupplierFlagID = msf.MasterSupplierFlagID
									   ORDER BY ST1.MasterSupplierFlagID
									   FOR XML PATH ('')) END AS Department
			from MasterSupplierFlag msf
			inner join  MDSubset  mdssf
			on (msf.SubsetID = mdssf.SubsetID
			AND msf.SubsetID = 6)
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = msf.MasterSubsetID
			AND mo.MasterOwnershipID =  (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID )
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 1
			LEFT join MasterGovEmployeeDepartment mged
			on mged.MasterSupplierFlagID = msf.MasterSupplierFlagID



	declare @DirectorRestrictionFlag INT = (select count(1) from @DirectorRestrictionFlagT)
	declare @DirectorDPSAFlag INT = (select count(1) from @DirectorDPSAFlagT)
 

	IF (@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 0)  
	BEGIN 
	--PRINT '@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 0 '
			INSERT INTO @TempDirector  (MasterOwnershipID,
							RestrictedSupplier,
							RestrictionReason,
							RestrictionLastVerificationDate,
							GovernmentEmployee,	
							Department,
							LastVerificationDate)
			SELECT		 @MasterOwnershipID,
						'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
						'N/A' AS RestrictionReason,
						NULL AS RestrictionLastVerificationDate,
						'TBC (To be confirmed by an organ of state)' AS GovernmentEmployee,	
						'N/A' AS Department,
						NULL AS LastVerificationDate

	END
	ELSE IF (@DirectorRestrictionFlag > 1 AND @DirectorDPSAFlag = 0 )
	BEGIN
		--PRINT '@DirectorRestrictionFlag = 1 AND @DirectorDPSAFlag = 0 '
			INSERT INTO @TempDirector   (MasterOwnershipID,
							RestrictedSupplier,
							RestrictionReason,
							RestrictionLastVerificationDate,
							GovernmentEmployee,	
							Department,
							LastVerificationDate)
			SELECT		@MasterOwnershipID,
						a.RestrictedSupplier,
						a.RestrictionReason,
						a.RestrictionLastVerificationDate,
						'TBC (To be confirmed by an organ of state)' AS GovernmentEmployee,	
						'N/A' AS Department,
						NULL AS LastVerificationDate
				  FROM  @DirectorRestrictionFlagT a

	END
	ELSE IF (@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 1)
	BEGIN
		--PRINT '@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 1'
			INSERT INTO @TempDirector   (MasterOwnershipID,
							RestrictedSupplier,
							RestrictionReason,
							RestrictionLastVerificationDate,
							GovernmentEmployee,	
							Department,
							LastVerificationDate)
				SELECT		@MasterOwnershipID,
							'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
							'N/A' AS RestrictionReason,
							NULL AS RestrictionLastVerificationDate,
							b.GovernmentEmployee,	
							b.Department,
							b.LastVerificationDate
					  FROM  @DirectorDPSAFlagT b

		END
	ELSE IF (@DirectorRestrictionFlag > 1 AND @DirectorDPSAFlag = 1)
	 BEGIN
	INSERT INTO @TempDirector   (MasterOwnershipID,
							RestrictedSupplier,
							RestrictionReason,
							RestrictionLastVerificationDate,
							GovernmentEmployee,	
							Department,
							LastVerificationDate)
			SELECT		@MasterOwnershipID,
						a.RestrictedSupplier,
						a.RestrictionReason,
						a.RestrictionLastVerificationDate,
						b.GovernmentEmployee,	
						b.Department,
						b.LastVerificationDate
				  FROM  @DirectorRestrictionFlagT a
			INNER JOIN  @DirectorDPSAFlagT b
					ON  b.DPSAMasterOwnershipID = a.RestrictedMasterOwnershipID
	END

		SET @MinID = @MinID+1
		--PRINT'PLUS1'
		--PRINT @MinID

		DELETE FROM @DirectorDPSAFlagT
		DELETE FROM @DirectorRestrictionFlagT

END
 IF( @MinID > @MaxID+1)
BREAK
  ELSE
 CONTINUE
   --print 'came here'
 END 

        INSERT INTO @TempDirectorA
		SELECT DISTINCT  MasterOwnershipID,
						 RestrictedSupplier,
						 '' as RestrictionReason,
						 RestrictionLastVerificationDate,
						 GovernmentEmployee,	
						 Department,
						 LastVerificationDate
				FROM @TempDirector

--------------------------------Get director flag-------------------------


  Declare @CompaniesInvolvedIn table 
(
	MasterOwnershipID int,
	legalname varchar(8000)
)

------------------------Get directors company involvement-------------------------------

 Declare @SUPPLIER  table  (MasterOwnershipID INT, SupplierNumber VARCHAR(80))

--GET FOREIGNID MATCHES
INSERT INTO @SUPPLIER
SELECT * FROM
(
	--RETURN MASTEROWNERID AND CONCAT SUPPLIERS
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			--RETURN CONCATENATED TEXT
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				--GET ALL OTHER SUPPLIERS WHERE FOR ID NR MATCHES
				SELECT DISTINCT TOP 6 -- ONLY THE TOP FEW AND THEN ADD ... IF MORE
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID -- EXCLUDE THIS SUPPLIER
				AND 
				(
				mo.ForeignIDNUmber=mo2.ForeignIDNUmber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@SupplierIdentificationID AND mo2.ForeignIDNUmber<>'' -- IF FOREIGNID IS NOT EMPTY
) b
WHERE b.Suppliers IS NOT NULL

--GET SAID MATCHES
INSERT INTO @SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.SAIDNumber=mo2.SAIDNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@SupplierIdentificationID AND mo2.SAIDNumber<>''
) b
WHERE b.Suppliers IS NOT NULL

--GET FOREIGNPASSPORT MATCHES
INSERT INTO @SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.ForeignPassportNumber=mo2.ForeignPassportNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@SupplierIdentificationID AND mo2.ForeignPassportNumber<>''
) b
WHERE b.Suppliers IS NOT NULL

--GET WORKPERMIT MATCHES
INSERT INTO @SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.WorkPermitNumber=mo2.WorkPermitNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@SupplierIdentificationID AND mo2.WorkPermitNumber<>'' AND mo2.WorkPermitNumber<>'0000000'
) b
WHERE b.Suppliers IS NOT NULL

--ADD ... IF MORE THAN 6
INSERT INTO @CompaniesInvolvedIn
SELECT s.MasterOwnershipID
	,IIF(LEN(s.SupplierNumber)>76,LEFT(S.SupplierNumber,76)+'...',s.SupplierNumber) [Suppliers]
FROM @SUPPLIER S

----------------------------------------------------------------------------------------


 Declare @RestrictionDetails table 
(
	RestrictedSupplier varchar(50) null,
	GovernmentEmployee varchar(50) null,
	DirectorType varchar(250) null
)


		-- Get Data --
		 INSERT INTO @RestrictionDetails
		 SELECT     
				tsi.RestrictedSupplier
				,tsi.GovernmentEmployee	
				,CAST((SELECT STUFF((SELECT 
						',' + Y.[Name]
					 FROM [dbo].[MasterOwnershipDirectorType] Z
					 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 and z.DirectorTypeID not in (6,8)
					 GROUP BY Y.[Name]
					 ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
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
		LEFT JOIN @TempDirectorA tsi
		ON		tsi.MasterOwnershipID = mo.MasterOwnershipID
		LEFT JOIN @CompaniesInvolvedIn cii
		ON cii.MasterOwnershipID = mo.MasterOwnershipID;


	  DELETE FROM  @RestrictionDetails WHERE DirectorType IS NULL

	--Declare @restrictionCount int = 0;
	--SELECT TOP 1  @restrictionCount =  1
	--FROM @RestrictionDetails
	--where RestrictedSupplier = 'Yes'
	
	 IF EXISTS(SELECT RestrictedSupplier FROM @RestrictionDetails
			where RestrictedSupplier = 'Yes')--IF @restrictionCount > 0
	 BEGIN
		set @isAnyDirectorRestricted = Cast(1 as bit)
	 END
	 ELSE
	 BEGIN
		set @isAnyDirectorRestricted =  Cast(0 as bit)
	 END

	 return @isAnyDirectorRestricted;

END
GO
