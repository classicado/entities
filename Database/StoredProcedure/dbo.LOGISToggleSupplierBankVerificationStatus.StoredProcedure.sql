USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISToggleSupplierBankVerificationStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/* *****************************************************************************************************
	ABSTRACT:	Toggles a supplier's preferred bank account's verification status between successfull and pending
	AUTHOR:		D. Dreyer
	DATE:		2016/08/01
		
	HISTORY:	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	2016/08/01	D. Dreyer			1.0.0.0		Created
		
******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISToggleSupplierBankVerificationStatus] 
@SupplierNumber VARCHAR(11)
AS
	IF UPPER(@@SERVERNAME) LIKE 'PROD%' THROW 50001, 'Execution of this stored procedure is not allowed in PROD environments', 1;

	SET NOCOUNT ON;

	UPDATE 
			[MasterBankAccount]
	SET 
			[BankVerificationStatusID] = CASE WHEN [BankVerificationStatusID] = 4 THEN 1 ELSE 4 END
	FROM	
			[MasterBankAccount]
	INNER JOIN
			[LinkMasterBankAccount]
		ON	[LinkMasterBankAccount].[MasterBankAccountID] = [MasterBankAccount].[MasterBankAccountID]
	INNER JOIN
			[MasterSupplierIdentification]
		ON	[MasterSupplierIdentification].[MasterSupplierIdentificationID] = [LinkMasterBankAccount].[MasterSupplierIdentificationID]
	WHERE		
			[MasterSupplierIdentification].[SupplierNumber] = @SupplierNumber
		AND	[MasterBankAccount].[IsPreferredAccount] = 1

GO
