USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccountsRequireVerificationV2]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vSupplierBankAccountsRequireVerificationV2]
AS
SELECT DISTINCT
    SI.[SupplierNumber] AS [SupplierNumber]
	,CASE WHEN (BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING' AND BA.IsActive = 0)
			THEN 'P'
		WHEN (BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING' AND BA.IsActive = 1)
			THEN 'A'
		WHEN BVS2.EventCode = 'STATUS_DEACTIVATED_PENDING_VERIFICARION_NEW_IDENTIFIER'
			THEN 'I'
		WHEN SI.[IsActive] = 1
			THEN 'A'
		ELSE 'I'
	END AS SupplierStatus
	,CASE WHEN (BA.IsPreferredAccount = 1 AND (SC.Code = '05' OR SC.Code = '06') AND BA.IsSIImport = 1)
		THEN GT.OoSIDNumber
		ELSE ''
	 END AS OoSIDNumber
	,CASE WHEN ((BA.IsPreferredAccount = 0 AND (SC.Code = '05' OR SC.Code = '06'))
			OR NOT (SC.Code = '05' OR SC.Code = '06'))
		THEN 'CSDSUP'
		WHEN (BA.IsPreferredAccount = 1 AND (SC.Code = '05' OR SC.Code = '06') AND BA.IsSIImport = 1)
		THEN 'MUNSUP'
		ELSE 'CSDSUP'
	END AS SupplierSource
    ,ISNULL(BA.Title,'')[Title]
    ,ISNULL(BA.Initials,'')[Initials]
    ,ISNULL(BA.FirstName,'') [FirstName]
	,BA.IsPreferredAccount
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
	,CASE 
		WHEN BVS2.EventCode = 'STATUS_MUNSUP_REJECTED'
			THEN 'R'
		WHEN BVS2.EventCode = 'STATUS_DEACTIVATED_PENDING_VERIFICARION_NEW_IDENTIFIER'
			THEN 'I'
		WHEN BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING' and BA.IsActive=0 and BA.IsSIImport=1
			THEN 'P'
		WHEN BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING'
			THEN 'V'
		WHEN BA.IsActive = 1
			THEN ''
		ELSE 'I'
	END AS BankAccountStatus,
	BA.IsIdentifierLinkedAtBank
FROM
    [dbo].[MasterSupplierIdentification] SI WITH(NOLOCK)
	INNER JOIN [dbo].[MasterSupplierDetail] SD WITH(NOLOCK) 
		ON SI.[MasterSupplierIdentificationID] = SD.[MasterSupplierIdentificationID]
	INNER JOIN MDSupplierClassification SC
		ON SD.SupplierClassificationID = SC.SupplierClassificationID
	INNER JOIN MDSupplierSubClassification SSC
		ON SD.SupplierSubClassificationID = SSC.SupplierSubClassificationID
	INNER JOIN [dbo].[MDIDType] IDT WITH(NOLOCK) 
		ON IDT.[IDTypeID] = SD.[IDTypeID]
		AND IDT.Code IN ('001', '002', '003', '004', '005', '007', '008','009','010','011', '012')
	INNER JOIN [dbo].[LinkMasterBankAccount] LMB WITH(NOLOCK) 
		ON LMB.[MasterSupplierIdentificationID] = SI.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] BA WITH(NOLOCK) 
		ON BA.[MasterBankAccountID] = LMB.[MasterBankAccountID]
		AND ISNULL(BA.[IsForeignBankAccount], 0) = 0
	INNER JOIN [dbo].[MDBankAccountType] BAT WITH(NOLOCK) 
		ON BAT.[BankAccountTypeID] = BA.[BankAccountTypeID]
	INNER JOIN [dbo].[MDBankVerificationStatus] BVS WITH(NOLOCK) 
		ON BVS.[BankVerificationStatusID] = BA.[BankVerificationStatusID]
		AND (BVS.[EventCode] = 'STATUS_VERIFICATION_REQUIRED' OR BVS.[EventCode] = 'STATUS_DEACTIVATED_PENDING_ACK' OR BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING')
		AND (
			(BA.IsPreferredAccount = 0 AND (SC.Code = '05' OR SC.Code = '06'))
			OR NOT (SC.Code = '05' OR SC.Code = '06')
			OR (BA.IsPreferredAccount = 1 AND (SC.Code = '05' OR SC.Code = '06') AND BVS.[EventCode] = 'STATUS_VERIFIED_MUNSUP_PENDING')
			OR (BA.IsPreferredAccount = 1 AND (SC.Code = '05' OR SC.Code = '06') AND BA.IsSIImport = 0)
		)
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
	LEFT JOIN MDGovernmentType GT WITH(NOLOCK)
		ON GT.GovernmentTypeID = SD.GovernmentTypeID
	LEFT JOIN [dbo].[MDBankVerificationStatus] BVS2 WITH(NOLOCK) 
		ON BVS2.[BankVerificationStatusID] = BA.[BankVerificationStatusID2]
WHERE (
			BA.[BankVerificationStatusID2] = 0
			OR
			(
				BA.[BankVerificationStatusID2] > 0
				AND
				BVS.[EventCode] = 'STATUS_VERIFICATION_REQUIRED'
				AND
				BVS2.EventCode = 'STATUS_DEACTIVATED_PENDING_VERIFICARION_NEW_IDENTIFIER'
			)
			OR
			(
				BA.[BankVerificationStatusID2] > 0
				AND
				BVS.[EventCode] = 'STATUS_VERIFICATION_REQUIRED'
				AND
				BVS2.EventCode = 'STATUS_VERIFICATION_REQUIRED'
			)
		)
GO
