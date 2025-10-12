USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierBankDetail]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier master bank detail information for use on the LOGIS system
	AUTHOR:		Sikhumbuzo Jan

	DATE:		25/05/2017
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	25/05/2017	Sikhumbuzo Jan	    1.0.0.0		Created
	10/10/2017	G Mathai			1.1.0.0		Modified the script to return if the supplier's ID is linked at the bank
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierBankDetail] 
@SupplierNumber VARCHAR(11),
@MasterBankAccountID int
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		DISTINCT 
	            [MasterSupplierIdentification].MasterSupplierIdentificationID [ID],
				[MasterBankAccount].MasterBankAccountID, 
				ISNULL([MDBankAccountType].Name,'') [AccountType],
				ISNULL([MDBankAccountType].Code,'') [AccountTypeCode],
				ISNULL([MasterBankAccount].AccountHolder,'') [AccountHolder],
				ISNULL([MasterBankAccount].AccountNumber,'') [AccountNumber],
				ISNULL([MasterBankAccount].ActiveStartDate,'') [ActiveStartDate],
				ISNULL([MasterBankAccount].IsPreferredAccount,'') [IsPreferred],
				ISNULL([MasterBankAccount].BankName,'') [BankName],
				ISNULL([MasterBankAccount].BranchName,'') [BranchName],
				ISNULL([MasterBankAccount].BranchNumber,'') [BranchNumber],
				ISNULL([MasterBankAccount].IsActive,'') [IsActive],
				ISNULL(CASE [MasterBankAccount].IsActive WHEN 1 THEN 'A' WHEN 0 THEN 'I' END,'') [StatusCode],
				ISNULL(CASE [MasterBankAccount].IsActive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END,'') [StatusDescription],
				ISNULL(CASE [MDBankVerificationStatus].Code WHEN '04' THEN CONVERT(bit,1) ELSE CONVERT(bit,0) END, CONVERT(bit,0)) [IsVerified],
				ISNULL([MDBankVerificationStatus].Name, '') [VerificationStatus],
				ISNULL(CASE [MDSupplierClassification].Code WHEN '05' THEN CONVERT(bit,1)  WHEN '06' THEN CONVERT(bit,1) ELSE  ISNULL([MasterBankAccount].IsIdentifierLinkedAtBank, CONVERT(bit,0)) END, CONVERT(bit,0)) [IsIdentifierLinkedAtBank]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK) 
	INNER JOIN	[MasterSupplierDetail] WITH (NOLOCK) ON [MasterSupplierDetail].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	LEFT JOIN	[MDSupplierClassification] WITH (NOLOCK) ON [MDSupplierClassification].SupplierClassificationID = [MasterSupplierDetail].SupplierClassificationID
	INNER JOIN	[LinkMasterBankAccount] WITH (NOLOCK) ON [LinkMasterBankAccount].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterBankAccount] WITH (NOLOCK) ON [MasterBankAccount].MasterBankAccountID = [LinkMasterBankAccount].MasterBankAccountID
	INNER JOIN	[MDBankAccountType] WITH (NOLOCK) ON [MDBankAccountType].BankAccountTypeID = [MasterBankAccount].BankAccountTypeID
	LEFT JOIN	[MDBankVerificationStatus] WITH (NOLOCK) ON [MasterBankAccount].[BankVerificationStatusID] = [MDBankVerificationStatus].[BankVerificationStatusID]
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber AND [MasterBankAccount].MasterBankAccountID  = @MasterBankAccountID
GO
