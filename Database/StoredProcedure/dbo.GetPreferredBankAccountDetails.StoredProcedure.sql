USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPreferredBankAccountDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-06-21
-- Description:	Selects all banking the details for a specific supplier
-- Usage:		EXEC [dbo].[GetPreferredBankAccountDetails] 2, 1
-- =============================================
--					Change History					--
-- Changed by:		Wickus Odendaal
-- Changed date:	2016-06-21
-- Description:		Bug was logged String or binary data would be truncated.
--
-- Changed by:		Wickus Odendaal
-- Changed date:	2016-10-18
-- Description:		Added new column IsIdentifierLinkedAtBank
-- =============================================
CREATE PROCEDURE [dbo].[GetPreferredBankAccountDetails]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;

        DECLARE @PreferredBankAccountDetails TABLE 
			([SupplierIdentificationID] INT NOT NULL
			,[RequestBankAccountID] INT NOT NULL
			,[MasterBankAccountID] INT NOT NULL
			,[BankAccountType] VARCHAR(50) NULL
			,[BankName] VARCHAR(50) NULL
			,[BranchNumber] VARCHAR(50) NULL
			,[BranchName] VARCHAR(50) NULL
			,[AccountNumber] VARCHAR(50) NULL
			,[AccountHolder] VARCHAR(500) NULL
			,[IsPreferredAccount] BIT NOT NULL
			,[ActiveStartDate] DATETIME NOT NULL
			,[ActiveEndDate] DATETIME NOT NULL
			,[IsActive] BIT NOT NULL
			,[CreatedUserID] INT NOT NULL
			,[CreatedDate] DATETIME NOT NULL
			,[EditUserID] INT NOT NULL
			,[EditDate] DATETIME NOT NULL
			,[AccountStatus] VARCHAR(50) NULL
			,[RequestStatus] VARCHAR(50) NULL
			,[BankVerificationStatus] VARCHAR(MAX) NULL
			,[IsForeignBankAccount] BIT NOT NULL
			,[IsIdentifierLinkedAtBank] BIT NULL
			,[AddressLine1] VARCHAR(50) NULL
			,[AddressLine2] VARCHAR(250) NULL
			,[CountryID] INT NULL
			,[PostalCode] VARCHAR(20) NULL
			,[Title] VARCHAR(6) NULL
			,[Initials] VARCHAR(8) NULL
			,[FirstName] VARCHAR(70) NULL
			,[LastName] VARCHAR(60) NULL
			,[BankAccountTypeID] INT NULL
			,[BankID] INT NULL
			,[IsSharedFundingAccount] Bit null
			,[IsSIImport] Bit null
			,[BankVerificationStatusID2] Int null
			,[IsPersonalAccount] Bit null
			,[BankAccountStateID] Int null
			,[SubmitDate] datetime null);
	
		IF (@RequestSupplierIdentificationID > 0)
		BEGIN
			INSERT INTO @PreferredBankAccountDetails
			SELECT
				 A.[RequestSupplierIdentificationID] [SupplierIdentificationID]
				,F.[RequestBankAccountID]
				,COALESCE(F.[MasterBankAccountID], 0) [MasterBankAccountID]
				,H.[Name] [BankAccountType]
				,F.[BankName]
				,F.[BranchNumber]
				,F.[BranchName]
				,F.[AccountNumber]
				,F.[AccountHolder]
				,F.[IsPreferredAccount]
				,F.[ActiveStartDate]
				,F.[ActiveEndDate]
				,F.[IsActive]
				,F.[CreatedUserID]
				,F.[CreatedDate]
				,F.[EditUserID]
				,F.[EditDate]
				,G.[Name] [AccountStatus]
				,J.[Name] [RequestStatus]
				,'' [BankVerificationStatus]
				,F.[IsForeignBankAccount]
				,F.[IsIdentifierLinkedAtBank]
				,F.[AddressLine1]
				,F.[AddressLine2]
				,F.[CountryID]
				,F.[PostalCode]
				,F.[Title]
				,F.[Initials]
				,F.[FirstName]
				,F.[LastName]
				,F.[BankAccountTypeID]
				,ISNULL(F.[BankID], 0) AS [BankID]
				,ISNULL(F.IsSharedFundingAccount, CAST(0 AS BIT)) AS IsSharedFundingAccount
				,ISNULL(F.IsSIImport, CAST(0 AS BIT)) AS IsSIImport
				,ISNULL(F.BankVerificationStatusID2, 0) AS BankVerificationStatusID2
				,ISNULL(F.IsPersonalAccount, CAST(0 AS BIT)) AS IsPersonalAccount
				,ISNULL(F.BankAccountStateID, 1) AS BankAccountStateID
				,ISNULL(F.[SubmitDate], '1900/01/01') [SubmitDate]
			FROM
				[dbo].[RequestSupplierIdentification] A WITH (NOLOCK)
			INNER JOIN [dbo].[LinkRequestSupplier] B WITH (NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
			INNER JOIN [dbo].[Request] C WITH (NOLOCK) ON C.[RequestID] = B.[RequestID]
			INNER JOIN [dbo].[MDRequestState] J WITH (NOLOCK) ON J.[RequestStateID] = C.[RequestStateID]
															AND J.[Name] <> 'Closed'
			INNER JOIN [dbo].[RequestDetail] D WITH (NOLOCK) ON D.[RequestID] = C.[RequestID]
			INNER JOIN [dbo].[LinkRequestBankAccount] E WITH (NOLOCK) ON E.[RequestDetailID] = D.[RequestDetailID]
			INNER JOIN [dbo].[RequestBankAccount] F WITH (NOLOCK) ON F.[RequestBankAccountID] = E.[RequestBankAccountID]
													AND F.[IsPreferredAccount] = 1 
			INNER JOIN [dbo].[MDBankAccountType] H ON H.[BankAccountTypeID] = F.[BankAccountTypeID]
			INNER JOIN [dbo].[MDRequestState] G WITH (NOLOCK) ON G.[RequestStateID] = D.[RequestStateID]
			WHERE
				A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
		END
        
		--Master Data--
        IF (@MasterSupplierIdentificationID > 0)
		BEGIN
			INSERT INTO @PreferredBankAccountDetails
			SELECT
				 A.[MasterSupplierIdentificationID] [SupplierIdentificationID]
				,0 [RequestBankAccountID]
				,C.[MasterBankAccountID]
				,K.[Name] [BankAccountType]
				,C.[BankName]
				,C.[BranchNumber]
				,C.[BranchName]
				,C.[AccountNumber]
				,C.[AccountHolder]
				,C.[IsPreferredAccount]
				,C.[ActiveStartDate]
				,C.[ActiveEndDate]
				,C.[IsActive]
				,C.[CreatedUserID]
				,C.[CreatedDate]
				,C.[EditUserID]
				,C.[EditDate]
				,CASE WHEN C.[IsActive] = 1 THEN 'Active'
						ELSE 'Inactive'
				END [AccountStatus]
				
				,CASE WHEN C.[IsActive] = 1 THEN 'Active'
						ELSE 'Inactive'
				END [RequestStatus]
				,L.[Description] [BankVerificationStatus]
				,C.[IsForeignBankAccount]
				,C.[IsIdentifierLinkedAtBank]
				,C.[AddressLine1]
				,C.[AddressLine2]
				,C.[CountryID]
				,C.[PostalCode]
				,C.[Title]
				,C.[Initials]
				,C.[FirstName]
				,C.[LastName]
				,C.[BankAccountTypeID]
				,ISNULL(C.[BankID], 0) AS [BankID]
				,ISNULL(C.IsSharedFundingAccount, CAST(0 AS BIT)) AS IsSharedFundingAccount
				,ISNULL(C.IsSIImport, CAST(0 AS BIT)) AS IsSIImport
				,ISNULL(C.BankVerificationStatusID2, 0) AS BankVerificationStatusID2
				,ISNULL(C.IsPersonalAccount, CAST(0 AS BIT)) AS IsPersonalAccount
				,ISNULL(C.BankAccountStateID, 1) AS BankAccountStateID
				,'1900-01-01 00:00:00' AS [SubmitDate]
			FROM
				[dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
			INNER JOIN [dbo].[LinkMasterBankAccount] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			INNER JOIN [dbo].[MasterBankAccount] C WITH (NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
																AND C.[IsPreferredAccount] = 1
			INNER JOIN [dbo].[MDBankAccountType] K WITH (NOLOCK) ON K.[BankAccountTypeID] = C.[BankAccountTypeID]
			LEFT JOIN [dbo].[MDBankVerificationStatus] L WITH (NOLOCK) ON L.BankVerificationStatusID = ISNULL(C.BankVerificationStatusID, 1)
			LEFT JOIN @PreferredBankAccountDetails D ON D.[MasterBankAccountID] = C.[MasterBankAccountID]
			WHERE
				A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
				AND D.[MasterBankAccountID] IS NULL;
		END
												
        SELECT
			 [SupplierIdentificationID]
			,[RequestBankAccountID]
			,[MasterBankAccountID]
			,[BankAccountType]
			,[BankName]
			,[BranchNumber]
			,[BranchName]
			,[AccountNumber]
			,[AccountHolder]
			,[IsPreferredAccount]
			,[ActiveStartDate]
			,[ActiveEndDate]
			,[IsActive]
			,[CreatedUserID]
			,[CreatedDate]
			,[EditUserID]
			,[EditDate]
			,[AccountStatus]
			,[RequestStatus]
			,[BankVerificationStatus]
			,[IsForeignBankAccount]
			,ISNULL([IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
			,[AddressLine1]
			,[AddressLine2]
			,ISNULL([CountryID], 0) [CountryID]
			,[PostalCode]
			,[Title]
			,[Initials]
			,[FirstName]
			,[LastName]
			,[BankAccountTypeID]
			,[BankID]
			,IsSharedFundingAccount
			,[IsSIImport]
			,[BankVerificationStatusID2]
			,[IsPersonalAccount]
			,[BankAccountStateID]
			,[SubmitDate]
        FROM
            @PreferredBankAccountDetails;
    END
GO
