USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterBankingDetailsBySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-29
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetMasterBankingDetailsBySupplierNumberV2] 'MAAA0000055'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterBankingDetailsBySupplierNumberV2]
    @MasterSupplierNumber VARCHAR(11)
AS
BEGIN
	SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT
		A.[MasterBankAccountID]'BankAccountID'
		,A.[IsPreferredAccount]'IsPreferred'
		,A.[IsActive]
		,A.[IsForeignBankAccount]
		,A.[AccountHolder]'AccountHolder'
		,D.[Code]'BankAccountTypeCode'
		,A.[BankName]'BankName'
		,CASE WHEN A.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE Bank.Code END 'BankCode'
		,A.[BranchName]'BranchName'
		,A.[BranchNumber]'BranchNumber'
		,A.[AccountNumber]'AccountNumber'
		,E.[Code]'BankAccountStatusCode'
		,A.[BankVerificationDate] 'BankAccountVerificationDate'
		,ISNULL(A.[AddressLine1], '') 'AddressLine1'
		,ISNULL(A.[AddressLine2], '') 'AddressLine2'
		,ISNULL(F.[Code], '') 'CountryCode'
		,ISNULL(A.[PostalCode], '') 'ZipCode'
		,A.[FirstName]
		,A.[Initials]
		,A.[LastName]
		,A.[Title]
		,A.[IsIdentifierLinkedAtBank]
		,A.[IsSharedFundingAccount]
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'
		,ISNULL(A.[CreatedDate], '') 'CreatedDate'
		,ISNULL(A.[EditDate], '') 'EditDate'		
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
		A.[MasterBankAccountID] 'BankAccountID'
		,NULL 'IsPreferred'
		,NULL 'IsActive'
		,NULL 'IsForeignBankAccount'
		,ISNULL(NULL, '') 'AccountHolder'
		,ISNULL(NULL, '') 'BankAccountTypeCode'
		,ISNULL(NULL, '') 'BankName'
		,ISNULL(NULL, '') 'BankCode'
		,ISNULL(NULL, '') 'BranchName'
		,ISNULL(NULL, '') 'BranchNumber'
		,ISNULL(NULL, '') 'AccountNumber'
		,E.[Code] 'BankAccountStatusCode'
		,NULL 'BankAccountVerificationDate'
		,ISNULL(NULL, '') 'AddressLine1'
		,ISNULL(NULL, '') 'AddressLine2'
		,ISNULL(NULL, '') 'CountryCode'
		,ISNULL(NULL, '') 'ZipCode'
		,ISNULL(NULL, '') 'FirstName'
		,ISNULL(NULL, '') 'Initials'
		,ISNULL(NULL, '') 'LastName'
		,ISNULL(NULL, '') 'Title'
		,NULL 'IsIdentifierLinkedAtBank'
		,NULL 'IsSharedFundingAccount'
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'
		,ISNULL(A.[CreatedDate], '') 'CreatedDate'
		,ISNULL(A.[EditDate], '') 'EditDate'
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
