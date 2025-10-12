USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankingDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetMasterBankingDetailsBySupplierNumber] 'MAAA0000055'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankingDetailsBySupplierNumber]
    @MasterSupplierNumber VARCHAR(11)
AS
BEGIN
	SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

	SELECT
		 A.[MasterBankAccountID]
		,A.[AccountHolder]
		,D.[Code] [BankAccountTypeCode]
		,D.[Name] [BankAccountTypeName]
		,A.[BankName]
		,CASE WHEN A.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE Bank.Code END AS BankCode
		,A.[BranchName]
		,A.[BranchNumber]
		,A.[AccountNumber]
		,E.[Code] [BankAccountStatusCode]
		,E.[Name] [BankAccountStatusName]
		,A.[IsForeignBankAccount]
		,ISNULL(F.[Code], '') [CountryCode]
		,ISNULL(F.[Name], '') [CountryName]
		,ISNULL(A.[AddressLine1], '') [AddressLine1]
		,ISNULL(A.[AddressLine2], '') [AddressLine2]
		,ISNULL(A.[PostalCode], '') [PostalCode]
		,ISNULL(A.[CreatedDate], '') [CreatedDate]
		,ISNULL(A.[EditDate], '') [EditDate]
		,[IsPreferredAccount]
	FROM
		[dbo].[MasterBankAccount] A WITH (NOLOCK)
		INNER JOIN [dbo].[LinkMasterBankAccount] B WITH (NOLOCK) 
			ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
		INNER JOIN [MasterSupplierIdentification] C WITH (NOLOCK) 
			ON C.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID] 
			AND C.[SupplierNumber] = @MasterSupplierNumber
		INNER JOIN [dbo].[MDBankAccountType] D WITH (NOLOCK) 
			ON D.[BankAccountTypeID] = A.[BankAccountTypeID]
		INNER JOIN [dbo].[MDBankVerificationStatus] E 
			ON E.[BankVerificationStatusID] = A.[BankVerificationStatusID] 
			AND ((E.[EventCode] LIKE 'STATUS_VERIFIED') OR A.IsForeignBankAccount = 1)
		LEFT JOIN [dbo].[MDCountry] F 
			ON F.[CountryID] = A.[CountryID]
		LEFT JOIN MDBanks Bank WITH(NOLOCK)
			ON Bank.BankID = A.BankID

	-----
	UNION
	-----

	SELECT
		 A.[MasterBankAccountID]
		,ISNULL(NULL, '') [AccountHolder]
		,ISNULL(NULL, '') [BankAccountTypeCode]
		,ISNULL(NULL, '') [BankAccountTypeName]
		,ISNULL(NULL, '') [BankName]
		,ISNULL(NULL, '') AS BankCode
		,ISNULL(NULL, '') [BranchName]
		,ISNULL(NULL, '') [BranchNumber]
		,ISNULL(NULL, '') [AccountNumber]
		,E.[Code] [BankAccountStatusCode]
		,E.[Name] [BankAccountStatusName]
		,NULL [IsForeignBankAccount]
		,ISNULL(NULL, '') [CountryCode]
		,ISNULL(NULL, '') [CountryName]
		,ISNULL(NULL, '') [AddressLine1]
		,ISNULL(NULL, '') [AddressLine2]
		,ISNULL(NULL, '') [PostalCode]
		,NULL [CreatedDate]
		,NULL [EditDate]
		,[IsPreferredAccount]
	FROM
		[dbo].[MasterBankAccount] A WITH (NOLOCK)
		INNER JOIN [dbo].[LinkMasterBankAccount] B WITH (NOLOCK) 
			ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
		INNER JOIN [MasterSupplierIdentification] C WITH (NOLOCK) 
			ON C.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID] 
			AND C.[SupplierNumber] = @MasterSupplierNumber
		INNER JOIN [dbo].[MDBankAccountType] D WITH (NOLOCK) 
			ON D.[BankAccountTypeID] = A.[BankAccountTypeID]
		INNER JOIN [dbo].[MDBankVerificationStatus] E ON E.[BankVerificationStatusID] = A.[BankVerificationStatusID] 
			AND ((E.[EventCode] NOT LIKE 'STATUS_VERIFIED'))
			AND A.IsForeignBankAccount = 0
		LEFT JOIN [dbo].[MDCountry] F 
			ON F.[CountryID] = A.[CountryID]
		LEFT JOIN MDBanks Bank WITH(NOLOCK)
			ON Bank.BankID = A.BankID
END
GO
