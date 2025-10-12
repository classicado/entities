USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetSupplierIdentifierLinkedAtBank]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Abram Mmako
-- Create date: 
-- Description:	Get SupplierBankAccount Data per supplier
-- USage:		EXEC [dbo].[RPTGetSupplierIdentifierLinkedAtBank] 'MAAA0129568', '0AFEEDCA-349F-4C8A-8B6F-7658E9AF8B4C'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTGetSupplierIdentifierLinkedAtBank]
    @SupplierNumber VARCHAR(11)
   ,@SupplierRegistrationSecurityNumber VARCHAR(36)
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT, @IsMunicipalitySupplier Bit, @PrefferedText Varchar(50);

		SELECT
			@SupplierIdentificationID = SI.[MasterSupplierIdentificationID],
			@IsMunicipalitySupplier = (CASE WHEN ((D.SupplierClassificationID = 5 OR D.SupplierClassificationID = 6) AND ISNULL(D.OoSIDNumber, '') <> '')
				THEN CAST(1 AS BIT)
			ELSE CAST(0 AS BIT) END)
		FROM
			[dbo].[MasterSupplierIdentification] SI
			INNER JOIN MasterSupplierDetail D
				ON D.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
		WHERE
			[SupplierNumber] = @SupplierNumber AND [SupplierRegistrationSecurityNumber] = @SupplierRegistrationSecurityNumber;


		if(@IsMunicipalitySupplier = 1)
		BEGIN
			SET @PrefferedText = 'PRIMARY ACCOUNT'
		END else
		begin
			SET @PrefferedText = 'PREFERRED ACCOUNT'
		end

			IF OBJECT_ID('tempdb..#BankResponses') IS NOT NULL
			DROP TABLE #BankResponses;

		IF (@SupplierIdentificationID) > 0
		BEGIN

			-- Create Temp Table --
			DECLARE @SupplierBankAcc TABLE
				([MasterBankAccountID] INT NOT NULL
				,[BankAccountType]  VARCHAR(50) NULL
				,[BankName] VARCHAR(50) NULL
				,[BranchNumber] VARCHAR(50) NULL
				,[BranchName] VARCHAR(50) NULL
				,[AccountNumber] VARCHAR(50) NULL
				,[AccountHolder] VARCHAR(500) NULL
				,[IsPreferredAccount] VARCHAR(50) NULL
				,[ActiveStartDate]  VARCHAR(300) NULL 
				,[ActiveEndDate]  VARCHAR(300) NULL 
				,[BankVerificationStatusName] VARCHAR(100) NULL
				,[AddressLine1]	 VARCHAR(50) NULL
				,[AddressLine2]	 VARCHAR(250) NULL
				,[CountryCode] VARCHAR(50) NULL
				,[CountryName] VARCHAR(250) NULL
				,[ZipCode] VARCHAR(50) NULL
				,[Status] VARCHAR(50) NULL
				,[CreatedUser] VARCHAR(50) NULL
				,[CreatedDate]  VARCHAR(300) NULL
				,[EditUser] VARCHAR(50) NULL
				,[EditDate]  VARCHAR(300) NULL
				,[IsForeignBankAccount] VARCHAR(50) NULL
				,[BankVerificationResponse] VARCHAR(3000) NULL
				,[ResponseDate] VARCHAR(500) NULL 
				,DaysLapsed int null
                ,IsIdentifierLinkedAtBank  varchar(10) null
				,IsSharedFundingAccount  varchar(10) null
				,FundingPartners   varchar(600) null );

			-- Non Foreign and Verification Succeeded --
			INSERT INTO @SupplierBankAcc
			SELECT
				 B.[MasterBankAccountID]
				,C.[Name] AS [BankAccountType]
				,CASE WHEN B.[BankName] = '' THEN NULL ELSE B.[BankName] END [BankName]
				,CASE WHEN B.[BranchNumber] = '' THEN NULL ELSE B.[BranchNumber] END AS [BranchNumber]
				,CASE WHEN B.[BranchName] = '' THEN NULL ELSE B.[BranchName] END AS [BranchName]
				,CASE WHEN B.[AccountNumber] = '' THEN NULL ELSE B.[AccountNumber] END AS [AccountNumber]
				,CASE WHEN B.[AccountHolder] = '' THEN NULL ELSE B.[AccountHolder] END AS [AccountHolder]
				,CASE WHEN (B.[IsPreferredAccount] = 1) THEN 'Yes'WHEN (B.[IsPreferredAccount] = 0) THEN 'No' END AS [IsPreferredAccount]
				,CASE WHEN B.[ActiveStartDate] = '' THEN NULL ELSE CONVERT(VARCHAR, B.[ActiveStartDate], 113) END AS [ActiveStartDate]
				,CASE WHEN B.[ActiveEndDate] = '' THEN NULL ELSE CONVERT(VARCHAR, B.[ActiveEndDate], 113) END AS [ActiveEndDate]
				,F.[Name] [BankVerificationStatusName]
				,NULL [AddressLine1]
				,NULL [AddressLine2]	
				,NULL [CountryCode]
				,NULL [CountryName]
				,NULL [ZipCode]
				,CASE WHEN (B.[IsActive] = 0 OR B.[IsActive] = '') THEN 'Inactive' ELSE 'Active' END [Status]
				,D.[Email] [CreatedUser]
				,CONVERT(VARCHAR, B.[CreatedDate], 113) [CreatedDate]
				,E.[Email] [EditUser]
				,CONVERT(VARCHAR, B.[EditDate], 113) [EditDate]
				,CASE WHEN B.[IsForeignBankAccount] = 0 THEN NULL WHEN B.[IsForeignBankAccount] = 1 then 'Yes' END [IsForeignBankAccount]
				,NULL AS  [BankVerificationResponse]
				,NULL AS ResponseDate
				,NULL AS DaysLapsed
				,B.IsIdentifierLinkedAtBank
				,Case when b.IsSharedFundingAccount = 1 then 'Yes' when b.IsSharedFundingAccount = 0 then 'No' END AS IsSharedFundingAccount
				, NULL AS FundingPartners
			FROM [LinkMasterBankAccount] A
			INNER JOIN [MasterBankAccount] B ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
													AND B.[IsActive] = 1
													AND B.[IsPreferredAccount] = 1
													AND B.[IsForeignBankAccount] = 0
													AND	B.[BankVerificationStatusID] = 4
			INNER JOIN [dbo].[MDBankAccountType] C ON C.[BankAccountTypeID] = B.[BankAccountTypeID]
			INNER JOIN [dbo].[ContactDetails] D ON D.[UserID] = B.[CreatedUserID]
			INNER JOIN [dbo].[ContactDetails] E ON E.[UserID] = B.[EditUserID]
			INNER JOIN [dbo].[MDBankVerificationStatus] F ON  F.[BankVerificationStatusID] = B.[BankVerificationStatusID]
			WHERE
				A.[MasterSupplierIdentificationID] = @SupplierIdentificationID;

			-- Non Foreign and Not Verification Succeeded --
			INSERT INTO @SupplierBankAcc
			SELECT 
				 B.[MasterBankAccountID]
				,NULL [BankAccountType]
				,NULL [BankName]
				,NULL [BranchNumber]
				,NULL [BranchName]
				,NULL [AccountNumber]
				,NULL [AccountHolder]
				,CASE WHEN (B.[IsPreferredAccount] = 1) THEN 'Yes'WHEN (B.[IsPreferredAccount] = 0) THEN 'No' END AS [IsPreferredAccount]
				,NULL [ActiveStartDate]
				,NULL [ActiveEndDate]
				,C.[Name] [BankVerificationStatusName]
				,NULL [AddressLine1]
				,NULL [AddressLine2]
				,NULL [CountryCode]
				,NULL [CountryName]
				,NULL [ZipCode]
				,NULL [Status]
				,NULL [CreatedUser]
				,NULL [CreatedDate]
				,NULL [EditUser]
				,CONVERT(VARCHAR, B.[EditDate], 113) [EditDate]
				,NULL [IsForeignBankAccount]
				,NULL AS [BankVerificationResponse]
				,NULL AS ResponseDate
				,NULL AS DaysLapsed
				,B.IsIdentifierLinkedAtBank
				,Case when b.IsSharedFundingAccount = 1 then 'Yes' when b.IsSharedFundingAccount = 0 then 'No' END AS IsSharedFundingAccount
				, NULL AS FundingPartners
			FROM [dbo].[LinkMasterBankAccount] A
			INNER JOIN [dbo].[MasterBankAccount] B ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
														AND B.[IsActive] = 1	
														AND B.[IsPreferredAccount] = 1	
														AND B.[IsForeignBankAccount] = 0
														AND B.[BankVerificationStatusID] <> 4
			INNER JOIN [dbo].[MDBankVerificationStatus] C ON  C.[BankVerificationStatusID] = B.[BankVerificationStatusID]
			WHERE
				A.[MasterSupplierIdentificationID] = @SupplierIdentificationID;

			-- Foreign Bank Accounts --
			INSERT INTO @SupplierBankAcc
			SELECT 
				 B.[MasterBankAccountID]
				,C.[Name] [BankAccountType]
				,B.[BankName]
				,B.[BranchNumber]
				,B.[BranchName]
				,B.[AccountNumber]
				,B.[AccountHolder]
				,CASE WHEN (B.[IsPreferredAccount] = 1) THEN 'Yes' WHEN (B.[IsPreferredAccount] = 0) THEN 'No'  END [IsPreferredAccount]
				,B.[ActiveStartDate]
				,B.[ActiveEndDate]
				,'Manual Verification Required' [BankVerificationStatusName]
				,B.[AddressLine1]
				,B.[AddressLine2]
				,F.[Code] [CountryCode]
				,F.[Name] [CountryName]
				,B.[PostalCode] [ZipCode]
				,CASE WHEN (B.[IsActive] = 1) THEN 'Active' ELSE 'Inactive' END [Status]
				,D.[Email] [CreatedUser]
				,CONVERT(VARCHAR, B.[CreatedDate], 113) [CreatedDate]
				,E.[Email] [EditUser]
				,CONVERT(VARCHAR, B.[EditDate], 113) [EditDate]
				,'Yes' [IsForeignBankAccount]
				,NULL AS  [BankVerificationResponse]
				,NULL AS ResponseDate
				,NULL AS DaysLapsed
				,B.IsIdentifierLinkedAtBank
				,Case when b.IsSharedFundingAccount = 1 then 'Yes' when b.IsSharedFundingAccount = 0 then 'No' END AS IsSharedFundingAccount
				, NULL AS FundingPartners
			FROM [LinkMasterBankAccount] A
			INNER JOIN [dbo].[MasterBankAccount] B ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
														AND B.[IsActive] = 1
														AND B.[IsPreferredAccount] = 1
														AND B.IsForeignBankAccount = 1
			INNER JOIN [dbo].[MDBankAccountType] C ON C.[BankAccountTypeID] = B.[BankAccountTypeID]
			INNER JOIN [dbo].[ContactDetails] D ON D.[UserID] = B.[CreatedUserID]
			INNER JOIN [dbo].[ContactDetails] E ON E.[UserID] = B.[EditUserID]
			INNER JOIN [dbo].[MDCountry] F ON F.[CountryID] = B.[CountryID]
			WHERE
				A.[MasterSupplierIdentificationID] = @SupplierIdentificationID;


		--insert latest banks statuses--
		SELECT  DISTINCT mba.MasterBankaccountID,ResponseDate
				   ,(select [dbo].[fn_BusinessDaysElapsed] (mbavr.ResponseDate)) as DaysLapsed
					,BankverificationResponse = stuff(
					(Select DISTINCT '-' +CAST(mdbvr.Name AS VARCHAR(500))
					FROM MASTERBANKACCOUNTVERIFICATIONRESPONSE mbavr2
					INNER JOIN MDBankVerificationResponse mdbvr ON mdbvr.BankVerificationResponseID = mbavr2.BankVerificationResponseID
					WHERE mbavr2.MasterBankAccountID = mbavr.MasterBankAccountID
					FOR XML PATH('')
					),1,1,''
		)
		Into #BankResponses
		FROM  MasterBankAccountVerificationResponse mbavr
		INNER JOIN MasterBankAccount mba ON mba.MasterBankAccountID = mbavr.MasterBankAccountID
		INNER JOIN LinkMasterBankAccount lmba ON lmba.MasterBankAccountID = mba.MasterBankAccountID
		INNER JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = lmba.MasterSupplierIdentificationID
		AND msi.MasterSupplierIdentificationID = @SupplierIdentificationID
		 AND ResponseDate = (  SELECT MAX(ResponseDate) 
								  FROM MasterBankAccountVerificationResponse 
								  WHERE MasterBankAccountID = mbavr.MasterBankAccountID
							   )
		AND mba.BankVerificationStatusID = 2

	update 	@SupplierBankAcc set IsIdentifierLinkedAtBank = (select case when IsIdentifierLinkedAtBank = '0' then 'No'
															when IsIdentifierLinkedAtBank = '1' then 'Yes'
															else IsIdentifierLinkedAtBank  end as IsIdentifierLinkedAtBank)

	 Update a   SET  a.BankVerificationResponse = br.BankverificationResponse  
					,a.[ResponseDate] = CASE WHEN br.ResponseDate = '1900-01-01 00:00:00.000' THEN NULL 
										ELSE CONVERT(VARCHAR,br.ResponseDate, 113) END
					,a.DaysLapsed = br.DaysLapsed
				FROM  @SupplierBankAcc a inner join #BankResponses br 
				ON a.MasterBankAccountID = br.MasterBankAccountID


	IF  EXISTS(select top 1 IsIdentifierLinkedAtBank FROM @SupplierBankAcc)
	BEGIN
		select top 1 IsIdentifierLinkedAtBank
		from @SupplierBankAcc
	END
	ELSE 
	BEGIN
		select '' AS IsIdentifierLinkedAtBank
	END

	END
		ELSE
		BEGIN
			SELECT '' AS IsIdentifierLinkedAtBank
		END
 END
GO
