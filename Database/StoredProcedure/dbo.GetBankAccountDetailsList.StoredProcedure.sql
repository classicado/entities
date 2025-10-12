USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBankAccountDetailsList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-18
-- Description:	Selects all banking the details for a specific supplier
-- Usage:		EXEC [dbo].[GetBankAccountDetailsList] 0, 53
-- =============================================
CREATE PROCEDURE [dbo].[GetBankAccountDetailsList]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
	,@PrefferedCount Int Output
AS
BEGIN
    SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

	DECLARE @IsPrefferedMaster BIT;
	SET @IsPrefferedMaster = 0;
	SET @PrefferedCount = 0;

	IF EXISTS (SELECT 1 FROM [dbo].[MasterSupplierIdentification] A WITH(NOLOCK)
				INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID] AND C.[IsPreferredAccount] = 1
				WHERE 
					A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
			)
		SET @IsPrefferedMaster = 1;
	
	CREATE TABLE #BankDeltailsList
	(
		RequestBankAccountID Int Null,
		BankAccountType Varchar(50) null,
		BankName Varchar(50) null,
		BranchNumber varchar(50),
		BranchName varchar(50),
		AccountNumber varchar(50),
		AccountHolder varchar(500),
		IsPreferredAccount bit,
		ActiveStartDate datetime,
		ActiveEndDate datetime,
		IsActive bit,
		CreatedUserID int,
		CreatedDate datetime,
		EditUserID int,
		EditDate datetime,
		MasterBankAccountID int,
		AccountStatus varchar(500),
		SupplierIdentificationID int,
		RequestStatus varchar(500),
		IsPreferredMaster bit,
		BankVerificationStatus varchar(500),
		IsForeignBankAccount bit,
		BankVerificationStatusID int,
		IsIdentifierLinkedAtBank bit,
		IsSharedFundingAccount bit,
		BankID int,
		AllowRemove bit,
		IsSIImport Bit,
		BankVerificationStatusID2 Int,
		IsPersonalAccount Bit,
		FirstName Varchar(100) null,
		LastName Varchar(100) null,
		Initials Varchar(100) null,
		Title Varchar(100) null
	)

	--Request
	INSERT INTO #BankDeltailsList
    SELECT 
		 F.[RequestBankAccountID]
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
		,COALESCE(F.[MasterBankAccountID], 0) [MasterBankAccountID]
		,G.[Name] [AccountStatus]
		,A.[RequestSupplierIdentificationID] [SupplierIdentificationID]
		,J.[Name] [RequestStatus]
		,CAST(@IsPrefferedMaster AS BIT) [IsPreferredMaster]
		,'' [BankVerificationStatus]
		,F.[IsForeignBankAccount]
		,0 [BankVerificationStatusID]
		,ISNULL(F.[IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
		,ISNULL(F.IsSharedFundingAccount, 0) AS IsSharedFundingAccount
		,ISNULL(F.BankID, 0) AS BankID
		,IIF(D.AllowRemove = 1 AND J.Name = 'Created', 1, 0) AS AllowRemove
		,ISNULL(F.IsSIImport, CAST(0 AS BIT)) AS IsSIImport
		,ISNULL(F.BankVerificationStatusID2, 0) AS BankVerificationStatusID2
		,ISNULL(F.IsPersonalAccount, CAST(0 AS BIT)) AS IsPersonalAccount
		,F.[FirstName]
		,F.[LastName]
		,F.[Initials]
		,F.[Title]
	FROM [dbo].[RequestSupplierIdentification] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID]
	INNER JOIN [dbo].[MDRequestState] J WITH(NOLOCK) ON J.[RequestStateID] = C.[RequestStateID] AND J.[Name] <> 'Closed'
	INNER JOIN [dbo].[RequestDetail] D WITH(NOLOCK) ON D.[RequestID] = C.[RequestID]
	INNER JOIN [dbo].[LinkRequestBankAccount] E WITH(NOLOCK) ON E.[RequestDetailID] = D.[RequestDetailID]
	INNER JOIN [dbo].[RequestBankAccount] F WITH(NOLOCK) ON F.[RequestBankAccountID] = E.[RequestBankAccountID]
	INNER JOIN [dbo].[MDBankAccountType] H ON H.[BankAccountTypeID] = F.[BankAccountTypeID]
	INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = D.[RequestStateID]
	WHERE
		A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
	
	--Master Data--
	INSERT INTO #BankDeltailsList
	SELECT 
		 0 [RequestBankAccountID]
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
		,C.[MasterBankAccountID]
		,CASE WHEN C.[IsActive] = 1 
			THEN 'Active'
			ELSE 'Inactive'
			END [AccountStatus]
		,A.[MasterSupplierIdentificationID] [SupplierIdentificationID]
		,CASE WHEN C.[IsActive] = 1 
			THEN 'Active'
			ELSE 'Inactive'
			END [RequestStatus]
		,CAST(0 AS BIT) [IsPreferredMaster]
		,L.[Description] [BankVerificationStatus]
		,C.[IsForeignBankAccount]
		,L.[BankVerificationStatusID]
		,ISNULL(C.[IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
		,ISNULL(C.IsSharedFundingAccount, 0) AS IsSharedFundingAccount
		,ISNULL(C.BankID, 0) AS BankID
		,CAST(0 AS Bit) AS AllowRemove
		,ISNULL(C.IsSIImport, CAST(0 AS BIT)) AS IsSIImport
		,ISNULL(C.BankVerificationStatusID2, 0) AS BankVerificationStatusID2
		,ISNULL(C.IsPersonalAccount, CAST(0 AS BIT)) AS IsPersonalAccount
		,C.[FirstName]
		,C.[LastName]
		,C.[Initials]
		,C.[Title]
	FROM [dbo].[MasterSupplierIdentification] A  WITH(NOLOCK)
	INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
	INNER JOIN [dbo].[MDBankAccountType] K WITH(NOLOCK) ON K.[BankAccountTypeID] = C.[BankAccountTypeID]
	LEFT JOIN [dbo].[MDBankVerificationStatus] L WITH(NOLOCK) ON ISNULL(C.BankVerificationStatusID,1) = L.BankVerificationStatusID
	WHERE
		A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
		AND C.[MasterBankAccountID] NOT IN (SELECT MasterBankAccountID FROM #BankDeltailsList)

	ORDER BY
		 [IsPreferredAccount] DESC
		,[IsActive] DESC;

	SET @PrefferedCount = (SELECT Count(1) FROM #BankDeltailsList WHERE [IsPreferredAccount] = 1)

	SELECT * FROM #BankDeltailsList
END
GO
