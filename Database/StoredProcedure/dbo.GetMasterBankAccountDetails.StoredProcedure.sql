USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankAccountDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-07-01
-- Description:	Get Master Bank Account Details
-- Usage:		EXEC [dbo].[GetMasterBankAccountDetails] 1090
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
-- Author:		Wickus Odendaal
-- Create date: 2016-10-17
-- Description:	Added new columns: IsIdentifierLinkedAtBank
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankAccountDetails]
	 @MasterBankAccountID INT
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		 A.[MasterBankAccountID]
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
		,CASE WHEN [A].[IsActive] = 1
			THEN 'Is Active'
			ELSE 'Inactive'
			END [RequestStatus]
		,C.[MasterSupplierIdentificationID]
		,(SELECT 
			  CASE WHEN COUNT(D.[IsActive]) > 1
				THEN 'True'
				ELSE 'False' 
			  END [CanInactive] 
		  FROM [dbo].[MasterBankAccount] D WITH(NOLOCK)
		  INNER JOIN [dbo].[LinkMasterBankAccount] E WITH(NOLOCK) ON E.[MasterBankAccountID] = D.[MasterBankAccountID] AND E.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID]
		  WHERE 
			D.[IsActive] = 1 AND D.[IsPreferredAccount] = 1
		  ) [CanInactive]
		,(SELECT 
			  CASE WHEN COUNT(F.[IsPreferredAccount]) > 1
				THEN 'True' 
				ELSE 'False'
			  END [CanInactive] 
		  FROM [dbo].[MasterBankAccount] F WITH(NOLOCK)
		  INNER JOIN [dbo].[LinkMasterBankAccount] G WITH(NOLOCK) ON G.[MasterBankAccountID] = F.[MasterBankAccountID] AND G.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID]
		  WHERE
			F.[IsPreferredAccount] = 1
		  ) [PrefferdInactivate]
		 ,ISNULL(A.[BankVerificationStatusID], 0) [BankVerificationStatusID]
		 ,CASE WHEN ISNULL(E.[EventCode], 0) = 'STATUS_VERIFICATION_FAILED'
			 THEN
				STUFF  
				(  
					 (  
					   SELECT DISTINCT ' - ' + CAST(bvr.Name AS VARCHAR(500))  
					   FROM MasterBankAccountVerificationResponse t2
					   INNER JOIN MDBankVerificationResponse bvr ON bvr.BankVerificationResponseID = t2.BankVerificationResponseID   
					   WHERE t2.MasterBankAccountID = A.MasterBankAccountID   
					   AND t2.ResponseDate=(SELECT MAX(ResponseDate) FROM [MasterBankAccountVerificationResponse] WHERE MasterBankAccountID=A.MasterBankAccountID)
					   FOR XML PATH('')  
					 ),1,1,''  
				)  
				ELSE ''
			END [BankVerificationResponse]
		 ,ISNULL(A.[BankVerificationResponseID], 0) [BankVerificationResponseID]
		 ,ISNULL(A.[BankVerificationDate], CAST('1900/01/01' AS DATETIME)) [BankVerificationDate]
		 ,ISNULL(A.[BankID], 0) [BankID]
		 ,A.[IsForeignBankAccount]
		 ,ISNULL(A.[AddressLine1], '') [AddressLine1]
		 ,ISNULL(A.[AddressLine2], '') [AddressLine2]
		 ,ISNULL(A.[CountryID], 0) [CountryID]
		 ,ISNULL(D.[Name], '') [Country]
		 ,ISNULL(A.[PostalCode], '') [PostalCode]
		 ,ISNULL(A.[Title], '') [Title]
         ,ISNULL(A.[Initials], '') [Initials]
         ,ISNULL(A.[FirstName], '') [FirstName]
         ,ISNULL(A.[LastName], '') [LastName]
		 ,ISNULL(A.[IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
		 ,CASE WHEN E.[EventCode] = 'STATUS_SENT_FOR_VERIFICATION'
		  THEN
			(SELECT [dbo].[FN_BusinessDaysElapsed] (A.[EditDate]))
		  ELSE 0
		  END [BusinessDaysElapsed]
		,ISNULL(A.IsSharedFundingAccount, 0) AS IsSharedFundingAccount
		,A.IsSIImport
		,A.BankVerificationStatusID2
		,A.IsPersonalAccount
	FROM [dbo].[MasterBankAccount] A WITH(NOLOCK)
	INNER JOIN [dbo].[MDBankAccountType] B WITH(NOLOCK) ON B.[BankAccountTypeID] = A.[BankAccountTypeID]
	INNER JOIN [dbo].[LinkMasterBankAccount] C ON C.[MasterBankAccountID] = A.[MasterBankAccountID]
	INNER JOIN [dbo].[MDBankVerificationStatus] E ON [E].[BankVerificationStatusID] = [A].[BankVerificationStatusID]
	LEFT JOIN [dbo].[MDCountry] D WITH(NOLOCK) ON D.[CountryID] = A.[CountryID]
	WHERE 
		A.[MasterBankAccountID] = @MasterBankAccountID;
END
GO
