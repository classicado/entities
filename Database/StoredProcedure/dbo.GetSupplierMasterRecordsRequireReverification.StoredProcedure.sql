USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMasterRecordsRequireReverification]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2016-10-05
-- Description:	Gets a list of master supplier records that require reverification
-- Usage:		EXEC [dbo].[GetSupplierMasterRecordsRequireReverification] '2019/09/03 18:05';
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierMasterRecordsRequireReverification]
(
	@AppServerDateTime DateTime = null
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @currentdate datetime
	set @currentdate = ISNULL(@AppServerDateTime, getdate())

	DECLARE @ReVifyHours INT = 8 --SI Needs
			,@TaxValidDays INT = 20 --Valid Tax
			,@Weekday varchar(50)
			,@Hour varchar(50)

	set @Weekday = LOWER(DATENAME(weekday,@currentdate))
	set @Hour = LOWER(DATEPART(hour,@currentdate))

	--GET TOP X VARIABLES
	DECLARE @LocalValidTaxMaxResults int
	DECLARE @LocalInValidTaxMaxResults int
	DECLARE @LocalGovEmpMaxResults int
	DECLARE @LocalValidTaxDaysOld INT
	DECLARE @LocalGovEmpDaysOld INT
	DECLARE @DPSAUpdateDay Varchar(10)
	DECLARE @DPSALastValDateSetting Varchar(50)
	DECLARE @DPSALastValDate Datetime
	DECLARE @LocalAccredMaxResults INT
	DECLARE @LocalAccredDaysOld INT
	DECLARE @LocalSAIDMaxResults INT
	DECLARE @LocalSAIDDaysOld INT

	SELECT @LocalValidTaxMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_VALIDTAX'
	SELECT @LocalInValidTaxMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_INVALIDTAX'
	SELECT @LocalGovEmpMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_GOVEMP'
	SELECT @LocalValidTaxDaysOld = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_VALIDTAXDAYSOLD'
	SELECT @LocalGovEmpDaysOld = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_GOVEMPDAYSOLD'
	SELECT @DPSAUpdateDay = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_DPSA_UPDATE_DAY'
	SELECT @DPSALastValDateSetting = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_DPSA_LASTVALIDATION_OLDERTHAN_DATE'
	SELECT @LocalAccredMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_ACCRED'
	SELECT @LocalAccredDaysOld = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_ACCREDDAYSOLD'
	SELECT @LocalSAIDMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_TOP_RESULTS_SAID'
	SELECT @LocalSAIDDaysOld = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='REVERIFY_SAIDDAYSOLD'

	IF(@DPSALastValDateSetting IS NULL OR @DPSALastValDateSetting = '')
	BEGIN
		SET @DPSALastValDate = GetDate()
	END ELSE
	BEGIN
		SET @DPSALastValDate = CAST(@DPSALastValDateSetting AS DateTime)
	END

	--GET THE LATEST GOVEMP EDITDATE
	DECLARE @GovEmpLatestEditDate datetime
	select @GovEmpLatestEditDate = max(editdate) from GovernmentEmployeeVerification
	--print @GovEmpLatestEditDate

	--------------------------------------
	--Calculate DPSA weekend run
	--------------------------------------
	DECLARE @SeventhOfMonth DateTime, @BeginDate DateTime, @EndDate DateTime, @SeventhWeekday Varchar(50), @daysToCount Int, @RunDPSA Bit
	SET  @SeventhOfMonth = CAST(Convert(varchar(4), datepart(year, @currentdate)) + '/' + RIGHT('00' + CONVERT(NVARCHAR(2), DATEPART(month, @currentdate)), 2) + '/' + @DPSAUpdateDay AS DateTime)
	SET @SeventhWeekday = LOWER(DATENAME(weekday,@SeventhOfMonth))

	--Check DPSA update day of week and normalize to first weekend afterwards
	SELECT
		@daysToCount = 
				CASE WHEN @SeventhWeekday = 'friday'
					then 7
					WHEN @SeventhWeekday = 'saturday'
					then 6
					WHEN @SeventhWeekday = 'sunday'
					then 5
					WHEN @SeventhWeekday = 'monday'
					then 4
					WHEN @SeventhWeekday = 'tuesday'
					then 3
					WHEN @SeventhWeekday = 'wednesday'
					then 2
					WHEN @SeventhWeekday = 'thursday'
					then 1
				ELSE
					0
				END
	Set @BeginDate = DATEADD(day, @daysToCount, @SeventhOfMonth)
	SET @EndDate = DATEADD(day, 2, @BeginDate)

	--Normalize time
	Set @BeginDate = Cast(Convert(Varchar(50), @BeginDate, 111) + ' 18:00'  as datetime)
	Set @EndDate = Cast(Convert(Varchar(50), @EndDate, 111) + ' 17:55'  as datetime)

	IF(@currentdate >= @BeginDate AND @currentdate < @EndDate)
	BEGIN
		SET @RunDPSA = 1
	END ELSE 
	BEGIN
		SET @RunDPSA = 0
	END
	--------------------------------------
	--Force DPSA to not run becouse of the new local file process
	--Comment this out to run DPSA again
	SET @RunDPSA = 0
	--------------------------------------
	--------------------------------------
	--End Calculate DPSA weekend run
	--------------------------------------

	--Get latest restricted supplier effective date
	DECLARE @RestrictedLatestDate DATETIME

	SELECT TOP 1 @RestrictedLatestDate = EffectiveDate FROM MDRestrictedSuppliers
	WHERE IsActive=1
	ORDER BY EffectiveDate DESC

	--Clear staging table
	delete from [dbo].[SupplierMasterRecordsRequireReverification]

	DECLARE @ReVerifySuppliers TABLE
		([MasterSupplierIdentificationID] INT NOT NULL PRIMARY KEY
		,[SupplierNumber] VARCHAR(11) COLLATE DATABASE_DEFAULT NOT NULL
		,[SecurityNumber] UNIQUEIDENTIFIER NOT NULL
		,[LastValidationDate] DATEtime NULL
		,[VerifyCIPCDir] BIT NOT NULL DEFAULT (0)
		,[VerifyTax] BIT NOT NULL DEFAULT (0)
		,[VerifyRestrictedSupp] BIT NOT NULL DEFAULT (0)
		,[VerifyGovEmployee] BIT NOT NULL DEFAULT (0)
		,[VerifyCIPCEnt] BIT NOT NULL DEFAULT (0)
		,[VerifyOoS] BIT NOT NULL DEFAULT (0)
		,[VerifyAccreditations] BIT NOT NULL DEFAULT (0)
		,[VerifyDHA] BIT NOT NULL DEFAULT (0)
		,[VerifyCIPCBBBEEDetails] BIT NOT NULL DEFAULT (0)
		);
	---------------------------------------------------------------------------------------------------------------------------------------
	----------------Restricted Supplier Flag----------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (
			SELECT DISTINCT TOP 99.999999 PERCENT
				msi.MasterSupplierIdentificationID
				,msi.SupplierNumber
				,msi.SupplierRegistrationSecurityNumber [SecurityNumber]
				,f.LastValidationDate
				,CASE WHEN @RunDPSA = 0 THEN 1 
							ELSE 0 END [VerifyRestrictedSupp]
			FROM MasterSupplierIdentification msi
			INNER JOIN MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
			CROSS APPLY
				(	
					SELECT TOP 1 
						mf.IsActive
						,mf.SupplierFlagTypeID
						,mf.LastValidationDate
						,mf.SubsetID
					FROM LinkMasterSupplierSupplierFlag LF
					INNER JOIN MasterSupplierFlag mf on mf.MasterSupplierFlagID=lf.MasterSupplierFlagID
					WHERE LF.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						AND mf.IsActive=1
						AND mf.SupplierFlagTypeID=2
						AND mf.LastValidationDate<@RestrictedLatestDate
						AND mf.SubsetID=1
					ORDER BY mf.LastValidationDate
				)f
			WHERE  msi.IsActive=1
				AND msi.SupplierStateID<>2
				AND msi.SupplierNumber IS NOT NULL
			ORDER BY f.LastValidationDate DESC
			) B
	ON [A].[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyRestrictedSupp] <> B.[VerifyRestrictedSupp]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyRestrictedSupp] = B.[VerifyRestrictedSupp]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyRestrictedSupp])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyRestrictedSupp]);


	---------------------------------------------------------------------------------------------------------------------------------------
	---------------- Supplier OoS ID No against MD ----------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (	
			SELECT DISTINCT TOP 99.999999 PERCENT
				msi.MasterSupplierIdentificationID
				,msi.SupplierNumber
				,msi.SupplierRegistrationSecurityNumber [SecurityNumber]
				,mdg.EffectiveDate [LastValidationDate]
				,1 [VerifyOoS]
			FROM MasterSupplierIdentification msi 
			INNER JOIN MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
			INNER JOIN MDGovernmentType mdg ON mdg.GovernmentTypeID=msd.GovernmentTypeID
			INNER JOIN MDSupplierClassification SC ON SC.[SupplierClassificationID] = MSD.[SupplierClassificationID]
			WHERE msi.IsActive=1
				AND msi.SupplierStateID<>2
				AND msi.SupplierNumber IS NOT NULL
				AND mdg.OoSIDNumber IS NOT NULL
				AND
					(mdg.Name <> msd.LegalName
					or
					mdg.OoSIDNumber <> msd.OoSIDNumber)
			ORDER BY mdg.EffectiveDate DESC
			) B
	ON [A].[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyOoS] <> B.[VerifyOoS]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyOoS] = B.[VerifyOoS]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyOoS])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyOoS]);
	---------------------------------------------------------------------------------------------------------------------------------------

	---------------------------------------------------------------------------------------------------------------------------------------
	----------------CIPC----------------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MSD.[LastValidationDate] AS datetime) [LastValidationDate]
				,1 [VerifyCIPCEnt]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
														AND ABS(DATEDIFF(HOUR, @currentdate, MSD.[LastValidationDate])) >= @ReVifyHours
				INNER JOIN [dbo].[MDSupplierClassification] SC ON SC.[SupplierClassificationID] = MSD.[SupplierClassificationID]
																AND SC.[Name] = 'CIPC Company'
				INNER JOIN SystemInterfaceTrackingCIPC CIPC 
					ON CIPC.SACompanyNumber = MSD.SACompanyNumber
				INNER JOIN MDInterfaceTrackingStatus S
					ON CIPC.InterfaceTrackingStatusID = S.InterfaceTrackingStatusID
					AND S.EventCode IN ('STATUS_PENDING', 'STATUS_FAILED')
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL) B
	ON [A].[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyCIPCEnt] <> B.[VerifyCIPCEnt] 
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyCIPCEnt] = B.[VerifyCIPCEnt]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyCIPCEnt])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyCIPCEnt]);
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------CIPC Directors---------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MO.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyCIPCDir]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MDSupplierClassification] SC ON SC.[SupplierClassificationID] = MSD.[SupplierClassificationID]
																	AND SC.[Name] = 'CIPC Company'
				INNER JOIN [dbo].[LinkMasterSupplierOwnership] LMSO ON LMSO.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterOwnership] MO ON MO.[MasterOwnershipID] = LMSO.[MasterOwnershipID]
															AND MO.[IsActive] = 1
															AND ABS(DATEDIFF(HOUR, @currentdate, MO.[LastValidationDate])) >= @ReVifyHours
				INNER JOIN [dbo].[MDDirectorStatus] d ON d.[DirectorStatusID] = MO.[DirectorStatusID]
																	AND D.[Name] <> 'Removed'
				INNER JOIN SystemInterfaceTrackingCIPC CIPC 
					ON CIPC.SACompanyNumber = MSD.SACompanyNumber
				INNER JOIN MDInterfaceTrackingStatus S
					ON CIPC.InterfaceTrackingStatusID = S.InterfaceTrackingStatusID
					AND S.EventCode IN ('STATUS_PENDING', 'STATUS_FAILED')
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyCIPCDir] <> B.[VerifyCIPCDir] 
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyCIPCDir] = B.[VerifyCIPCDir]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyCIPCDir])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber],[SecurityNumber],[LastValidationDate],[VerifyCIPCDir]);
	---------------------------------------------------------------------------------------------------------------------------------------
	---------------TAX: Invalid---------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MT.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyTax]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierTax] LMST ON LMST.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterTax] MT ON MT.[MasterTaxID] = LMST.[MasterTaxID]
												AND MT.[IsRegistered] = 1
												AND MT.[IsValidCertificate] = 0
												AND ABS(DATEDIFF(HOUR, @currentdate, MT.[LastValidationDate])) >= @ReVifyHours
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND @RunDPSA = 0 -- Only run when DPSA is not running
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyTax] <> B.[VerifyTax] 
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyTax] = B.[VerifyTax]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax]);
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------TAX: Valid Weekend-------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MT.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyTax]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierTax] LMST ON LMST.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterTax] MT ON MT.[MasterTaxID] = LMST.[MasterTaxID]
											AND MT.[IsRegistered] = 1
											AND MT.[IsValidCertificate] = 1
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND @Weekday = 'friday'
				AND @RunDPSA = 0 -- Only run when DPSA is not running
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyTax] <> B.[VerifyTax]
		OR A.[LastValidationDate] > B.[LastValidationDate]) 
	THEN UPDATE SET 
		 A.[VerifyTax] = B.[VerifyTax]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax]);
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------TAX: Valid Week-------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT TOP (@LocalValidTaxMaxResults) -- ONLY TOP NUMBER OF SUPPLIERS IN AN ATTEMPT TO GET THROUGH THOSE THAT MIGHT HAVE FAILED
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MT.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyTax]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierTax] LMST ON LMST.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterTax] MT ON MT.[MasterTaxID] = LMST.[MasterTaxID]
											AND MT.[IsRegistered] = 1
											AND MT.[IsValidCertificate] = 1
											AND (ABS(DATEDIFF(DAY, GETDATE(), MT.[LastValidationDate])) >  @LocalValidTaxDaysOld 
											OR MT.TaxClearanceCertificateExpiryDate<=GETDATE()) -- added to consider only dated records
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				--AND @Weekday = 'friday' -- removed to also run in week
				AND @RunDPSA = 0 -- Only run when DPSA is not running
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
				,MT.[LastValidationDate]
			ORDER BY
				CAST(MIN(MT.[LastValidationDate]) AS datetime) ASC
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyTax] <> B.[VerifyTax]
		OR A.[LastValidationDate] > B.[LastValidationDate]) 
	THEN UPDATE SET 
		 A.[VerifyTax] = B.[VerifyTax]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyTax]);
	---------------------------------------------------------------------------------------------------------------------------------------
	---------------CIPC BBBEE: Expired---------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MT.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyCIPCBBBEEDetails]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierBBBEEDetails] LMST ON LMST.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterBBBEEDetails] MT ON MT.[MasterBBBEEDetailsID] = LMST.[MasterBBBEEDetailsID]
												AND MT.CertificateTypeID = 3
												AND MT.BBBEEStatusID = 2
												AND ABS(DATEDIFF(HOUR, @currentdate, MT.[LastValidationDate])) >= @ReVifyHours
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND @RunDPSA = 0 -- Only run when DPSA is not running
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyTax] <> B.[VerifyCIPCBBBEEDetails] 
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyTax] = B.[VerifyCIPCBBBEEDetails]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyCIPCBBBEEDetails])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyCIPCBBBEEDetails]);
	---------------------------------------------------------------------------------------------------------------------------------------
	---------------CIPC BBBEE: Valid---------------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MT.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyCIPCBBBEEDetails]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierBBBEEDetails] LMST ON LMST.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterBBBEEDetails] MT ON MT.[MasterBBBEEDetailsID] = LMST.[MasterBBBEEDetailsID]
												AND MT.CertificateTypeID = 3
												AND MT.BBBEEStatusID = 1
												AND ABS(DATEDIFF(HOUR, @currentdate, MT.[LastValidationDate])) >= @ReVifyHours
												AND ABS(DATEDIFF(DAY, GETDATE(), MT.[LastValidationDate])) >  14
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND @RunDPSA = 0 -- Only run when DPSA is not running
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyTax] <> B.[VerifyCIPCBBBEEDetails] 
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyTax] = B.[VerifyCIPCBBBEEDetails]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyCIPCBBBEEDetails])
	VALUES ([MasterSupplierIdentificationID],[SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyCIPCBBBEEDetails]);
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------Existing Flags DPSA - SI---------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(SF.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyGovEmployee]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
															AND MSD.[IDTypeID] = 1
				INNER JOIN [dbo].[LinkMasterSupplierSupplierFlag] LMSF ON LMSF.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterSupplierFlag] SF ON SF.[MasterSupplierFlagID] = LMSF.[MasterSupplierFlagID]
														AND SF.[IsActive] = 1
														AND SF.[LastValidationDate] < @GovEmpLatestEditDate
				INNER JOIN [dbo].[MDSupplierFlag] FT ON FT.[SupplierFlagID] = SF.[SupplierFlagTypeID]
												AND FT.[Name] = 'DPSA'
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyGovEmployee] <> B.[VerifyGovEmployee]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyGovEmployee] = B.[VerifyGovEmployee]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee])
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee]);
	
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------Existing Flags DPSA - Directors---------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 A.[MasterSupplierIdentificationID]
				,A.[SupplierNumber]
				,A.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(F.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyGovEmployee]
			FROM
				[dbo].[MasterSupplierIdentification] A
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = A.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
													AND D.[IDTypeID] = 1
				INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
													AND E.[Name] <> 'Removed'
				INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
														AND F.[IsActive] = 1
														AND F.[LastValidationDate] < @GovEmpLatestEditDate
				INNER JOIN [dbo].[MDSubset] G ON G.[SubsetID] = F.[SubsetID]
															AND G.[Name] = 'Members/Directors'
				INNER JOIN [dbo].[MDSupplierFlag] H ON H.[SupplierFlagID] = F.[SupplierFlagTypeID]
														AND H.[Name] = 'DPSA'
			WHERE
				A.[IsActive] = 1
				AND A.[SupplierNumber] IS NOT NULL
			GROUP BY
				 A.[MasterSupplierIdentificationID]
				,A.[SupplierNumber]
				,A.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyGovEmployee] <> B.[VerifyGovEmployee]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyGovEmployee] = B.[VerifyGovEmployee]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee])
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee]);
	
	---------------------------------------------------------------------------------------------------------------------------------------
	-----------Gov Employee not flagged Directors-------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MO.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 [VerifyGovEmployee]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierOwnership] LMSO ON LMSO.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterOwnership] MO ON MO.[MasterOwnershipID] = LMSO.[MasterOwnershipID]
				INNER JOIN MDIDType ID ON ID.IDTypeID = MO.IDTypeID AND ID.Code = '001'
				INNER JOIN [dbo].[MDDirectorStatus] D ON D.[DirectorStatusID] = MO.[DirectorStatusID]
												AND D.[Name] <> 'Removed'
			LEFT JOIN (SELECT
							MOI.[MasterOwnershipID]
						FROM
							[dbo].[MasterSupplierFlag] SF
						INNER JOIN [dbo].[MDSupplierFlag] FT ON FT.[SupplierFlagID] = SF.[SupplierFlagTypeID]
														AND FT.[Name] = 'DPSA'
						INNER JOIN [dbo].[MDSubset] Sub ON Sub.[SubsetID] = SF.[SubsetID]
														AND Sub.[Name] = 'Members/Directors'
						INNER JOIN [dbo].[MasterOwnership] MOI ON MOI.[MasterOwnershipID] = SF.[MasterSubsetID]
						INNER JOIN [dbo].[MDDirectorStatus] dI ON dI.[DirectorStatusID] = MOI.[DirectorStatusID]
														AND dI.[Name] <> 'Removed'
						) E ON E.[MasterOwnershipID] = MO.[MasterOwnershipID]
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND E.[MasterOwnershipID] IS NULL
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyGovEmployee] <> B.[VerifyGovEmployee]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyGovEmployee] = B.[VerifyGovEmployee]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee])
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee]);
	---------------------------------------------------------------------------------------------------------------------------------------
	-----------Gov Employee SI not flagged----------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CASE WHEN CONVERT(VARCHAR(10), MSD.[LastValidationDate], 120) = '1900-01-01'
					THEN CAST(@currentdate AS datetime)
					ELSE CAST(MSD.[LastValidationDate] AS datetime) 
				 END [LastValidationDate]
				,1 [VerifyGovEmployee]
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD	ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN MDIDType ID ON ID.IDTypeID = MSD.IDTypeID AND ID.Code = '001'
				INNER JOIN [dbo].[MDSupplierClassification] SC ON SC.[SupplierClassificationID] = MSD.[SupplierClassificationID]
													  AND SC.[Name] = 'Individual'
			LEFT JOIN (SELECT
							MOI.[MasterSupplierIdentificationID]
						FROM
							[dbo].[MasterSupplierFlag] SF
						INNER JOIN [dbo].[MDSupplierFlag] FT ON FT.[SupplierFlagID] = SF.[SupplierFlagTypeID]
																AND FT.[Name] = 'DPSA'
						INNER JOIN [dbo].[MDSubset] Sub ON Sub.[SubsetID] = SF.[SubsetID]
												   AND Sub.[Name] = 'Supplier Identification'
						INNER JOIN [dbo].[MasterSupplierIdentification] MOI ON MOI.[MasterSupplierIdentificationID] = SF.[MasterSubsetID]
						INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = MOI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
						) A ON A.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]

			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
				AND A.[MasterSupplierIdentificationID] IS NULL) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.[VerifyGovEmployee] <> B.[VerifyGovEmployee]
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.[VerifyGovEmployee] = B.[VerifyGovEmployee]
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee])
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], [VerifyGovEmployee]);

	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------Accreditations---------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (
			SELECT DISTINCT TOP (@LocalAccredMaxResults)
				SI.MasterSupplierIdentificationID
				,SI.SupplierNumber
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(MA.LastVerificationDate) AS datetime) [LastValidationDate]
				,1 VerifyAccreditations
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID 
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN LinkMasterSupplierAccreditation LA ON LA.MasterSupplierIdentificationID=SI.MasterSupplierIdentificationID
				INNER JOIN MasterAccreditation MA ON MA.MasterAccreditationID=LA.MasterAccreditationID
				INNER JOIN MDAccreditationBody MDA ON MDA.AccreditationBodyID=MA.AccreditationBodyID
				WHERE SS.EventCode <> 'STATE_DELETED'
					AND MDA.IsVerificationNeeded=1
					AND SI.[SupplierNumber] IS NOT NULL
					AND 
						(DATEDIFF(DAY,MA.LastVerificationDate,GETDATE())>@LocalAccredDaysOld -- older than x days
						OR MA.IsVerified=0) -- is not verified but should be - maybe iface was down
				GROUP BY
					 SI.[MasterSupplierIdentificationID]
					,SI.[SupplierNumber]
					,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.VerifyAccreditations <> B.VerifyAccreditations
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.VerifyAccreditations = B.VerifyAccreditations
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyAccreditations)
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyAccreditations);

	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------Existing Flags DHA - SI---------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT TOP (@LocalSAIDMaxResults)
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(SF.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 VerifyDHA
			FROM
				[dbo].[MasterSupplierIdentification] SI
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] MSD ON MSD.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
															AND MSD.[IDTypeID] = 1
				INNER JOIN [dbo].[LinkMasterSupplierSupplierFlag] LMSF ON LMSF.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterSupplierFlag] SF ON SF.[MasterSupplierFlagID] = LMSF.[MasterSupplierFlagID]
														AND SF.[IsActive] = 1
														AND DATEDIFF(DAY,SF.[LastValidationDate],GETDATE()) > @LocalSAIDDaysOld
				INNER JOIN [dbo].[MDSupplierFlag] FT ON FT.[SupplierFlagID] = SF.[SupplierFlagTypeID]
												AND FT.[Name] = 'DHA'
			WHERE
				SI.[IsActive] = 1
				AND SI.[SupplierNumber] IS NOT NULL
			GROUP BY
				 SI.[MasterSupplierIdentificationID]
				,SI.[SupplierNumber]
				,SI.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.VerifyDHA <> B.VerifyDHA
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.VerifyDHA = B.VerifyDHA
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyDHA)
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyDHA);
	
	---------------------------------------------------------------------------------------------------------------------------------------
	-------------------Existing Flags DHA - Directors---------------------
	MERGE
	INTO @ReVerifySuppliers A
	USING (SELECT DISTINCT TOP (@LocalSAIDMaxResults)
				 A.[MasterSupplierIdentificationID]
				,A.[SupplierNumber]
				,A.[SupplierRegistrationSecurityNumber] [SecurityNumber]
				,CAST(MIN(F.[LastValidationDate]) AS datetime) [LastValidationDate]
				,1 VerifyDHA
			FROM
				[dbo].[MasterSupplierIdentification] A
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = A.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
				INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
													AND D.[IDTypeID] = 1
				INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
													AND E.[Name] <> 'Removed'
				INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
														AND F.[IsActive] = 1
														AND DATEDIFF(DAY,F.[LastValidationDate],GETDATE()) > @LocalSAIDDaysOld
				INNER JOIN [dbo].[MDSubset] G ON G.[SubsetID] = F.[SubsetID]
															AND G.[Name] = 'Members/Directors'
				INNER JOIN [dbo].[MDSupplierFlag] H ON H.[SupplierFlagID] = F.[SupplierFlagTypeID]
														AND H.[Name] = 'DHA'
			WHERE
				A.[IsActive] = 1
				AND A.[SupplierNumber] IS NOT NULL
			GROUP BY
				 A.[MasterSupplierIdentificationID]
				,A.[SupplierNumber]
				,A.[SupplierRegistrationSecurityNumber]
			) B
	ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
	WHEN MATCHED 
		AND (A.VerifyDHA <> B.VerifyDHA
		OR A.[LastValidationDate] > B.[LastValidationDate])
	THEN UPDATE SET 
		 A.VerifyDHA = B.VerifyDHA
		,A.[LastValidationDate] = B.[LastValidationDate]
	WHEN NOT MATCHED THEN
	INSERT ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyDHA)
	VALUES ([MasterSupplierIdentificationID], [SupplierNumber], [SecurityNumber], [LastValidationDate], VerifyDHA);	

	---------------------------------------------------------------------------------------------------------------------------------------
	----CIPC Special Schedule: Monday to Friday from 1h00 am to 4h00

	IF (@Weekday = 'monday' OR @Weekday = 'tuesday' OR @Weekday = 'wednesday' OR @Weekday = 'thursday' OR @Weekday = 'friday')
	BEGIN
		IF @Hour BETWEEN 1 AND 4
		BEGIN
			-- Return results cipc only --
			insert into SupplierMasterRecordsRequireReverification (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
				VerifyGovEmployee, VerifyCIPCEnt, VerifyOoS, VerifyAccreditations, VerifyDHA, VerifyCIPCBBBEEDetails)
			SELECT
				 [SupplierNumber]
				,[SecurityNumber]
				,[LastValidationDate]
				,[VerifyCIPCDir]
				,cast(0 as bit) AS [VerifyTax]
				,cast(0 as bit) AS [VerifyRestrictedSupp]
				,cast(0 as bit) AS [VerifyGovEmployee]
				,[VerifyCIPCEnt]
				,[VerifyOoS]
				,VerifyAccreditations
				,VerifyDHA
				,VerifyCIPCBBBEEDetails
			FROM @ReVerifySuppliers
			WHERE
				[VerifyCIPCDir] = 1 OR [VerifyCIPCEnt] = 1 OR [VerifyCIPCBBBEEDetails] = 1
			ORDER BY
				[LastValidationDate];
		END ELSE
		BEGIN
			-- Return results normal schedule --
			insert into SupplierMasterRecordsRequireReverification (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
				VerifyGovEmployee, VerifyCIPCEnt, VerifyOoS, VerifyAccreditations, VerifyDHA, VerifyCIPCBBBEEDetails)
			SELECT
				 [SupplierNumber]
				,[SecurityNumber]
				,[LastValidationDate]
				,cast(0 as bit) AS [VerifyCIPCDir]
				,[VerifyTax]
				,[VerifyRestrictedSupp]
				,[VerifyGovEmployee]
				,cast(0 as bit) AS [VerifyCIPCEnt]
				,[VerifyOoS]
				,VerifyAccreditations
				,VerifyDHA
				,VerifyCIPCBBBEEDetails
			FROM @ReVerifySuppliers
			WHERE
				([VerifyCIPCDir] = 1 OR [VerifyTax] = 1 OR [VerifyRestrictedSupp] = 1 OR [VerifyGovEmployee] = 1 OR [VerifyCIPCEnt] = 1 OR [VerifyOoS] = 1 OR VerifyAccreditations = 1 OR VerifyDHA = 1 OR VerifyCIPCBBBEEDetails = 1)
			ORDER BY
				[LastValidationDate];
		END
	END ELSE
	BEGIN
		-- Return results excluding cipc --
		insert into SupplierMasterRecordsRequireReverification (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
				VerifyGovEmployee, VerifyCIPCEnt, VerifyOoS, VerifyAccreditations, VerifyDHA, VerifyCIPCBBBEEDetails)
		SELECT
			 [SupplierNumber]
			,[SecurityNumber]
			,[LastValidationDate]
			,cast(0 as bit) AS [VerifyCIPCDir]
			,[VerifyTax]
			,[VerifyRestrictedSupp]
			,[VerifyGovEmployee]
			,cast(0 as bit) AS [VerifyCIPCEnt]
			,[VerifyOoS]
			,VerifyAccreditations
			,VerifyDHA
			,cast(0 as bit) AS [VerifyCIPCBBBEEDetails]
		FROM @ReVerifySuppliers
		WHERE
			([VerifyCIPCDir] = 1 OR [VerifyTax] = 1 OR [VerifyRestrictedSupp] = 1 OR [VerifyGovEmployee] = 1 OR [VerifyCIPCEnt] = 1 OR [VerifyOoS] = 1 OR VerifyAccreditations = 1 OR VerifyDHA = 1 OR VerifyCIPCBBBEEDetails = 1)
		ORDER BY
			[LastValidationDate];
	END


	
	--###############################################################
	--########################  Notify dev team  ####################
	 	Declare @countSelectedSuppliers varchar(100) 
	  SET @countSelectedSuppliers = (select Count(1) from [SupplierMasterRecordsRequireReverification])
		  
		  
		 --Print @body
		-- SETUP MAIL
		 
		DECLARE @bodyMsg nvarchar(max) = 'The total number of suppliers to be verified = '+ @countSelectedSuppliers
		DECLARE @subject nvarchar(max) 
		SET @subject = 'Tracking Reverification '+ FORMAT ( GETDATE() , 'dd-mm-yy HH:mm') 
		   
		EXEC msdb.dbo.sp_send_dbmail  
		@profile_name ='DBMail', 
		@recipients= 'Adolf.Mapadimeng@treasury.gov.za;Abram.Mmako@treasury.gov.za',
		@subject = @subject,
		@body = @bodyMsg,
		@body_format = 'HTML'

	--###############################################################
	--##############################################################

END
GO
