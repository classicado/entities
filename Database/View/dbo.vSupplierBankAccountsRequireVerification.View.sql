USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccountsRequireVerification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vSupplierBankAccountsRequireVerification]
AS
SELECT DISTINCT
        SI.[SupplierNumber] AS [SupplierNumber]
        ,ISNULL(BA.Title,'')[Title]
        ,ISNULL(BA.Initials,'')[Initials]
        ,ISNULL(BA.FirstName,'') [FirstName]
        ,CASE WHEN SD.SupplierClassificationID = 1 THEN --If classification is of type individual then only use the last name
			LEFT(ISNULL(BA.LastName, ''), 60) 
			ELSE
			LEFT(ISNULL(BA.[AccountHolder], ''), 60) 
			END [LastNameLegalName]
        ,
		CASE WHEN BA.IsIdentifierLinkedAtBank = 0
			THEN
				''
			ELSE
				LEFT(ISNULL(CASE 
								WHEN SC.Code = '07' AND SSC.Code = '62' --Unincorporated Body of Persons - Partnership
									THEN ''
								WHEN IDT.[Code] = '001' 
									THEN SD.[SAIDNumber]
								WHEN IDT.[Code] = '002' 
									THEN SD.[ForeignIDNumber]
								WHEN IDT.[Code] = '003'
									THEN SD.[ForeignPassportNumber]
								WHEN IDT.[Code] = '004' 
									THEN SD.[SACompanyNumber]
								WHEN IDT.[Code] = '005'
									THEN SD.[ForeignCompanyRegistrationNumber]
								WHEN IDT.[Code] = '007'
									THEN SD.SATrustRegistrationNumber
								WHEN IDT.[Code] = '008'
									THEN SD.ForeignTrustRegistrationNumber
								WHEN IDT.[Code] = '009' 
									THEN SD.[WorkPermitNumber]
								WHEN IDT.[Code] = '011'--NPO 
									THEN SD.NonProfitOrganisationNumber
							END, ''), 32) 
		END AS [IDCompanyNumber]
        ,LEFT(ISNULL(MT.[VATNumber], ''), 32) AS [VatNumber]
        ,LEFT(ISNULL(MT.[IncomeTaxNumber], ''), 32) AS [TaxNumber]
        ,LEFT(ISNULL(MC.[TelephoneNumber], ''), 13) AS [PhoneNumber]
        ,LEFT(ISNULL(MC.[CellphoneNumber], ''), 15) AS [CellNumber]
        ,LEFT(ISNULL(MC.[EmailAddress], ''), 32) AS [Email]
        ,ISNULL(BA.[MasterBankAccountID], 0) AS [MasterBankID]
        ,'' AS [BankCode]
        ,LEFT(ISNULL(BA.[BranchName], ''), 32) AS [BranchName]
        ,ISNULL(BA.[BranchNumber], '') AS [BranchNumber]
        ,ISNULL(BAT.[Code], '') AS [AccountType]
        ,ISNULL(BA.[AccountNumber], '') AS [AccountNumber]
    FROM
        [dbo].[MasterSupplierIdentification] SI WITH(NOLOCK)
		INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = SI.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
		INNER JOIN [dbo].[MasterSupplierDetail] SD WITH(NOLOCK) 
			ON SI.[MasterSupplierIdentificationID] = SD.[MasterSupplierIdentificationID]
		INNER JOIN MDSupplierClassification SC
			ON SD.SupplierClassificationID = SC.SupplierClassificationID
		INNER JOIN MDSupplierSubClassification SSC
			ON SD.SupplierSubClassificationID = SSC.SupplierSubClassificationID
		INNER JOIN [dbo].[MDIDType] IDT WITH(NOLOCK) 
			ON IDT.[IDTypeID] = SD.[IDTypeID]
			AND IDT.Code IN ('001', '002', '003', '004', '005', '007', '008','009','010','011')
		INNER JOIN [dbo].[LinkMasterBankAccount] LMB WITH(NOLOCK) 
			ON LMB.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
		INNER JOIN [dbo].[MasterBankAccount] BA WITH(NOLOCK) 
			ON BA.[MasterBankAccountID] = LMB.[MasterBankAccountID]
			AND BA.[IsActive] = 1
			AND BA.[IsPreferredAccount] = 1
			AND ISNULL(BA.[IsForeignBankAccount], 0) = 0
		INNER JOIN [dbo].[MDBankAccountType] BAT WITH(NOLOCK) 
			ON BAT.[BankAccountTypeID] = BA.[BankAccountTypeID]
		INNER JOIN [dbo].[MDBankVerificationStatus] BVS WITH(NOLOCK) 
			ON BVS.[BankVerificationStatusID] = BA.[BankVerificationStatusID]
			AND BVS.[EventCode] = 'STATUS_VERIFICATION_REQUIRED'
		INNER JOIN [dbo].[LinkMasterSupplierContact] LMC WITH(NOLOCK) 
			ON LMC.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
		INNER JOIN [dbo].[MasterContact] MC WITH(NOLOCK) 
			ON MC.[MasterContactID] = LMC.[MasterContactID]
			AND MC.[IsActive] = 1
			AND MC.[IsPreferred] = 1
		LEFT JOIN [dbo].[LinkMasterSupplierTax] LMT WITH(NOLOCK) 
			ON LMT.[MasterSupplierID] = SI.[MasterSupplierIdentificationID]
		LEFT JOIN MasterTax MT WITH(NOLOCK) 
			ON MT.[MasterTaxID] = LMT.[MasterTaxID]
            AND MT.[IsActive] = 1
            AND MT.[IsRegistered] = 1
            AND MT.[IsValidCertificate] = 1
    WHERE
        SI.[IsActive] = 1
		AND NOT (ISNUMERIC(AccountNumber) = 1 and len(AccountNumber) < 17 AND CAST(AccountNumber as numeric(18, 2)) = 0)



GO
