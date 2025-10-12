USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMasterRecordsRequireReverificationForGovEmployee]    Script Date: 2025-10-12 12:09:43 PM ******/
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
CREATE PROCEDURE [dbo].[GetSupplierMasterRecordsRequireReverificationForGovEmployee]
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
	delete from [dbo].[SupplierMasterRecordsRequireReverificationForGovEmployee]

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
	----CIPC Special Schedule: Monday to Friday from 1h00 am to 4h00

	IF (@Weekday = 'monday' OR @Weekday = 'tuesday' OR @Weekday = 'wednesday' OR @Weekday = 'thursday' OR @Weekday = 'friday')
	BEGIN
		IF @Hour BETWEEN 1 AND 4
		BEGIN
			-- Return results cipc only --
			insert into SupplierMasterRecordsRequireReverificationForGovEmployee (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
			insert into SupplierMasterRecordsRequireReverificationForGovEmployee (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
		insert into SupplierMasterRecordsRequireReverificationForGovEmployee (SupplierNumber, SecurityNumber, LastValidationDate, VerifyCIPCDir, VerifyTax, VerifyRestrictedSupp,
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
