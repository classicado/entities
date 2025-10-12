USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierBankAccountsRequireVerificationV2Suppliers]    Script Date: 2025-10-12 12:09:43 PM ******/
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
CREATE PROCEDURE [dbo].[GetSupplierBankAccountsRequireVerificationV2Suppliers]
(
	@IsPriorityUpload Bit
)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	--===================================================================================================

	if(@IsPriorityUpload = 1)
	BEGIN
		SELECT DISTINCT
			VS.SupplierNumber,
			VS.SupplierStatus,
			VS.OoSIDNumber,
			VS.SupplierSource,
			UPPER(VS.Title) AS Title,
			UPPER(VS.Initials) AS Initials,
			UPPER(VS.FirstName) AS FirstName,
			UPPER(VS.LastNameLegalName) AS LastNameLegalName,
			VS.IDCompanyNumber,
			VS.VatNumber,
			VS.TaxNumber,
			VS.PhoneNumber,
			VS.CellNumber,
			VS.Email,
			ISNULL(VS.IsIdentifierLinkedAtBank, CAST(1 AS Bit)) AS IsIdentifierLinkedAtBank
		FROM
			vSupplierBankAccountsRequireVerificationV2 VS
			INNER JOIN [dbo].[MasterBankAccountPriorityVerification] P
				ON P.MasterBankAccountID = VS.MasterBankID
		where
			(
				(VS.SupplierStatus = 'A' AND VS.SupplierNumber NOT IN (
					SELECT SupplierNumber FROM vSupplierBankAccountsRequireVerificationV2 WHERE SupplierNumber = VS.SupplierNumber AND SupplierStatus = 'I'
				))
				OR
				VS.SupplierStatus = 'I'
				OR
				VS.SupplierStatus = 'P'
			)
		ORDER BY 
			SupplierNumber
	END ELSE
	BEGIN
		SELECT DISTINCT
			VS.SupplierNumber,
			VS.SupplierStatus,
			VS.OoSIDNumber,
			VS.SupplierSource,
			UPPER(VS.Title) AS Title,
			UPPER(VS.Initials) AS Initials,
			UPPER(VS.FirstName) AS FirstName,
			UPPER(VS.LastNameLegalName) AS LastNameLegalName,
			VS.IDCompanyNumber,
			VS.VatNumber,
			VS.TaxNumber,
			VS.PhoneNumber,
			VS.CellNumber,
			VS.Email,
			ISNULL(VS.IsIdentifierLinkedAtBank, CAST(1 AS Bit)) AS IsIdentifierLinkedAtBank
		FROM 
			vSupplierBankAccountsRequireVerificationV2 VS 
		where
			(
				(VS.SupplierStatus = 'A' AND VS.SupplierNumber NOT IN (
					SELECT SupplierNumber FROM vSupplierBankAccountsRequireVerificationV2 WHERE SupplierNumber = VS.SupplierNumber AND SupplierStatus = 'I'
				))
				OR
				VS.SupplierStatus = 'I'
				OR
				VS.SupplierStatus = 'P'
			)

		UNION ALL

		SELECT DISTINCT
			'' AS SupplierNumber,
			'' AS SupplierStatus,
			P.OoSNumber AS OoSIDNumber,
			P.OoSType AS SupplierSource,
			UPPER(P.Title) AS Title,
			UPPER(P.Initials) AS Initials,
			UPPER(P.FirstName) AS FirstName,
			UPPER(P.LastNameCompanyName) AS LastNameLegalName,
			P.IDNumber AS IDCompanyNumber,
			'' AS VatNumber,
			'' AS TaxNumber,
			'' AS PhoneNumber,
			'' AS CellNumber,
			'' AS Email,
			CAST(0 AS Bit) AS IsIdentifierLinkedAtBank
		FROM
			MDPreLoadedBankAccounts P
			INNER JOIN MDBankVerificationStatus S
				ON S.BankVerificationStatusID = P.BankVerificationStatusID
			LEFT JOIN MDBankVerificationStatus S2
				ON S2.BankVerificationStatusID = P.BankVerificationStatusID2
		WHERE
			(S.EventCode = 'STATUS_MUNSUP_REJECTED' OR S2.EventCode = 'STATUS_MUNSUP_REJECTED')

		ORDER BY SupplierNumber
	END
END
GO
