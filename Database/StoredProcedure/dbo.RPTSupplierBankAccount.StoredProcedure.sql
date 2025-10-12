USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierBankAccount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierBankAccount Data per supplier
-- =======================================================================
CREATE PROCEDURE [dbo].[RPTSupplierBankAccount]
    @SupplierNumber VARCHAR(11)
   ,@SupplierRegistrationSecurityNumber VARCHAR(36)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT, @IsMunicipalitySupplier Bit;
        SELECT
            @SupplierIdentificationID = SI.[MasterSupplierIdentificationID],
			@IsMunicipalitySupplier = (CASE WHEN ((D.SupplierClassificationID = 5 OR D.SupplierClassificationID = 6) AND ISNULL(D.OoSIDNumber, '') <> '')
				THEN CAST(1 AS BIT)
			ELSE CAST(0 AS BIT) END)
        FROM
            [dbo].[MasterSupplierIdentification] SI WITH (NOLOCK)
			INNER JOIN MasterSupplierDetail D
				ON D.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
        WHERE
            [SupplierNumber] = @SupplierNumber;

		IF OBJECT_ID('tempdb..#SupplierBankAcc') IS NOT NULL
			DROP TABLE #SupplierBankAcc;
		IF OBJECT_ID('tempdb..#SupplierBankAccPvt') IS NOT NULL
			DROP TABLE #SupplierBankAccPvt;
		IF OBJECT_ID('tempdb..#BankResponses') IS NOT NULL
			DROP TABLE #BankResponses;


DECLARE @SupplierBankAcc TABLE(
[MasterBankAccountID] VARCHAR(300) NULL,
[BankAccountType]  VARCHAR(300) NULL,
[BankName] VARCHAR(300) NULL,
[BranchNumber] VARCHAR(300) NULL,
[BranchName] VARCHAR(300) NULL,
[AccountNumber] VARCHAR(300) NULL,
[AccountHolder] VARCHAR(300) NULL,
[IsPreferredAccount] VARCHAR(10) NULL,
[ActiveStartDate] VARCHAR(300) NULL,
[ActiveEndDate] VARCHAR(300) NULL,
BankVerificationStatusName VARCHAR(300) NULL,
AddressLine1	 VARCHAR(300) NULL,
AddressLine2	 VARCHAR(300) NULL,
CountryCode VARCHAR(10) NULL,
CountryName VARCHAR(300) NULL,
ZipCode VARCHAR(20) NULL,
[Status] VARCHAR(30) NULL,
[CreatedUser] VARCHAR(300) NULL,
[CreatedDate] VARCHAR(30) NULL,
[EditUser] VARCHAR(300) NULL,
[EditDate] VARCHAR(30) NULL,
IsForeignBankAccount varchar(10) null,
BankVerificationResponse VARCHAR(300) NULL,
[ResponseDate] VARCHAR(500) NULL,
DaysLapsed int null,
IsIdentifierLinkedAtBank  varchar(10) null,
IsSharedFundingAccount  varchar(10) null,
FundingPartners   varchar(600) null )

		-- Get Data --
INSERT INTO @SupplierBankAcc 
([MasterBankAccountID],
[BankAccountType],
[BankName],
[BranchNumber],
[BranchName],
[AccountNumber],
[AccountHolder],
[IsPreferredAccount],
[ActiveStartDate],
[ActiveEndDate],
BankVerificationStatusName,
AddressLine1,
AddressLine2,
CountryCode,
CountryName,
ZipCode,
[Status],
[CreatedUser],
[CreatedDate],
[EditUser],
[EditDate],
IsForeignBankAccount,
IsIdentifierLinkedAtBank,
IsSharedFundingAccount,
FundingPartners
)
        SELECT
            mba.[MasterBankAccountID]
           ,mdbat.Name AS [BankAccountType]
           ,CASE WHEN mba.[BankName] = '' THEN NULL
                 ELSE mba.[BankName]
            END [BankName]
           ,CASE WHEN mba.[BranchNumber] = '' THEN NULL
                 ELSE mba.[BranchNumber]
            END AS [BranchNumber]
           ,CASE WHEN mba.[BranchName] = '' THEN NULL
                 ELSE mba.[BranchName]
            END AS [BranchName]
           ,CASE WHEN mba.[AccountNumber] = '' THEN NULL
                 ELSE mba.[AccountNumber]
            END AS [AccountNumber]
           ,CASE WHEN mba.[AccountHolder] = '' THEN NULL
                 ELSE mba.[AccountHolder]
            END AS [AccountHolder]
           ,CASE WHEN mba.[IsPreferredAccount] = 0 THEN 'No'
                 WHEN mba.[IsPreferredAccount] = '' THEN NULL
                 WHEN mba.[IsPreferredAccount] = 1 THEN 'Yes'
            END AS [IsPreferredAccount]
           ,CASE WHEN mba.[ActiveStartDate] = '' THEN NULL
				 WHEN mba.[ActiveStartDate] = '1900-01-01 00:00:00.000' THEN NULL
                 ELSE CONVERT(VARCHAR, mba.[ActiveStartDate], 113)
            END AS [ActiveStartDate]
           ,CASE WHEN mba.[ActiveEndDate] = '' THEN NULL
				 WHEN mba.[ActiveEndDate] = '1900-01-01 00:00:00.000' THEN NULL
                 ELSE CONVERT(VARCHAR, mba.[ActiveEndDate], 113)
            END AS [ActiveEndDate]
			,mdbavs.name  AS BankVerificationStatusName
			,NULL AS AddressLine1	
			,NULL AS AddressLine2	
			,NULL AS CountryCode
			,NULL AS CountryName
			,NULL AS ZipCode
            ,CASE WHEN mba.[IsActive] = 0  THEN 'Inactive'
				 WHEN mba.[IsActive]  = '' THEN NULL 
				  WHEN mba.[IsActive]  = 1 THEN 'Active' END [Status]
           ,cdc.[Email] [CreatedUser]
           ,CONVERT(VARCHAR, mba.[CreatedDate], 113) [CreatedDate]
           ,cde.[Email] [EditUser]
           ,CONVERT(VARCHAR, mba.[EditDate], 113) [EditDate]
		   ,CASE WHEN IsForeignBankAccount = 0 THEN 'No' 
			WHEN IsForeignBankAccount = 1 THEN 'Yes' END AS IsForeignBankAccount
			,mba.IsIdentifierLinkedAtBank
			,Case when mba.IsSharedFundingAccount = 1 then 'Yes' when mba.IsSharedFundingAccount = 0 then 'No'  END AS IsSharedFundingAccount
			, NULL AS FundingPartners
		FROM
            [dbo].[MasterBankAccount] mba WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterBankAccount] lmsba WITH (NOLOCK) ON lmsba.[MasterBankAccountID] = mba.[MasterBankAccountID]
        INNER JOIN (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                        AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmsba.[MasterSupplierIdentificationID]
				AND mba.BankVerificationStatusID = 4
				AND mba.IsForeignBankAccount = 0
        INNER JOIN [dbo].[MDBankAccountType] mdbat ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
        INNER JOIN [dbo].[ContactDetails] cdc ON cdc.[UserID] = mba.[CreatedUserID]
        INNER JOIN [dbo].[ContactDetails] cde ON cde.[UserID] = mba.[EditUserID]
		INNER JOIN MDBankVerificationStatus mdbavs WITH (NOLOCK) ON  mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
		


INSERT INTO @SupplierBankAcc ([MasterBankAccountID],
			[BankAccountType],
			[BankName],
			[BranchNumber],
			[BranchName],
			[AccountNumber],
			[AccountHolder]
		,[IsPreferredAccount],
		[ActiveStartDate],
		[ActiveEndDate],
		BankVerificationStatusName,
		AddressLine1,
		AddressLine2,
		CountryCode,
		CountryName,
		ZipCode,
		[Status],
		[CreatedUser],
		[CreatedDate],
		[EditUser],
		[EditDate],
		IsForeignBankAccount,
		IsIdentifierLinkedAtBank,
		IsSharedFundingAccount,
		FundingPartners
		)
        SELECT
            mba.[MasterBankAccountID]
           ,NULL AS   [BankAccountType]
           ,NULL AS   [BankName]
           ,NULL AS   [BranchNumber]
           ,NULL AS   [BranchName]
           ,NULL AS   [AccountNumber]
           ,NULL AS   [AccountHolder]
           ,CASE WHEN mba.[IsPreferredAccount] = 0 THEN 'No'
                 WHEN mba.[IsPreferredAccount] = '' THEN NULL
                 WHEN mba.[IsPreferredAccount] = 1 THEN 'Yes'
            END AS [IsPreferredAccount]
           ,NULL AS   [ActiveStartDate]
           ,NULL AS   [ActiveEndDate]
		   ,mdbavs.name  AS BankVerificationStatusName
		   ,NULL AS AddressLine1	
		   ,NULL AS   AddressLine2	
		   ,NULL AS   CountryCode
		   ,NULL AS   CountryName
		    ,NULL AS   ZipCode
           ,NULL AS [Status]
           ,NULL AS   [CreatedUser]
           ,NULL AS   [CreatedDate]
           ,NULL AS  [EditUser]
           ,CONVERT(VARCHAR, mba.[EditDate], 113) [EditDate]
		   ,case when IsForeignBankAccount = 0 THEN 'No' when IsForeignBankAccount = 1 then 'Yes' end as IsForeignBankAccount
			,mba.IsIdentifierLinkedAtBank
			,Case when mba.IsSharedFundingAccount = 1 then 'Yes' when mba.IsSharedFundingAccount = 0 then 'No'  END AS IsSharedFundingAccount
			, NULL AS FundingPartners
	    FROM
            [dbo].[MasterBankAccount] mba WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterBankAccount] lmsba WITH (NOLOCK) ON lmsba.[MasterBankAccountID] = mba.[MasterBankAccountID]
        INNER JOIN (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                        AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmsba.[MasterSupplierIdentificationID]
		AND mba.BankVerificationStatusID <> 4
		AND mba.IsForeignBankAccount = 0
        INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
        INNER JOIN [dbo].[ContactDetails] cdc WITH (NOLOCK) ON cdc.[UserID] = mba.[CreatedUserID]
        INNER JOIN [dbo].[ContactDetails] cde WITH (NOLOCK) ON cde.[UserID] = mba.[EditUserID]
		INNER JOIN MDBankVerificationStatus mdbavs WITH (NOLOCK) ON  mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID


INSERT INTO @SupplierBankAcc ([MasterBankAccountID],
						[BankAccountType],
						[BankName],
						[BranchNumber],
						[BranchName],
						[AccountNumber],
						[AccountHolder]
						,[IsPreferredAccount],
						[ActiveStartDate],
						[ActiveEndDate],
						BankVerificationStatusName,
						AddressLine1,
						AddressLine2,
						CountryCode,
						CountryName,
						ZipCode,
						[Status],
						[CreatedUser],
						[CreatedDate],
						[EditUser],
						[EditDate],
						IsForeignBankAccount,
						IsIdentifierLinkedAtBank,
						IsSharedFundingAccount,
						FundingPartners
						)
	 SELECT
				 mba.MasterBankAccountID 
				,mdbat.[Name] [BankAccountType]
				,mba.[BankName]
				,CASE WHEN mba.[BranchNumber]= '' THEN NULL ELSE mba.[BranchNumber] END AS [BranchNumber]
				,CASE WHEN mba.[BranchName]= '' THEN NULL ELSE mba.[BranchName] END AS [BranchName]
				,mba.[AccountNumber]
				,CASE WHEN mba.[AccountHolder]= '' THEN NULL ELSE mba.[AccountHolder] END AS [AccountHolder]
				,CASE WHEN mba.[IsPreferredAccount] = 0 THEN 'No'
					  WHEN mba.[IsPreferredAccount] = '' THEN NULL
                      WHEN mba.[IsPreferredAccount] = 1 THEN 'Yes'
					END AS [IsPreferredAccount]
				,CASE WHEN mba.[ActiveStartDate] = '' THEN NULL
					  WHEN mba.[ActiveStartDate] = '1900-01-01 00:00:00.000' THEN NULL
					  ELSE CONVERT(VARCHAR, mba.[ActiveStartDate], 113)
				      END AS [ActiveStartDate]
				,CASE WHEN mba.[ActiveEndDate] = '' THEN NULL
					  WHEN mba.[ActiveEndDate] = '1900-01-01 00:00:00.000' THEN NULL
                      ELSE CONVERT(VARCHAR, mba.[ActiveEndDate], 113)
				      END AS [ActiveEndDate]
				,'Manual Verification Required' AS BankVerificationStatusName
				,CASE WHEN mba.AddressLine1	='' THEN NULL ELSE mba.AddressLine1 END AS AddressLine1
				,CASE WHEN mba.AddressLine2	='' THEN NULL ELSE mba.AddressLine2 END AS AddressLine2
				,mbmdc.code AS CountryCode
				,mbmdc.Name AS CountryName
				,mba.PostalCode as ZipCode
           ,CASE WHEN mba.[IsActive] = 0 THEN 'Inactive'
				 WHEN mba.[IsActive] = '' THEN NULL 
				 WHEN mba.[IsActive] = 0 THEN 'Active' END [Status]
				,cdc.[Email] [CreatedUser]
           ,CONVERT(VARCHAR, mba.[CreatedDate], 113) [CreatedDate]
           ,cde.[Email] [EditUser]
           ,CONVERT(VARCHAR, mba.[EditDate], 113) [EditDate]
		   ,case when IsForeignBankAccount = 0 THEN 'No' when IsForeignBankAccount = 1 then 'Yes' end as IsForeignBankAccount
			,mba.IsIdentifierLinkedAtBank
			,Case when mba.IsSharedFundingAccount = 1 then 'Yes' when mba.IsSharedFundingAccount = 0 then 'No'  END AS IsSharedFundingAccount
			, NULL AS FundingPartners
			FROM
				[dbo].[MasterBankAccount] mba WITH (NOLOCK)
			INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
			INNER JOIN (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                        AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmba.[MasterSupplierIdentificationID]
			AND mba.IsForeignBankAccount = 1
			INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
			INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
            INNER JOIN [dbo].[ContactDetails] cdc WITH (NOLOCK) ON cdc.[UserID] = mba.[CreatedUserID]
            INNER JOIN [dbo].[ContactDetails] cde WITH (NOLOCK) ON cde.[UserID] = mba.[EditUserID]
			INNER JOIN   MDCountry mbmdc  WITH (NOLOCK) ON mbmdc.CountryID = mba.CountryID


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


								---Add Funding partner concatenated.
UPDATE V SET  v.FundingPartners = (stuff(
						(Select DISTINCT '; ' +CAST(mbavr2.FundingPartnerLegalName AS VARCHAR(500))
						FROM MasterContact mbavr2
						INNER JOIN LinkMasterBankAccountContacts mdbvr ON mdbvr.MasterContactID = mbavr2.MasterContactID
						WHERE mdbvr.MasterBankAccountID =  b.MasterBankAccountID
						FOR XML PATH('')
						),1,1,'')
					)
	from MasterBankAccount b
	INNER JOIN @SupplierBankAcc V on v.MasterBankAccountID = b.MasterBankAccountID
	inner join LinkMasterBankAccount c on c.MasterBankAccountID = b.MasterBankAccountID
	and c.MasterSupplierIdentificationID = @SupplierIdentificationID

				---SET IS PREFFERED BANK ACCOUNT APPEAR FIST.
UPDATE @SupplierBankAcc SET MasterBankAccountID = MasterBankAccountID+1  
UPDATE @SupplierBankAcc SET MasterBankAccountID = 1 WHERE [IsPreferredAccount] = 'Yes'


	CREATE TABLE #SupplierBankAccPvt
	(
		MasterBankAccountID Int null,
		Property SQL_VARIANT null,
		Value SQL_VARIANT null
	)

		-- Pivot Data --
		IF(@IsMunicipalitySupplier = 1)
		BEGIN
			INSERT INTO #SupplierBankAccPvt
			SELECT
				MasterBankAccountID
			   ,TempPivot.Property
			   ,TempPivot.Value
			FROM
				(SELECT
					MasterBankAccountID
				   ,CONVERT(SQL_VARIANT, [BankAccountType]) AS [Account type]
				   ,CONVERT(SQL_VARIANT, [BankName]) AS [Bank]
				   ,CONVERT(SQL_VARIANT, [Status]) AS [Status]
				   ,CONVERT(SQL_VARIANT, [BranchNumber]) AS [Branch number]
				   ,CONVERT(SQL_VARIANT, [BranchName]) AS [Branch name]
				   ,CONVERT(SQL_VARIANT, [AccountNumber]) AS [Account number]
				   ,CONVERT(SQL_VARIANT, [AccountHolder]) AS [Account holder]
				   ,CONVERT(SQL_VARIANT, [IsPreferredAccount]) AS [Is this a primary account?]
				   ,CONVERT(SQL_VARIANT, [ActiveStartDate]) AS [Active start date]
				   ,CONVERT(SQL_VARIANT, [ActiveEndDate]) AS [Active end date]
				   ,CONVERT(SQL_VARIANT, CreatedUser) AS [Created by]
				   ,CONVERT(SQL_VARIANT, CreatedDate) AS [Created date]
				   ,CONVERT(SQL_VARIANT, EditUser) AS [Edit by]
				   ,CONVERT(SQL_VARIANT, EditDate) AS [Edit date]
				   ,CONVERT(SQL_VARIANT, AddressLine1)	AS [Address Line1]
				   ,CONVERT(SQL_VARIANT, AddressLine2) AS [Address Line2]
				   ,CONVERT(SQL_VARIANT, IsForeignBankAccount) AS [Foreign Bank Account]
					,CONVERT(SQL_VARIANT, CountryName) AS [Country Name]
					,CONVERT(SQL_VARIANT, ZipCode) AS [Zip Code]
					,CONVERT(SQL_VARIANT, BankVerificationStatusName) AS [Bank Verification Status]
					,CONVERT(SQL_VARIANT, BankVerificationResponse) AS [Bank Verification Response]
					,CONVERT(SQL_VARIANT, [ResponseDate]) AS [Response date]
					,CONVERT(SQL_VARIANT, [DaysLapsed]) AS [Business days since last update]
					,CONVERT(SQL_VARIANT, [IsIdentifierLinkedAtBank]) AS [Is the identifier linked at the bank]
					,CONVERT(SQL_VARIANT, [IsSharedFundingAccount]) AS [Is this a Shared Funding Account]
					,CONVERT(SQL_VARIANT, [FundingPartners]) AS [Funding Partner(s)]
				 FROM
					@SupplierBankAcc
				) Person UNPIVOT ( Value FOR Property IN ([Account type], 
															[Bank],
														  [Branch Number],
														  [Branch Name],
														  [Account Number],
														  [Account Holder],
														  [Is this a primary account?],
														  [Active Start Date],
														  [Active End Date],
														  --[Status], 
														  [Created by],
														  [Created Date],
														  [Edit by], [Edit Date]
														  ,[Address Line1]
														   ,[Address Line2]
															,[Country Name]
															,[Zip Code]
															,[Bank Verification Status]
															,[Foreign Bank Account]
															,[Bank Verification Response]
															,[Response date]
															,[Business days since last update]
															,[Is the identifier linked at the bank]
															,[Is this a Shared Funding Account]
															,[Funding Partner(s)]) ) AS TempPivot;
		END ELSE
		BEGIN
			INSERT INTO #SupplierBankAccPvt
			SELECT
				MasterBankAccountID
			   ,TempPivot.Property
			   ,TempPivot.Value
			FROM
				(SELECT
					MasterBankAccountID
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
				   ,CONVERT(SQL_VARIANT, CreatedUser) AS [Created by]
				   ,CONVERT(SQL_VARIANT, CreatedDate) AS [Created date]
				   ,CONVERT(SQL_VARIANT, EditUser) AS [Edit by]
				   ,CONVERT(SQL_VARIANT, EditDate) AS [Edit date]
				   ,CONVERT(SQL_VARIANT, AddressLine1)	AS [Address Line1]
				   ,CONVERT(SQL_VARIANT, AddressLine2) AS [Address Line2]
				   ,CONVERT(SQL_VARIANT, IsForeignBankAccount) AS [Foreign Bank Account]
					,CONVERT(SQL_VARIANT, CountryName) AS [Country Name]
					,CONVERT(SQL_VARIANT, ZipCode) AS [Zip Code]
					,CONVERT(SQL_VARIANT, BankVerificationStatusName) AS [Bank Verification Status]
					,CONVERT(SQL_VARIANT, BankVerificationResponse) AS [Bank Verification Response]
					,CONVERT(SQL_VARIANT, [ResponseDate]) AS [Response date]
					,CONVERT(SQL_VARIANT, [DaysLapsed]) AS [Business days since last update]
					,CONVERT(SQL_VARIANT, [IsIdentifierLinkedAtBank]) AS [Is the identifier linked at the bank]
					,CONVERT(SQL_VARIANT, [IsSharedFundingAccount]) AS [Is this a Shared Funding Account]
					,CONVERT(SQL_VARIANT, [FundingPartners]) AS [Funding Partner(s)]
				 FROM
					@SupplierBankAcc
				) Person UNPIVOT ( Value FOR Property IN ([Account type], 
															[Bank],
														  [Branch Number],
														  [Branch Name],
														  [Account Number],
														  [Account Holder],
														  [Is this a preferred account?],
														  [Active Start Date],
														  [Active End Date],
														  --[Status], 
														  [Created by],
														  [Created Date],
														  [Edit by], [Edit Date]
														  ,[Address Line1]
														   ,[Address Line2]
															,[Country Name]
															,[Zip Code]
															,[Bank Verification Status]
															,[Foreign Bank Account]
															,[Bank Verification Response]
															,[Response date]
															,[Business days since last update]
															,[Is the identifier linked at the bank]
															,[Is this a Shared Funding Account]
															,[Funding Partner(s)]) ) AS TempPivot;
		END;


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
                    ROW_NUMBER() OVER (PARTITION BY MasterBankAccountID ORDER BY (SELECT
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
				,CTE1.Property AS Col1Property
				,CTE1.Value AS Col1Val
				,NULL AS Blank
				,CTE2.Property AS Col2Property
				,CTE2.Value AS Col2Val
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
            UNION
            SELECT DISTINCT
				CTE.MasterBankAccountID
				,CTE.B
				,100 AS R
				,''
				,''
				,''
				,''
				,''
            FROM
				CTE
            ),
		CTEBankAccType
        AS (SELECT
				sbacc.MasterBankAccountID
				,'BANK ACCOUNT ' + CAST(CTEWITHBLANKS.B AS VARCHAR) AS AddressType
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
        AS (SELECT DISTINCT
				 CTEBankAccType.MasterBankAccountID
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

GO
