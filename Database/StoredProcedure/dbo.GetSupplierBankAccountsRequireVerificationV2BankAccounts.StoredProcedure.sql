USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierBankAccountsRequireVerificationV2BankAccounts]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/11/02
-- Description:	Gets a list of master supplier where the bank accounts are in require verification state
-- Usage:		EXEC [dbo].[GetSupplierBankAccountsRequireVerification] 0
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierBankAccountsRequireVerificationV2BankAccounts]
(
	@IsPriorityUpload Bit,
	@SupplierNumber Varchar(20),
	@IsIdentifierLinkedAtBank Bit,
	@SupplierSource Varchar(50),
	@SupplierStatus Varchar(50)
)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	--===================================================================================================

	if(@IsPriorityUpload = 1)
	BEGIN
		SELECT DISTINCT
			UPPER(VS.Title) AS Title,
			UPPER(VS.Initials) AS Initials,
			UPPER(VS.FirstName) AS FirstName,
			UPPER(VS.LastNameLegalName) AS LastNameLegalName,
			VS.MasterBankID,
			VS.BankCode,
			VS.BranchName,
			VS.BranchNumber,
			VS.AccountType,
			VS.AccountNumber,
			VS.BankAccountStatus
		FROM
			vSupplierBankAccountsRequireVerificationV2 VS
			INNER JOIN [dbo].[MasterBankAccountPriorityVerification] P
				ON P.MasterBankAccountID = VS.MasterBankID
		WHERE
			VS.SupplierNumber = @SupplierNumber
			AND ISNULL(VS.IsIdentifierLinkedAtBank, CAST(1 AS Bit)) = @IsIdentifierLinkedAtBank
			AND VS.SupplierSource = @SupplierSource
			AND VS.SupplierStatus = @SupplierStatus
		ORDER BY 
			VS.MasterBankID
	END ELSE
	BEGIN
		SELECT DISTINCT
			UPPER(VS.Title) AS Title,
			UPPER(VS.Initials) AS Initials,
			UPPER(VS.FirstName) AS FirstName,
			UPPER(VS.LastNameLegalName) AS LastNameLegalName,
			VS.MasterBankID,
			VS.BankCode,
			VS.BranchName,
			VS.BranchNumber,
			VS.AccountType,
			VS.AccountNumber,
			VS.BankAccountStatus
		FROM 
			vSupplierBankAccountsRequireVerificationV2 VS 
		WHERE
			VS.SupplierNumber = @SupplierNumber
			AND ISNULL(VS.IsIdentifierLinkedAtBank, CAST(1 AS Bit)) = @IsIdentifierLinkedAtBank
			AND VS.SupplierSource = @SupplierSource
			AND VS.SupplierStatus = @SupplierStatus

		UNION ALL

		SELECT DISTINCT
			UPPER(P.Title) AS Title,
			UPPER(P.Initials) AS Initials,
			UPPER(P.FirstName) AS FirstName,
			UPPER(P.LastNameCompanyName) AS LastNameLegalName,
			0 AS MasterBankID,
			P.BankCode AS BankCode,
			P.BranchName AS BranchName,
			P.BranchNumber AS BranchNumber,
			P.AccountType AS AccountType,
			P.AccountNumber AS AccountNumber,
			'R' AS BankAccountStatus
		FROM
			MDPreLoadedBankAccounts P
			INNER JOIN MDBankVerificationStatus S
				ON S.BankVerificationStatusID = P.BankVerificationStatusID
			LEFT JOIN MDBankVerificationStatus S2
				ON S2.BankVerificationStatusID = P.BankVerificationStatusID2
		WHERE
			(S.EventCode = 'STATUS_MUNSUP_REJECTED' OR S2.EventCode = 'STATUS_MUNSUP_REJECTED')
			AND (P.OoSNumber = @SupplierNumber OR P.IDNumber = @SupplierNumber)

		ORDER BY VS.MasterBankID
	END
END
GO
