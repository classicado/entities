USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBankAccountDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects the details for the specified RequestBankAccount
-- Usage:		EXEC [dbo].[GetRequestBankAccountDetails] 4030
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016-03-07
-- Description:	Added new columns: IsForeignBankAccount
--								   AddressLine1
--								   AddressLine2
--								   CountryID
--								   PostalCode
-- Author:		Wickus Odendaal
-- Create date: 2016-07-27
-- Description:	Added new columns: Title
--								   Initials
--								   FirstName
--								   LastName
-- =============================================
-- Change History --
-- Author:		Ndamu Savhase
-- Create date: 2016-08-08
-- Description:	Added new columns: IDCompanyNumber
--								   TradingName
--								   LegalName
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016-10-17
-- Description:	Added new column: IsIdentifierLinkedAtBank
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBankAccountDetails]
    @RequestBankAccountID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 A.[RequestBankAccountID]
		,A.[BankAccountTypeID]
		,B.[Name] [BankAccountTypeName]
		,B.[Code] [BankAccountTypeCode]
		,A.[BankName]
		,A.[BranchNumber]
		,A.[BranchName]
		,A.[AccountNumber]
		,A.[AccountHolder]
		,A.[IsPreferredAccount]
		,A.[ActiveStartDate]
		,A.[ActiveEndDate]
		,A.[IsActive]
		,A.[CreatedUserID]
		,A.[CreatedDate]
		,A.[EditUserID]
		,A.[EditDate]
		,A.[MasterBankAccountID]
		,E.[Name] [RequestStatus]
		,D.[RequestDetailID]
		,D.[RequestID]
		,F.[RequestSupplierIdentificationID]
		,ISNULL(A.BankID, 0) [BankID]
		,A.[IsForeignBankAccount]
		,ISNULL(A.[AddressLine1], '') [AddressLine1]
		,ISNULL(A.[AddressLine2], '') [AddressLine2]
		,ISNULL(A.[CountryID], 0) [CountryID]
		,ISNULL(G.[Name], '') [Country]
		,ISNULL(A.[PostalCode], '') [PostalCode]
		,ISNULL(A.[Title], '') [Title]
		,ISNULL(A.[Initials], '') [Initials]
		,ISNULL(A.[FirstName], '') [FirstName]
		,ISNULL(A.[LastName], '') [LastName]
		,ISNULL(A.[IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
		,ISNULL(A.IsSharedFundingAccount, 0) AS IsSharedFundingAccount
		,A.IsSIImport
		,A.BankVerificationStatusID2
		,A.BankVerificationStatusID
		,A.IsPersonalAccount
		,A.BankAccountStateID
		,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate] 
	 FROM       
	   --Request Joins
       [dbo].[RequestBankAccount] A WITH (NOLOCK)
       INNER JOIN [dbo].[MDBankAccountType] B WITH (NOLOCK) ON B.[BankAccountTypeID] = A.[BankAccountTypeID]
       INNER JOIN [dbo].[LinkRequestBankAccount] C WITH (NOLOCK) ON C.[RequestBankAccountID] = A.[RequestBankAccountID]
       INNER JOIN [dbo].[RequestDetail] D WITH (NOLOCK) ON D.[RequestDetailID] = C.[RequestDetailID]
       INNER JOIN [dbo].[MDRequestState] E WITH (NOLOCK) ON E.[RequestStateID] = D.[RequestStateID]
       INNER JOIN [dbo].[LinkRequestSupplierBankAccount] F WITH (NOLOCK) ON F.[RequestBankAccountID] = A.[RequestBankAccountID]
       LEFT JOIN [dbo].[MDCountry] G WITH (NOLOCK) ON G.[CountryID] = A.[CountryID]
	WHERE
	A.[RequestBankAccountID] = @RequestBankAccountID;
END
GO
