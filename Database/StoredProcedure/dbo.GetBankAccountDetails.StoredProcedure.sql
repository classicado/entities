USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBankAccountDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-29
-- Description:	Get Bank Account Details
-- Usage:		EXEC [dbo].[GetBankAccountDetails] 1, 1
-- =============================================
CREATE PROCEDURE [dbo].[GetBankAccountDetails]
     @RequestBankAccountID INT
	,@MasterBankAccountID INT
AS
BEGIN
    SET NOCOUNT ON;

	IF (@RequestBankAccountID) <> 0
	BEGIN
		SELECT
			 A.[RequestSupplierIdentificationID]
			,C.[RequestBankAccountID] [BankAccountID]
			,E.[RequestID]
			,C.[BankAccountTypeID]
			,D.[Name] [BankAccountTypeName]
			,D.[Code] [BankAccountTypeCode]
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
			,C.[MasterBankAccountID]  
			,G.[Name] [AccountStatus]
			,H.[RequestDetailID]
		FROM [dbo].[RequestSupplierIdentification] A WITH(NOLOCK)
		INNER JOIN [dbo].[LinkRequestSupplier] E WITH(NOLOCK) ON E.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[Request] F WITH(NOLOCK) ON F.[RequestID] = E.[RequestID]
		INNER JOIN [dbo].[RequestDetail] H WITH(NOLOCK) ON H.[RequestID] = F.[RequestID]
		INNER JOIN [MDRequestAction] I WITH(NOLOCK) ON I.[RequestActionID] = H.[RequestDetailActionID] AND I.[Name] IN ('AddBankAccount', 'EditBankAccount')
		INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = H.[RequestStateID] AND G.[Name] <> 'Closed'
		INNER JOIN [dbo].[LinkRequestSupplierBankAccount] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[RequestBankAccount] C WITH(NOLOCK) ON C.[RequestBankAccountID] = B.[RequestBankAccountID]
		INNER JOIN [dbo].[MDBankAccountType] D WITH (NOLOCK) ON D.[BankAccountTypeID] = C.[BankAccountTypeID]
	END

	IF (@RequestBankAccountID = 0 AND @MasterBankAccountID <> 0)
	BEGIN
		SELECT 
				 0 [RequestSupplierIdentificationID]
				,A.[MasterBankAccountID] [BankAccountID]
				,A.[BankAccountTypeID]
				,0 [RequestID]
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
				,CASE WHEN A.[IsActive] = 1
					 THEN 'Is Active'
					 ELSE 'Inactive'
				END [AccountStatus]
				,0 [RequestDetailID]
			FROM [dbo].[MasterBankAccount] A WITH (NOLOCK) 
			INNER JOIN [dbo].[MDBankAccountType] B WITH (NOLOCK) ON B.[BankAccountTypeID] = A.[BankAccountTypeID]
			WHERE
				A.[MasterBankAccountID] = @RequestBankAccountID;

			--FROM [dbo].[MasterSupplierIdentification] A  WITH(NOLOCK)
			--INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			--INNER JOIN [dbo].[MasterBankAccount] C WITH (NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID] AND C.[MasterBankAccountID] = @BankAccountID
			--INNER JOIN [dbo].[MDBankAccountType] D WITH (NOLOCK) ON D.[BankAccountTypeID] = C.[BankAccountTypeID]
			--LEFT JOIN (SELECT 
			--			 A.[RequestSupplierIdentificationID]
			--			,C.[RequestBankAccountID]
			--		   FROM [dbo].[RequestSupplierIdentification] A  WITH(NOLOCK)
			--			INNER JOIN [dbo].[LinkRequestSupplier] E WITH(NOLOCK) ON E.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
			--			INNER JOIN [dbo].[Request] F WITH(NOLOCK) ON F.[RequestID] = E.[RequestID]
			--			INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = F.[RequestStateID] AND G.[Name] <> 'Closed'
			--			INNER JOIN [dbo].[LinkRequestSupplierBankAccount] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
			--			INNER JOIN [dbo].[RequestBankAccount] C WITH(NOLOCK) ON C.[RequestBankAccountID] = B.[RequestBankAccountID]
			--			INNER JOIN [dbo].[MDBankAccountType] D WITH (NOLOCK) ON D.[BankAccountTypeID] = C.[BankAccountTypeID]) H ON H.[RequestSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			--																														AND H.[RequestBankAccountID] = C.[MasterBankAccountID]
			--WHERE
			--	A.[MasterSupplierIdentificationID] = @SupplierIdentificationID
			--	AND H.[RequestSupplierIdentificationID] IS NULL;
	END
END

GO
