USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierBankDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier master bank details information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		06/04/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	06/04/2016	JF van der Wateren	1.0.0.0		Created
	02/06/2016  G Mathai			1.1.0.0		Added Bank Verification Status
	02/08/2016	K McCrindle			1.2.0.0		Added ID,AccountType and removed account num mask
	05/08/2016	K McCrindle			1.3.0.0		Added IsVerified, IsActive and StatusCode
	25/05/2017	S Jan    			1.4.0.0		Modified the script to only return active and verified accounts
	10/10/2017	G Mathai			1.5.0.0		Modified the script to return if the supplier's ID is linked at the bank
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierBankDetails] 
@SupplierNumber VARCHAR(11)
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
				ISNULL(CASE [MDSupplierClassification].Code WHEN '05' THEN CONVERT(bit,1) WHEN '06' THEN CONVERT(bit,1) ELSE  ISNULL([MasterBankAccount].IsIdentifierLinkedAtBank, CONVERT(bit,0)) END, CONVERT(bit,0)) [IsIdentifierLinkedAtBank]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK) 
	INNER JOIN	[MasterSupplierDetail] WITH (NOLOCK) ON [MasterSupplierDetail].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	LEFT JOIN	[MDSupplierClassification] WITH (NOLOCK) ON [MDSupplierClassification].SupplierClassificationID = [MasterSupplierDetail].SupplierClassificationID
	INNER JOIN	[LinkMasterBankAccount] WITH (NOLOCK) ON [LinkMasterBankAccount].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterBankAccount] WITH (NOLOCK) ON [MasterBankAccount].MasterBankAccountID = [LinkMasterBankAccount].MasterBankAccountID
	INNER JOIN	[MDBankAccountType] WITH (NOLOCK) ON [MDBankAccountType].BankAccountTypeID = [MasterBankAccount].BankAccountTypeID
	LEFT JOIN	[MDBankVerificationStatus] WITH (NOLOCK) ON [MasterBankAccount].[BankVerificationStatusID] = [MDBankVerificationStatus].[BankVerificationStatusID]
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber AND [MasterBankAccount].IsActive = 1
	AND [MDBankVerificationStatus].Code = '04'
GO
