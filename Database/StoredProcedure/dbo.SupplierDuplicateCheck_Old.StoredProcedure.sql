USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupplierDuplicateCheck_Old]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 2015-05-27
-- Description:	Check if data does not already exist
-- Usage: EXEC dbo.[SupplierDuplicateCheck]
-- =============================================
---------- Change History ----------
-- Author:				Wickus Odendaal
-- Create date:			2015-08-12
-- Change Description:	Added is null to query

-- Author:				Wickus Odendaal
-- Create date:			2015-09-03
-- Change Description:	Removed Temp table and used in Memory tables, also fixed joins to link to correct columns

-- Author:				Rory McCrindle
-- Create date:			2016-04-18
-- Change Description:	Added Trading Name Field as part of the first check

-- Author:				Rory McCrindle
-- Create date:			2016-04-21
-- Change Description:	Depending on the bank account and tax info we now ignore some of the suplicate checking rules

-- Author:				Wickus Odendaal
-- Create date:			2016-05-10
-- Change Description:	Issue was found if a param was null the supplier duplicate was not picked up added Param Setup section.

-- Author:				Jemaine Shezi
-- Create date:			2016-05-31
-- Change Description:	Added duplication check on Non Profit Organisation Number field

-- Author:				Wickus Odendaal
-- Create date:			2016-07-01
-- Change Description:	Move big queries into CTE Tales
-- =============================================
CREATE PROCEDURE [dbo].[SupplierDuplicateCheck_Old]
    @RequestSupplierIdentificationID INT = 0
   ,@MasterSupplierIdentificationID INT = 0
   ,@SupplierSubClassificationID INT = 0
   ,@SAIDNumber VARCHAR(50) = ''
   ,@ForeignIDNumber VARCHAR(50) = ''
   ,@ForeignPassportNumber VARCHAR(50) = ''
   ,@WorkPermitNumber VARCHAR(50) = ''
   ,@SACompanyNumber VARCHAR(50) = ''
   ,@ForeignCompanyRegistrationNumber VARCHAR(50) = ''
   ,@InternationalSecuritiesIdentificationNumber VARCHAR(50) = ''
   ,@SATrustRegistrationNumber VARCHAR(50) = ''
   ,@ForeignTrustRegistrationNumber VARCHAR(50) = ''
   ,@NonProfitOrganisationNumber VARCHAR(50) = ''
   ,@LegalName VARCHAR(500) = ''
   ,@TradingName VARCHAR(500) = ''
   ,@Paye VARCHAR(50) = ''
   ,@VatNumber VARCHAR(50) = ''
   ,@IncomeTaxNumber VARCHAR(50) = ''
   ,@BankAccNumber VARCHAR(50) = ''
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		--===================================================================================================
		-- Param Setup --
		IF (@SAIDNumber) IS NULL
			SET @SAIDNumber = '';

		IF (@ForeignIDNumber) IS NULL
			SET @ForeignIDNumber= '';

		IF (@ForeignPassportNumber) IS NULL
			SET @ForeignPassportNumber = '';
			
		IF (@WorkPermitNumber) IS NULL
			SET @WorkPermitNumber = '';

		IF (@SACompanyNumber) IS NULL
			SET @SACompanyNumber = '';

		IF (@ForeignCompanyRegistrationNumber) IS NULL
			SET @ForeignCompanyRegistrationNumber = '';

		IF (@InternationalSecuritiesIdentificationNumber) IS NULL
			SET @InternationalSecuritiesIdentificationNumber = '';

		IF (@SATrustRegistrationNumber) IS NULL
			SET @SATrustRegistrationNumber = '';

		IF (@ForeignTrustRegistrationNumber) IS NULL
			SET @ForeignTrustRegistrationNumber = '';

		IF (@LegalName) IS NULL
			SET @LegalName = '';

		IF (@TradingName) IS NULL
			SET @TradingName = '';

		IF (@Paye) IS NULL
			SET @Paye = '';

		IF (@VatNumber) IS NULL
			SET @VatNumber = '';

		IF (@IncomeTaxNumber) IS NULL
			SET @IncomeTaxNumber = '';

		IF (@BankAccNumber) IS NULL
			SET @BankAccNumber = '';

		IF (@NonProfitOrganisationNumber) IS NULL
			SET @NonProfitOrganisationNumber = '';
		--===================================================================================================
		--Config Setup
		--===================================================================================================
		DECLARE @SupplierDuplicateFirstCheck TABLE 
			([SupplierSubClassification] BIT
			,[SAIDNumber] BIT
			,[ForeignIDNumber] BIT
			,[ForeignPassportNumber] BIT
			,[WorkPermitNumber] BIT
			,[SACompanyNumber] BIT
			,[ForeignCompanyRegistrationNumber] BIT
			,[InternationalSecuritiesIdentificationNumber] BIT
			,[SATrustRegistrationNumber] BIT
			,[ForeignTrustRegistrationNumber] BIT
			,[NonProfitOrganisationNumber] BIT
			,[LegalName] BIT
			,TradingName BIT
			,[DuplicateNotification] VARCHAR(500));

		DECLARE @HitList TABLE 
			([SupplierSubClassificationID] INT NULL
			,[SAIDNumber] VARCHAR(50) NULL
			,[ForeignIDNumber] VARCHAR(50) NULL
			,[ForeignPassportNumber] VARCHAR(50) NULL
			,[WorkPermitNumber] VARCHAR(50) NULL
			,[SACompanyNumber] VARCHAR(50) NULL
			,[ForeignCompanyRegistrationNumber] VARCHAR(50) NULL
			,[InternationalSecuritiesIdentificationNumber] VARCHAR(50) NULL
			,[SATrustRegistrationNumber] VARCHAR(50) NULL
			,[ForeignTrustRegistrationNumber] VARCHAR(50) NULL
			,[NonProfitOrganisationNumber] VARCHAR(50) NULL
			,[LegalName] VARCHAR(500) NULL
			,[TradingName] VARCHAR(500) NULL);
		--===================================================================================================
		--Gets the rules for the first check
		--===================================================================================================
		INSERT INTO @SupplierDuplicateFirstCheck
			([SupplierSubClassification]
			,[SAIDNumber]
			,[ForeignIDNumber]
			,[ForeignPassportNumber]
			,[WorkPermitNumber]
			,[SACompanyNumber]
			,[ForeignCompanyRegistrationNumber]
			,[InternationalSecuritiesIdentificationNumber]
			,[SATrustRegistrationNumber]
			,[ForeignTrustRegistrationNumber]
			,[NonProfitOrganisationNumber]
			,[LegalName]
			,[TradingName]
			,[DuplicateNotification])
		SELECT
            B.[SupplierSubClassification]
           ,B.[SAIDNumber]
           ,B.[ForeignIDNumber]
           ,B.[ForeignPassportNumber]
           ,B.[WorkPermitNumber]
           ,B.[SACompanyOrCCRegNumber]
           ,B.[ForeignCompanyRegNumber]
           ,B.[InternationalSecuritiesIdentificationNumber]
           ,B.[SATrustRegNumber]
           ,B.[ForeignTrustRegNumber]
           ,B.[NonProfitOrganisationNumber]
           ,B.[LegalName]
		 ,B.[TradingName]
           ,B.[DuplicateNotification]
        FROM
            [dbo].[LinkIndicator] A
        INNER JOIN [dbo].[SystemDuplicateIndicator] B ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
        WHERE
            A.[SupplierSubClassificationID] = @SupplierSubClassificationID;
		--===================================================================================================
		--Here we get the slice of data we need to compare with. Only apples and apples will be compared i.e. 
		--If SubClassification is Private Company then only compare with other private companies.
		--Also we will not self dupe
		--===================================================================================================
		WITH CTE AS
		(
		SELECT
			 ISNULL([SupplierSubClassificationID], 0) [SupplierSubClassificationID]
			,ISNULL([SAIDNumber],'') [SAIDNumber]
			,ISNULL([ForeignIDNumber],'') [ForeignIDNumber]
			,ISNULL([ForeignPassportNumber],'') [ForeignPassportNumber]
			,ISNULL([WorkPermitNumber],'') [WorkPermitNumber]
			,ISNULL([SACompanyNumber],'') [SACompanyNumber]
			,ISNULL([ForeignCompanyRegistrationNumber],'') [ForeignCompanyRegistrationNumber]
			,ISNULL([InternationalSecuritiesIdentificationNumber],'') [InternationalSecuritiesIdentificationNumber]
			,ISNULL([SATrustRegistrationNumber],'') [SATrustRegistrationNumber]
			,ISNULL([ForeignTrustRegistrationNumber],'') [ForeignTrustRegistrationNumber]
			,ISNULL([NonProfitOrganisationNumber],'') [NonProfitOrganisationNumber]
			,ISNULL([LegalName],'') [LegalName]
			,ISNULL([TradingName],'') [TradingName]
		FROM
			[dbo].[MasterSupplierDetail]
		WHERE
			[MasterSupplierIdentificationID] <> @MasterSupplierIdentificationID
			AND [SupplierSubClassificationID] = @SupplierSubClassificationID
		UNION ALL
		SELECT
			 ISNULL(rsd.[SupplierSubClassificationID], 0) [SupplierSubClassificationID]
			,ISNULL(rsd.[SAIDNumber], '') [SAIDNumber]
			,ISNULL(rsd.[ForeignIDNumber], '') [ForeignIDNumber]
			,ISNULL(rsd.[ForeignPassportNumber], '') [ForeignPassportNumber]
			,ISNULL(rsd.[WorkPermitNumber], '') [WorkPermitNumber]
			,ISNULL(rsd.[SACompanyNumber], '') [SACompanyNumber]
			,ISNULL(rsd.[ForeignCompanyRegistrationNumber], '') [ForeignCompanyRegistrationNumber]
			,ISNULL(rsd.[InternationalSecuritiesIdentificationNumber], '') [InternationalSecuritiesIdentificationNumber]
			,ISNULL(rsd.[SATrustRegistrationNumber], '') [SATrustRegistrationNumber]
			,ISNULL(rsd.[ForeignTrustRegistrationNumber], '') [ForeignTrustRegistrationNumber]
			,ISNULL(rsd.[NonProfitOrganisationNumber], '') [NonProfitOrganisationNumber]
			,ISNULL(rsd.[LegalName], '') [LegalName]
			,ISNULL(rsd.TradingName,'') [TradingName]
		FROM
			[dbo].[RequestSupplierDetail] rsd
		INNER JOIN [dbo].[LinkRequestSupplier] lrs ON lrs.[RequestSupplierIdentificationID] = rsd.[RequestSupplierIdentificationID]
		INNER JOIN (SELECT 
						[RequestID] 
					FROM [dbo].[Request]
					WHERE 
						[RequestStateID] <> 5
					) req  ON req.[RequestID] = lrs.[RequestID]
		WHERE
			rsd.[RequestSupplierIdentificationID] <> @RequestSupplierIdentificationID
			AND rsd.[SupplierSubClassificationID] = @SupplierSubClassificationID
		)

		INSERT INTO @HitList
			([SupplierSubClassificationID]
			,[SAIDNumber]
			,[ForeignIDNumber]
			,[ForeignPassportNumber]
			,[WorkPermitNumber]
			,[SACompanyNumber]
			,[ForeignCompanyRegistrationNumber]
			,[InternationalSecuritiesIdentificationNumber]
			,[SATrustRegistrationNumber]
			,[ForeignTrustRegistrationNumber]
			,[NonProfitOrganisationNumber]
			,[LegalName]
			,[TradingName])
		SELECT
			a.*
		FROM
			 CTE A
			,@SupplierDuplicateFirstCheck B
		WHERE
			((a.SupplierSubClassificationID = @SupplierSubClassificationID
				AND b.SupplierSubClassification = 1
				)
				OR b.SupplierSubClassification = 0
			)
			AND ((A.SAIDNumber = @SAIDNumber
					AND B.SAIDNumber = 1
					)
					OR B.SAIDNumber = 0
				)
			AND ((a.ForeignIDNumber = @ForeignIDNumber
					AND B.ForeignIDNumber = 1
					)
					OR B.ForeignIDNumber = 0
				)
			AND ((a.ForeignPassportNumber = @ForeignPassportNumber
					AND B.ForeignPassportNumber = 1
					)
					OR B.ForeignPassportNumber = 0
				)
			AND ((a.WorkPermitNumber = @WorkPermitNumber
					AND b.WorkPermitNumber = 1
					)
					OR b.WorkPermitNumber = 0
				)
			AND ((a.SACompanyNumber = @SACompanyNumber
					AND b.SACompanyNumber = 1
					)
					OR b.SACompanyNumber = 0
				)
			AND ((a.ForeignCompanyRegistrationNumber = @ForeignCompanyRegistrationNumber
					AND b.ForeignCompanyRegistrationNumber = 1
					)
					OR b.ForeignCompanyRegistrationNumber = 0
				)
			AND ((a.InternationalSecuritiesIdentificationNumber = @InternationalSecuritiesIdentificationNumber
					AND b.InternationalSecuritiesIdentificationNumber = 1
					)
					OR b.InternationalSecuritiesIdentificationNumber = 0
				)
			AND ((a.SATrustRegistrationNumber = @SATrustRegistrationNumber
					AND b.SATrustRegistrationNumber = 1
					)
					OR b.SATrustRegistrationNumber = 0
				)
			AND ((a.ForeignTrustRegistrationNumber = @ForeignTrustRegistrationNumber
					AND b.ForeignTrustRegistrationNumber = 1
					)
					OR b.ForeignTrustRegistrationNumber = 0
				)
			AND ((a.NonProfitOrganisationNumber = @NonProfitOrganisationNumber
					AND b.NonProfitOrganisationNumber = 1
					)
					OR b.NonProfitOrganisationNumber = 0
				)
			AND ((a.LegalName = @LegalName
					AND b.LegalName = 1
					)
					OR b.LegalName = 0)
			AND ((a.TradingName = @TradingName
					AND b.TradingName = 1
					)
					OR b.TradingName = 0);
		--====================
		--Results Check
		--====================
        DECLARE @HitCount INT
        SET @HitCount = (SELECT COUNT(1) FROM @HitList);

		-- ====================================================================================================
		--Second Check for match type 2
		--====================
		--Config Setup
		--====================
		DECLARE @HitListSecondCheck TABLE 
			([LegalName] VARCHAR(500) NULL
            ,[PAYENumber] VARCHAR(50) NULL
            ,[VATNumber] VARCHAR(50) NULL
            ,[IncomeTaxNumber] VARCHAR(50) NULL
            ,[AccountNumber] VARCHAR(50) NULL
            ,[SuburbID] int NULL);

		DECLARE @SupplierDuplicateSecondCheck TABLE 
			([LegalName] BIT NULL
			,[PAYE] BIT  NULL
			,[VATNumber] BIT  NULL
			,[IncomeTaxRefNumber] BIT  NULL
			,[BankAccountNumber] BIT  NULL
			,[Suburb] BIT  NULL
			,[DuplicateNotification] VARCHAR(500) NULL);

        INSERT INTO @SupplierDuplicateSecondCheck
			([LegalName]
			,[PAYE]
			,[VATNumber]
			,[IncomeTaxRefNumber]
			,[BankAccountNumber]
			,[Suburb]
			,[DuplicateNotification])
		SELECT
            B.[LegalName]
           ,B.[PAYE]
           ,B.[VATNumber]
           ,B.[IncomeTaxRefNumber]
           ,B.[BankAccountNumber]
           ,B.[Suburb]
           ,B.[SubmitDuplicateNotification]
        FROM
            [dbo].[LinkIndicator] A
        INNER JOIN [dbo].[SystemSubmitDuplicateIndicator] B ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
        WHERE
            A.[SupplierSubClassificationID] = @SupplierSubClassificationID;

		--===================================================================================================
		--Bank account and Tax subsets are optional. 
		--If the incoming(Request) record has no bank account or has not registered for tax then we need not use the rule. 
		--===================================================================================================
		DECLARE @IsTaxRegisteredFlag INT
				,@HaveBankAccountFlag INT;

		SELECT 
			@IsTaxRegisteredFlag = a.[IsRegistered]
		FROM [dbo].[RequestTax] a
		INNER JOIN [dbo].[LinkRequestTax] b ON a.[RequestTaxID] = b.[RequestTaxID]
		WHERE 
			b.[RequestDetailID] = @RequestSupplierIdentificationID;

		SELECT 
			@HaveBankAccountFlag = [HaveBankAccount]
		FROM [dbo].[RequestSupplierIdentification]
		WHERE 
			[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

		IF @HaveBankAccountFlag = 0
		BEGIN
			UPDATE @SupplierDuplicateSecondCheck
			SET BankAccountNumber = 0;
		END

		IF @IsTaxRegisteredFlag = 0 
		BEGIN
			UPDATE @SupplierDuplicateSecondCheck
			SET [PAYE] = 0,[VATNumber] = 0 ,[IncomeTaxRefNumber] = 0;
		END
		--===================================================================================================
		--SecondCheck subsetg setup
		--This gets the data for the request
		--====================
        DECLARE @AddressTemp TABLE 
			([SuburbID] INT NOT NULL);
		
		WITH CTEADDRESS AS
		(SELECT
			ISNULL(ra.[SuburbID], 0) [SuburbID]
		FROM [dbo].[RequestAddress] ra WITH (NOLOCK)
		INNER JOIN [dbo].[LinkRequestSupplierAddress] lrsa WITH (NOLOCK) ON lrsa.[RequestAddressID] = ra.[RequestAddressID]
																		AND lrsa.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		UNION
		SELECT
			ISNULL(ma.[SuburbID], 0)
		FROM [dbo].[MasterAddress] ma WITH(NOLOCK)
		INNER JOIN [dbo].[LinkMasterSupplierAddress] lmsa WITH (NOLOCK) ON lmsa.[MasterAddressID] = ma.[MasterAddressID]
																		AND lmsa.[MasterSupplierID] = @MasterSupplierIdentificationID
		)

		INSERT INTO @AddressTemp
		SELECT [SuburbID] FROM CTEADDRESS;

        DECLARE @BankTemp TABLE 
			([AccountNumber] VARCHAR(50) NOT NULL);
		
        WITH CTEBANK AS
		(SELECT
			ISNULL(ba.[AccountNumber], '') [AccountNumber]
        FROM [dbo].[RequestBankAccount] ba WITH (NOLOCK)
        INNER JOIN [dbo].[LinkRequestSupplierBankAccount] lrba WITH (NOLOCK) ON lrba.[RequestBankAccountID] = ba.[RequestBankAccountID]
        WHERE
			lrba.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		UNION
		SELECT
			ISNULL(mba.[AccountNumber], '') [AccountNumber]
        FROM [dbo].[MasterBankAccount] mba WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
        WHERE
			lmba.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
		)
		
		INSERT INTO @BankTemp
		SELECT [AccountNumber] FROM CTEBANK;

        IF EXISTS (SELECT
                        1
                    FROM
                        [dbo].[LinkRequestSupplierTax] lrstx WITH (NOLOCK)
                    WHERE
                        lrstx.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID)
            SELECT TOP 1
                @Paye = ISNULL([PAYENumber], '')
               ,@VatNumber = ISNULL([VATNumber], '')
               ,@IncomeTaxNumber = ISNULL([IncomeTaxNumber], '')
            FROM
                [dbo].[RequestTax] rtx WITH (NOLOCK)
            INNER JOIN [dbo].[LinkRequestSupplierTax] lrstx WITH (NOLOCK) ON lrstx.[RequestTaxID] = rtx.[RequestTaxID]
																			AND lrstx.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
        ELSE
            SELECT  TOP 1
                @Paye = ISNULL([PAYENumber], '')
               ,@VatNumber = ISNULL([VATNumber], '')
               ,@IncomeTaxNumber = ISNULL([IncomeTaxNumber], '')
            FROM
                [dbo].[MasterTax] rtx WITH (NOLOCK)
            INNER JOIN [dbo].[LinkMasterSupplierTax] lrstx WITH (NOLOCK) ON lrstx.[MasterTaxID] = rtx.[MasterTaxID]
																		AND lrstx.[MasterSupplierID] = @MasterSupplierIdentificationID;
		--===================================================================================================
		--SecondCheck Search Data Setup
        WITH CTE AS
		(SELECT
			 ISNULL([LegalName], '') [LegalName]
			,mtx.[PAYENumber]
			,mtx.[VATNumber]
			,mtx.[IncomeTaxNumber]
			,lmba.[AccountNumber]
			,lmsa.[SuburbID]
		FROM [dbo].[MasterSupplierDetail] A
		LEFT JOIN 
				-- Tax --
				(SELECT 
						msd.[MasterSupplierIdentificationID]
					,mt.[MasterTaxID]
					,ISNULL(mt.[PAYENumber], '') [PAYENumber]
					,ISNULL(mt.[VATNumber], '') [VATNumber]
					,ISNULL(mt.[IncomeTaxNumber], '') [IncomeTaxNumber]
				FROM [dbo].[LinkMasterSupplierTax] lmst
				INNER JOIN (SELECT 
								[MasterSupplierIdentificationID] 
							FROM [dbo].[MasterSupplierDetail]
							WHERE
									[SupplierSubClassificationID] = @SupplierSubClassificationID
							) msd ON [msd].[MasterSupplierIdentificationID] = [lmst].[MasterSupplierID]
				INNER JOIN [dbo].[MasterTax] mt ON [mt].[MasterTaxID] = [lmst].[MasterTaxID]) mtx ON mtx.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		LEFT JOIN 
				-- Bank --
				(SELECT 
						msd.[MasterSupplierIdentificationID]
					,mba.[MasterBankAccountID] 
					,ISNULL(mba.[AccountNumber], '') [AccountNumber]
				FROM [dbo].[LinkMasterBankAccount] lmba
				INNER JOIN (SELECT 
								[MasterSupplierIdentificationID]
							FROM [dbo].[MasterSupplierDetail]
							WHERE
								SupplierSubClassificationID = @SupplierSubClassificationID
							) msd  ON msd.[MasterSupplierIdentificationID] = lmba.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterBankAccount] mba ON mba.[MasterBankAccountID] = lmba.[MasterBankAccountID]) lmba ON [lmba].[MasterSupplierIdentificationID] = [A].[MasterSupplierIdentificationID]
		LEFT JOIN
				-- Address --
				(SELECT
						msd.[MasterSupplierIdentificationID]
					,ma.[MasterAddressID]
					,ISNULL(ma.[SuburbID], 0) [SuburbID]
				FROM [dbo].[LinkMasterSupplierAddress] lmsa
				INNER JOIN (SELECT 
								[MasterSupplierIdentificationID] 
							FROM [dbo].[MasterSupplierDetail]
							WHERE 
								[SupplierSubClassificationID] = @SupplierSubClassificationID) msd ON msd.[MasterSupplierIdentificationID] = lmsa.[MasterSupplierID]
				INNER JOIN [dbo].[MasterAddress] ma ON [ma].[MasterAddressID] = [lmsa].[MasterAddressID]) lmsa ON [lmsa].[MasterSupplierIdentificationID] = [A].[MasterSupplierIdentificationID]
		WHERE
			A.[MasterSupplierIdentificationID] <> @MasterSupplierIdentificationID 
			AND A.[SupplierSubClassificationID] = @SupplierSubClassificationID
		UNION
		SELECT
			CASE si.[MasterSupplierIdentificationID]
				WHEN 0 
						THEN ISNULL(sd.[LegalName], '')
						ELSE ISNULL(msd.[LegalName], '')
			END [LegalName]
			,ISNULL(rtx.[PAYENumber], '') [PAYENumber]
			,ISNULL(rtx.[VATNumber], '') [VATNumber]
			,ISNULL(rtx.[IncomeTaxNumber], '') [IncomeTaxNumber]
			,ISNULL(rba.[AccountNumber], '') [AccountNumber]
			,ISNULL(ra.[SuburbID], '') [SuburbID]
		FROM [dbo].[RequestSupplierIdentification] si
		INNER JOIN (SELECT 
							lrs.[RequestSupplierIdentificationID]
					FROM [dbo].[LinkRequestSupplier] lrs
					INNER JOIN [dbo].[Request] r ON [r].[RequestID] = [lrs].[RequestID]
																AND r.[RequestStateID] <> 5
					INNER JOIN [RequestSupplierDetail] rsd ON rsd.[RequestSupplierIdentificationID] = lrs.[RequestSupplierIdentificationID]
																			AND rsd.[SupplierSubClassificationID] = @SupplierSubClassificationID
					WHERE
						lrs.[RequestSupplierIdentificationID] <> @RequestSupplierIdentificationID
					) req  ON req.[RequestSupplierIdentificationID] = si.[RequestSupplierIdentificationID]
		LEFT JOIN (
					SELECT 
							A.[RequestSupplierIdentificationID]
						,A.[LegalName] 
					FROM [dbo].[RequestSupplierDetail] A
					INNER JOIN [dbo].[LinkRequestSupplier] lrs ON lrs.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
					INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
																AND r.[RequestStateID] <> 5
					WHERE
						A.[SupplierSubClassificationID] = @SupplierSubClassificationID
					) sd ON [sd].[RequestSupplierIdentificationID] = [si].[RequestSupplierIdentificationID]
		LEFT JOIN (SELECT 
						[MasterSupplierIdentificationID]
						,[LegalName]
					FROM [dbo].[MasterSupplierDetail]
					WHERE 
						[SupplierSubClassificationID] = @SupplierSubClassificationID
					) msd ON si.[MasterSupplierIdentificationID] = msd.[MasterSupplierIdentificationID]
		-- TAX --
		LEFT JOIN (
					SELECT 
							lrstx.[RequestSupplierIdentificationID]
						,rt.[PAYENumber][PAYENumber]
						,rt.[VATNumber][VATNumber]
						,rt.[IncomeTaxNumber][IncomeTaxNumber]
					FROM [dbo].[LinkRequestSupplierTax] lrstx
					INNER JOIN [dbo].[RequestTax] rt ON [rt].[RequestTaxID] = [lrstx].[RequestTaxID]
					INNER JOIN [dbo].[LinkRequestSupplier] lrs ON lrs.[RequestSupplierIdentificationID] = lrstx.[RequestSupplierIdentificationID]
					INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
																AND r.[RequestStateID] <> 5
					INNER JOIN [dbo].[RequestSupplierDetail] rsd ON rsd.[RequestSupplierIdentificationID] = lrs.[RequestSupplierIdentificationID]
																			AND rsd.[SupplierSubClassificationID] = @SupplierSubClassificationID
		) rtx ON rtx.[RequestSupplierIdentificationID] = si.[RequestSupplierIdentificationID]
		-- Bank Account --
		LEFT JOIN (
					SELECT 
							lrba.[RequestSupplierIdentificationID]
						,rba.[AccountNumber]
					FROM [LinkRequestSupplierBankAccount] lrba
					INNER JOIN [dbo].[RequestBankAccount] rba ON [rba].[RequestBankAccountID] = [lrba].[RequestBankAccountID]
					INNER JOIN [dbo].[LinkRequestSupplier] lrs ON lrs.RequestSupplierIdentificationID = lrba.[RequestSupplierIdentificationID]
					INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
																AND r.[RequestStateID] <> 5
					INNER JOIN [dbo].[RequestSupplierDetail] rsd ON rsd.[RequestSupplierIdentificationID] = lrs.[RequestSupplierIdentificationID]
																			AND rsd.[SupplierSubClassificationID] = @SupplierSubClassificationID
					) rba ON rba.[RequestSupplierIdentificationID] = si.[RequestSupplierIdentificationID]
		-- Address --
		LEFT JOIN (
					SELECT 
							lra.[RequestSupplierIdentificationID]
						,ra.[SuburbID]
					FROM [dbo].[LinkRequestSupplierAddress] lra
					INNER JOIN [dbo].[RequestAddress] ra ON [ra].[RequestAddressID] = [lra].[RequestAddressID]
					INNER JOIN [dbo].[LinkRequestSupplier] lrs ON lrs.[RequestSupplierIdentificationID] = lra.[RequestSupplierIdentificationID]
					INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
															AND r.[RequestStateID] <> 5
					INNER JOIN [dbo].[RequestSupplierDetail] rsd ON rsd.[RequestSupplierIdentificationID] = lra.[RequestSupplierIdentificationID]
																			AND rsd.[SupplierSubClassificationID] = @SupplierSubClassificationID
					) ra ON ra.[RequestSupplierIdentificationID] = si.[RequestSupplierIdentificationID]
		)
		--===================================================================================================
		--Search 
		INSERT INTO @HitListSecondCheck
		SELECT
            a.*
        FROM
            CTE A
           ,@SupplierDuplicateSecondCheck B
        WHERE
            ((a.PAYENumber = @Paye AND b.PAYE = 1) OR b.PAYE = 0)
            AND ((A.VATNumber = @VatNumber AND B.VATNumber = 1) OR B.VATNumber = 0)
            AND ((a.IncomeTaxNumber = @IncomeTaxNumber AND b.IncomeTaxRefNumber = 1) OR b.IncomeTaxRefNumber = 0)
            AND ((a.SuburbID IN (SELECT
                                    [SuburbID]
                                 FROM
                                    @AddressTemp)
                  AND b.Suburb = 1
                 )
                 OR b.Suburb = 0
                )
            AND ((a.AccountNumber in (SELECT
                                        [AccountNumber]
                                     FROM
                                        @BankTemp
                                    )
                  AND b.BankAccountNumber = 1) OR b.BankAccountNumber = 0)
            AND ((a.LegalName = @LegalName AND b.LegalName = 1) OR b.LegalName = 0);
		--====================
		--Results Check
		--====================
        DECLARE @HitCountSecondCheck INT;
        SET @HitCountSecondCheck = (SELECT COUNT(1) FROM @HitListSecondCheck);
		--====================
		--Final Results Check
		--====================
        IF @HitCount >= 1 AND @HitCountSecondCheck < 1
            BEGIN
                SELECT TOP 1
                    '1' [MatchType]
                   ,DuplicateNotification [ResponseMessage]
                FROM
                    @SupplierDuplicateFirstCheck;
            END
        ELSE
            IF @HitCount >= 1 AND @HitCountSecondCheck >= 1
                SELECT TOP 1
                    '2' [MatchType]
                   ,DuplicateNotification [ResponseMessage]
                FROM
                    @SupplierDuplicateSecondCheck;
            ELSE
                SELECT
                    0 [MatchType]
                   ,'' [ResponseMessage];
    END
GO
