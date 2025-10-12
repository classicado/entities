USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBankAccountExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-24
-- Description:	Check if Bank account all ready Exists
-- =============================================
--============ Change History ============
-- Author:		Wickus Odendaal
-- Change date: 2015-08-31
-- Description:	Instead of using union add all results to Memery table
-- =============================================
CREATE PROCEDURE [dbo].[GetBankAccountExists]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
	,@AccountNumber VARCHAR(50)
	,@RequestBankAccountID INT
	,@MasterBankAccountID INT
	,@AccountExists BIT OUTPUT
	,@AccountExistsGlobal Bit Output
	,@AccountExistsMultiSupplier Bit Output
	,@BankID int
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SET @AccountExists = 0
	SET @AccountExistsGlobal = 0
	SET @AccountExistsMultiSupplier = 0

	DECLARE @BankAccountExists TABLE
		([Exsits] BIT NULL,
		[ExsitsGlobal] BIT NULL,
		[ExsitsMultiSup] BIT NULL);

	DECLARE @CurrentSupplierIdentifier Varchar(500)
	DECLARE @CurrentSupplierNumber Varchar(500)
	DECLARE @BankAccountFailedStatusID Int

	SET @BankAccountFailedStatusID = (Select top 1 BankVerificationStatusID from MDBankVerificationStatus where EventCode = 'STATUS_VERIFICATION_FAILED')

	--Check Bank Account Exists in same supplier
	INSERT INTO @BankAccountExists ([Exsits])
	SELECT 
		1 
	FROM [dbo].[RequestSupplierIdentification] A WITH(NOLOCK) 
	INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID]
	INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = C.[RequestStateID] AND G.[Name] <> 'Closed'
	INNER JOIN [dbo].[RequestDetail] D WITH(NOLOCK) ON D.[RequestID] = C.[RequestID]
	INNER JOIN [dbo].[LinkRequestBankAccount] E WITH(NOLOCK) 
		ON E.[RequestDetailID] = D.[RequestDetailID] 
	INNER JOIN [dbo].[RequestBankAccount] F WITH(NOLOCK) 
		ON F.[RequestBankAccountID] = E.[RequestBankAccountID] 
		AND F.[AccountNumber] = @AccountNumber
		AND F.BankID = @BankID
		AND F.[RequestBankAccountID] <> @RequestBankAccountID
		AND ((F.MasterBankAccountID <> @MasterBankAccountID AND @MasterBankAccountID > 0 AND F.MasterBankAccountID > 0) OR F.MasterBankAccountID = 0)
		AND F.IsActive = 1
	WHERE A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

	INSERT INTO @BankAccountExists ([Exsits])
	SELECT 
		1 
	FROM [dbo].[MasterSupplierIdentification] A WITH(NOLOCK) 
	INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
												AND C.[AccountNumber] = @AccountNumber
												AND C.BankID = @BankID
												AND C.[MasterBankAccountID] <> @MasterBankAccountID
												AND C.IsActive = 1
												AND C.BankVerificationStatusID <> @BankAccountFailedStatusID
	WHERE 
		A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

	IF (SELECT COUNT([Exsits]) FROM @BankAccountExists where [Exsits] IS NOT NULL) > 0
		SET @AccountExists = 1;
	ELSE
		SET @AccountExists = 0;
	END

	--Get Current supplier identifier
	if(@RequestSupplierIdentificationID > 0)
	BEGIN
		SET @CurrentSupplierNumber = ISNULL((SELECT TOP 1 MSI.SupplierNumber
										FROM RequestSupplierIdentification RSI
										INNER JOIN MasterSupplierIdentification MSI
											ON MSI.MasterSupplierIdentificationID = RSI.MasterSupplierIdentificationID
										WHERE
											RSI.RequestSupplierIdentificationID = @RequestSupplierIdentificationID), '')

		SET @CurrentSupplierIdentifier = ISNULL((SELECT TOP 1 * FROM (
			SELECT
				[dbo].[DetermineSupplierIdNumber] (RSD.IDTypeID, RSD.SACompanyNumber, RSD.SAIDNumber, RSD.ForeignIDNumber, RSD.ForeignPassportNumber, RSD.ForeignTrustRegistrationNumber,
					RSD.SATrustRegistrationNumber, RSD.ForeignCompanyRegistrationNumber, RSD.WorkPermitNumber, RSD.NonProfitOrganisationNumber, RSD.OoSIDNumber) AS CurrentSupplierIdentifier			
			FROM
				[RequestSupplierIdentification] RSI
				INNER JOIN RequestSupplierDetail RSD ON RSI.RequestSupplierIdentificationID = RSD.RequestSupplierIdentificationID
				INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = RSI.[RequestSupplierIdentificationID]
				INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID]
				INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = C.[RequestStateID] AND G.[Name] <> 'Closed'
			WHERE
				RSI.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
			UNION
			SELECT
				[dbo].[DetermineSupplierIdNumber] (MSD.IDTypeID, MSD.SACompanyNumber, MSD.SAIDNumber, MSD.ForeignIDNumber, MSD.ForeignPassportNumber, MSD.ForeignTrustRegistrationNumber,
					MSD.SATrustRegistrationNumber, MSD.ForeignCompanyRegistrationNumber, MSD.WorkPermitNumber, MSD.NonProfitOrganisationNumber, MSD.OoSIDNumber) AS CurrentSupplierIdentifier			
			FROM
				[RequestSupplierIdentification] RSI
				INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID = RSI.MasterSupplierIdentificationID
				INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = RSI.[RequestSupplierIdentificationID]
				INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID]
				INNER JOIN [dbo].[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = C.[RequestStateID] AND G.[Name] <> 'Closed'
			WHERE
				RSI.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
		) x), '')
	END ELSE IF (@MasterSupplierIdentificationID > 0)
	BEGIN
		SET @CurrentSupplierNumber = ISNULL((SELECT TOP 1 MSI.SupplierNumber
										FROM MasterSupplierIdentification MSI
										WHERE
											MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID), '')

		SET @CurrentSupplierIdentifier = ISNULL((SELECT TOP 1 * FROM (
		SELECT
				[dbo].[DetermineSupplierIdNumber] (MSD.IDTypeID, MSD.SACompanyNumber, MSD.SAIDNumber, MSD.ForeignIDNumber, MSD.ForeignPassportNumber, MSD.ForeignTrustRegistrationNumber,
					MSD.SATrustRegistrationNumber, MSD.ForeignCompanyRegistrationNumber, MSD.WorkPermitNumber, MSD.NonProfitOrganisationNumber, MSD.OoSIDNumber) AS CurrentSupplierIdentifier			
			FROM
				[MasterSupplierIdentification] MSI
				INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
			WHERE
				MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		) x), '')
	END

	--Check Bank Account linked multiple ID Numbers
	INSERT INTO @BankAccountExists ([ExsitsGlobal])
	SELECT 
		1 
	FROM [dbo].[MasterSupplierIdentification] A WITH(NOLOCK) 
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
	INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
												AND C.[AccountNumber] = @AccountNumber
												AND C.BankID = @BankID
												AND C.[MasterBankAccountID] <> @MasterBankAccountID
												AND C.IsActive = 1
												AND C.BankVerificationStatusID <> @BankAccountFailedStatusID
	WHERE
		[dbo].[DetermineSupplierIdNumber] (MSD.IDTypeID, MSD.SACompanyNumber, MSD.SAIDNumber, MSD.ForeignIDNumber, MSD.ForeignPassportNumber, MSD.ForeignTrustRegistrationNumber,
				MSD.SATrustRegistrationNumber, MSD.ForeignCompanyRegistrationNumber, MSD.WorkPermitNumber, MSD.NonProfitOrganisationNumber, MSD.OoSIDNumber) <> @CurrentSupplierIdentifier
		AND C.IsActive = 1

	IF (SELECT COUNT([ExsitsGlobal]) FROM @BankAccountExists WHERE [ExsitsGlobal] IS NOT NULL) > 0
	BEGIN
		SET @AccountExistsGlobal = 1;
	END ELSE BEGIN
		SET @AccountExistsGlobal = 0;
	END
	
	--Check Bank Account Exists on mltiple suppliers
	INSERT INTO @BankAccountExists ([ExsitsMultiSup])
	SELECT 
		1 
	FROM [dbo].[MasterSupplierIdentification] A WITH(NOLOCK) 
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
	INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
												AND C.[AccountNumber] = @AccountNumber
												AND C.IsSIImport = 1
												AND C.BankID = @BankID
												AND C.[MasterBankAccountID] <> @MasterBankAccountID
												AND C.BankVerificationStatusID <> @BankAccountFailedStatusID
	WHERE
		A.SupplierNumber <> @CurrentSupplierNumber
		AND C.IsActive = 1 AND A.IsActive = 1

	IF (SELECT COUNT([ExsitsMultiSup]) FROM @BankAccountExists WHERE [ExsitsMultiSup] IS NOT NULL) > 0
	BEGIN
		SET @AccountExistsMultiSupplier = 1;
	END ELSE BEGIN
		SET @AccountExistsMultiSupplier = 0;
	END
GO
