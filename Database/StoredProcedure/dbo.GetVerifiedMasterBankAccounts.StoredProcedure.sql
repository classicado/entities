USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetVerifiedMasterBankAccounts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 19-02-2016
-- Description:	Return all Bank Account that have been verified.
-- =============================================
CREATE PROCEDURE [dbo].[GetVerifiedMasterBankAccounts]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT A.[MasterBankAccountID]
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
		  ) [PrefferdInactivate],
		  ISNULL(A.BankVerificationStatusID, 0) AS BankVerificationStatusID,
		  ISNULL(A.BankVerificationResponseID, 0) AS BankVerificationResponseID,
		  ISNULL(A.BankVerificationDate, CAST('1900/01/01' AS datetime)) AS BankVerificationDate,
		  ISNULL(A.BankID, 0) AS BankID
	FROM [dbo].[MasterBankAccount] A WITH(NOLOCK)
	INNER JOIN [dbo].[MDBankAccountType] B WITH(NOLOCK) ON B.[BankAccountTypeID] = A.[BankAccountTypeID]
	INNER JOIN [dbo].[LinkMasterBankAccount] C ON C.[MasterBankAccountID] = A.[MasterBankAccountID]
	INNER JOIN [dbo].[MDBankVerificationStatus] BVS ON BVS.[BankVerificationStatusID] = A.[BankVerificationStatusID]
	AND BVS.[Name] like 'Verification Succeeded'
END

GO
