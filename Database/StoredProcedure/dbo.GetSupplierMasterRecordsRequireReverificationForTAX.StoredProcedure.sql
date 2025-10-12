USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMasterRecordsRequireReverificationForTAX]    Script Date: 2025-10-12 12:09:43 PM ******/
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
CREATE PROCEDURE [dbo].[GetSupplierMasterRecordsRequireReverificationForTAX]  --'2019/09/03 18:05';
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
	delete from [dbo].SupplierMasterRecordsRequireReverificationForTAX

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
				--AND @RunDPSA = 0 -- Only run when DPSA is not running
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
				--AND @RunDPSA = 0 -- Only run when DPSA is not running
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
				--AND @RunDPSA = 0 -- Only run when DPSA is not running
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
	----CIPC Special Schedule: Monday to Friday from 1h00 am to 4h00

	IF (@Weekday = 'monday' OR @Weekday = 'tuesday' OR @Weekday = 'wednesday' OR @Weekday = 'thursday' OR @Weekday = 'friday')
	BEGIN
		IF @Hour BETWEEN 1 AND 4
		BEGIN
			-- Return results cipc only --
			insert into SupplierMasterRecordsRequireReverificationForTAX (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
				[LastValidationDate] desc;
		END ELSE
		BEGIN
			-- Return results normal schedule --
			insert into SupplierMasterRecordsRequireReverificationForTAX (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
				[LastValidationDate] desc;
		END
	END ELSE
	BEGIN
		-- Return results excluding cipc --
		insert into SupplierMasterRecordsRequireReverificationForTAX (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
			[LastValidationDate] desc;
	END
END
GO
