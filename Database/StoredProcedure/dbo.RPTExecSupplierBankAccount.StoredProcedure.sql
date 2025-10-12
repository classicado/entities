USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierBankAccount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierBankAccount Data per supplier
-- USage:		EXEC [dbo].[RPTExecSupplierBankAccount] 'MAAA0129568', '0AFEEDCA-349F-4C8A-8B6F-7658E9AF8B4C'
-- =======================================================================
CREATE PROCEDURE [dbo].[RPTExecSupplierBankAccount]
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


			-- Pivot Data --
			SELECT
				[MasterBankAccountID]
			   ,TempPivot.[Property]
			   ,TempPivot.[Value]
			INTO
				#SupplierBankAccPvt
			FROM
				(SELECT
					[MasterBankAccountID]
				   ,CONVERT(SQL_VARIANT, [BankAccountType]) AS [Account type]
				   ,CONVERT(SQL_VARIANT, [BankName]) AS [Bank]
				   ,CONVERT(SQL_VARIANT, [Status]) AS [Status]
				   ,CONVERT(SQL_VARIANT, [BranchNumber]) AS [Branch number]
				   ,CONVERT(SQL_VARIANT, [BranchName]) AS [Branch name]
				   ,CONVERT(SQL_VARIANT, [AccountNumber]) AS [Account number]
				   ,CONVERT(SQL_VARIANT, [AccountHolder]) AS [Account holder]
				   ,CONVERT(SQL_VARIANT, [IsPreferredAccount]) AS [Is this a preferred account?]
				   ,CONVERT(SQL_VARIANT, [ActiveStartDate]) AS [Active start date]
				   ,CONVERT(SQL_VARIANT, [ActiveEndDate]) AS [Active end date]
				   ,CONVERT(SQL_VARIANT, [CreatedUser]) AS [Created by]
				   ,CONVERT(SQL_VARIANT, [CreatedDate]) AS [Created date]
				   ,CONVERT(SQL_VARIANT, [EditUser]) AS [Edit by]
				   ,CONVERT(SQL_VARIANT, [EditDate]) AS [Edit date]
				   ,CONVERT(SQL_VARIANT, [BankVerificationStatusName]) AS [Bank Verification Status]
				   ,CONVERT(SQL_VARIANT, [IsForeignBankAccount]) AS [Foreign Bank Account]
				   ,CONVERT(SQL_VARIANT, [AddressLine1])	AS [Address Line1]
				   ,CONVERT(SQL_VARIANT, [AddressLine2]) AS [Address Line2]
					,CONVERT(SQL_VARIANT, [CountryName]) AS [Country Name]
					,CONVERT(SQL_VARIANT, [ZipCode]) AS [Zip Code]
					,CONVERT(SQL_VARIANT, [BankVerificationResponse]) AS [Bank Verification Response]
					,CONVERT(SQL_VARIANT, [ResponseDate]) AS [Response date]
				,CONVERT(SQL_VARIANT, [DaysLapsed]) AS [Business days since last update] 
				,CONVERT(SQL_VARIANT, [IsIdentifierLinkedAtBank]) AS [Is the identifier linked at the bank]
				 FROM
					@SupplierBankAcc
				) Person UNPIVOT ( Value FOR Property IN ([Account type], [Bank],
														  [Branch Number],
														  [Branch Name],
														  [Account Number],
														  [Account Holder],
														  [Bank Verification Status],
														  [Foreign Bank Account],
														  [Is this a preferred account?],
														  --[Active Start Date],
														  --[Active End Date]
														  --[Status]
														  --, [Created by],
														  --[Created Date],
														  --[Edit by], 
														  [Edit Date],
													  		[Address Line1]
														   ,[Address Line2]
															,[Country Name]
															,[Zip Code]
															,[Bank Verification Response]
															,[Response date]
															,[Business days since last update]
															,[Is the identifier linked at the bank]) ) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
			WITH CTE
			AS (SELECT
					 C
					,ROW_NUMBER() OVER (PARTITION BY MasterBankAccountID, C ORDER BY SR) AS R
					,DENSE_RANK() OVER (ORDER BY MasterBankAccountID) AS B
					,MasterBankAccountID
					,Property
					,value
				FROM
				(SELECT
					NTILE(2) OVER (ORDER BY SR) AS C
					,SR
					,MasterBankAccountID
					,Property
					,Value
					FROM
					(SELECT
						ROW_NUMBER() 
					 OVER (PARTITION BY MasterBankAccountID 
					 ORDER BY 
						(SELECT
							0
						)) AS SR
						,MasterBankAccountID
						,Property
						,Value
						FROM
						#SupplierBankAccPvt
					) AS A
				) AS B
				),
			CTEWITHBLANKS
			AS (SELECT
					 CTE1.MasterBankAccountID
					,CTE1.B
					,CTE1.R
					,CTE1.Property [Col1Property]
					,CTE1.Value [Col1Val]
					,NULL [Blank]
					,CTE2.Property [Col2Property]
					,CTE2.Value [Col2Val]
				FROM
					CTE AS CTE1
				LEFT JOIN CTE AS CTE2 ON CTE2.C = 2
										AND CTE2.R = CTE1.R
										AND CTE2.B = CTE1.B
				WHERE
					CTE1.C = 1
				UNION
				SELECT
					 CTE2.MasterBankAccountID
					,CTE2.B
					,CTE2.R
					,CTE1.Property AS Col1Property
					,CTE1.Value AS Col1Val
					,NULL AS Blank
					,CTE2.Property AS Col2Property
					,CTE2.Value AS Col2Val
				FROM
					CTE AS CTE1
				RIGHT JOIN CTE AS CTE2 ON CTE1.C = 1
										AND CTE2.R = CTE1.R
										AND CTE2.B = CTE1.B
				WHERE
					CTE2.C = 2
				),
			CTEBankAccType
			AS (SELECT
					sbacc.MasterBankAccountID
					,@PrefferedText  AS AddressType
					,'' AS Col2
					,'' AS Col3
					,'' AS Col4
					,'' AS Col5
					,'' AS Col6
					,'' AS Col7
				FROM
					@SupplierBankAcc sbacc
				INNER JOIN CTEWITHBLANKS ON CTEWITHBLANKS.MasterBankAccountID = sbacc.MasterBankAccountID
				),
			FinalCTE
			AS (
			SELECT DISTINCT
					 CTEWITHBLANKS.MasterBankAccountID
					,0 AS B
					,0 AS R
					,AddressType AS Col1Property
					,Col2 AS Ba
					,Col3 AS Col1Val
					,Col4 AS Blank
					,Col5 AS Col2Property
					,Col6 AS Bi
					,Col7 AS Col2Val
				FROM
					CTEBankAccType
				INNER JOIN CTEWITHBLANKS ON CTEBankAccType.MasterBankAccountID = CTEWITHBLANKS.MasterBankAccountID
				UNION
				SELECT
					 MasterBankAccountID
					,B
					,R
					,Col1Property
					,'' AS Ba
					,Col1Val
					,Blank
					,Col2Property
					,'' AS Bi
					,Col2Val
				FROM
					CTEWITHBLANKS)

				SELECT
					Col1Property
				   ,Ba
				   ,Col1Val
				   ,Blank
				   ,Col2Property
				   ,Bi
				   ,Col2Val
				FROM
					FinalCTE
				ORDER BY
					MasterBankAccountID
				   ,B
				   ,R;

			-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#SupplierBankAcc') IS NOT NULL
				DROP TABLE #SupplierBankAcc;
			IF OBJECT_ID('tempdb..#SupplierBankAccPvt') IS NOT NULL
				DROP TABLE #SupplierBankAccPvt;
			IF OBJECT_ID('tempdb..#BankResponses') IS NOT NULL
				DROP TABLE #BankResponses;

		END
    END
GO
