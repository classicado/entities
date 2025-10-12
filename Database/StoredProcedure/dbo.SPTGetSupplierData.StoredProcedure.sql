USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/* =============================================
Author:			Wickus Odendaal
Create date:	2015-12-14
Description:	Get Suppliers data for support reasons
Usage:			EXEC dbo.[SPTGetSupplierData] 'MAAA0078551'
================================================
             Change History

Author:		Sifikile Sokutu
Update date:	2016-07-05
Description:	changed query to allow supplier records to be returned even when there 
				is no prefered contact or prefered address.

Author:			Wickus Odendaal
Update date:	2016-08-01
Description:	Added bank verification failure response messages

Author:			Jemaine Shezi
Update date:	2016-08-11
Description:	Added NPO field

Author:			Wickus Odendaal
Update date:	2016-11-09
Description:	Bug 2210, Updated banking and address details on request to link to the correct tables and get data from the correct fields.
================================================*/
CREATE PROCEDURE [dbo].[SPTGetSupplierData]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
    DECLARE @tblSPTGetSupplierData TABLE
        ([si_UniqueRegistrationReference] VARCHAR(500)
        ,[si_SupplierNumber] VARCHAR(500) 
        ,[si_LegalName] VARCHAR(500) 
        ,[si_TradingName] VARCHAR(500) 
        ,[si_SuppierType] VARCHAR(500) 
        ,[si_SupplierSubType] VARCHAR(500) 
        ,[si_GovernmentBreakdown] VARCHAR(500) 
        ,[si_SAIDNumber] VARCHAR(500) 
        ,[si_ForeignIDNumber] VARCHAR(500) 
        ,[si_ForeignPassportNumber] VARCHAR(500) 
        ,[si_WorkPermitNumber] VARCHAR(500) 
        ,[si_SACompanyNumber] VARCHAR(500) 
        ,[si_NonProfitOrganisationNumber] VARCHAR(500) 
        ,[si_ForeignCompanyRegistrationNumber] VARCHAR(500)
        ,[si_SATrustRegistrationNumber] VARCHAR(500)
        ,[si_ForeignTrustRegistrationNumber] VARCHAR(500)
        ,[si_AccountingOfficerInternalIdentificationNumber] VARCHAR(500)
        ,[si_RegistrationDate] VARCHAR(500) 
        ,[cnt_IsPreferred] VARCHAR(500) 
        ,[cnt_Name] VARCHAR(500) 
        ,[cnt_Surname] VARCHAR(500) 
        ,[cnt_EmailAddress] VARCHAR(500) 
        ,[cnt_CellphoneNumber] VARCHAR(500) 
        ,[bnk_IsPreferred] VARCHAR(500) 
        ,[bnk_AccountHolder] VARCHAR(500) 
        ,[bnk_BankName] VARCHAR(500) 
        ,[bnk_AccountNumber] VARCHAR(500) 
        ,[bnk_VerificationResponse] VARCHAR(500) 
        ,[bnk_VerificationStatus] VARCHAR(500) 
        ,[bnk_VerificationDate] VARCHAR(500) 
        ,[tax_IsRegistered] VARCHAR(500) 
        ,[tax_IncomeTaxNumber] VARCHAR(500) 
        ,[tax_VATNumber] VARCHAR(500) 
        ,[tax_PAYENumber] VARCHAR(500) 
        ,[tax_TaxClearanceCertificateExpiryDate] VARCHAR(500)
        ,[tax_ValidationResponse] VARCHAR(500) 
        ,[addr_IsPreferred] BIT
        ,[addr_AddressType] VARCHAR(500) 
        ,[addr_AddressLine1] VARCHAR(500) 
        ,[addr_AddressLine2] VARCHAR(500) 
        ,[addr_Province] VARCHAR(500) 
        ,[addr_Municipality] VARCHAR(500) 
        ,[addr_City] VARCHAR(500) 
        ,[addr_Suburb] VARCHAR(500) 
        ,[addr_Country] VARCHAR(500)
		,[si_SupplierState] Varchar(500))
	
	-- Get Master Details
    INSERT INTO @tblSPTGetSupplierData
	SELECT
		 D.[SupplierRegistrationSecurityNumber]
		,D.[SupplierNumber]
		,A.[LegalName]
		,A.[TradingName]
		,mdsc.[Name]
		,mdssc.[Name]
		,mdgt.[Name]
		,A.[SAIDNumber]
		,A.[ForeignIDNumber]
		,A.[ForeignPassportNumber]
		,A.[WorkPermitNumber]
		,A.[SACompanyNumber]
		,A.[NonProfitOrganisationNumber]
		,A.[ForeignCompanyRegistrationNumber]
		,A.[SATrustRegistrationNumber]
		,A.[ForeignTrustRegistrationNumber]
		,A.[AccountingOfficerInternalIdentificationNumber]
		,CASE WHEN CONVERT(VARCHAR(10), A.[RegistrationDate], 120) = '1900-01-01'
			THEN ''
			ELSE CONVERT(VARCHAR(10), A.[RegistrationDate], 120)
		 END [si_RegistrationDate]
		,CASE WHEN C.[IsPreferred] = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [cnt_IsPreferred]
		,C.[Name]
		,C.[Surname]
		,C.[EmailAddress]
		,C.[CellphoneNumber]
		,CASE WHEN mb.[IsPreferredAccount] = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [bnk_IsPreferred]
		,mb.[AccountHolder]
		,mb.[BankName]
		,mb.[AccountNumber]
		,CASE WHEN ISNULL(mb.[BankVerificationStatusID], 0) = 2
			THEN STUFF((SELECT DISTINCT
							'; ' + REPLACE(bvr.Name, '.', '')
							FROM
							[dbo].[MasterBankAccountVerificationResponse] t2
							INNER JOIN [dbo].[MDBankVerificationResponse] bvr ON bvr.[BankVerificationResponseID] = t2.[BankVerificationResponseID]
							WHERE
							t2.[MasterBankAccountID] = mb.[MasterBankAccountID]
							AND t2.[ResponseDate] = (SELECT
													MAX([ResponseDate])
													FROM
													[MasterBankAccountVerificationResponse]
													WHERE
													[MasterBankAccountID] = mb.[MasterBankAccountID]
													)
					FOR
						XML PATH('')
					), 1, 1, '')
				ELSE ''
		 END [bnk_VerificationResponse]
		,mb.[Name]
		,CASE WHEN CONVERT(VARCHAR(10), mb.[BankVerificationDate], 120) = '1900-01-01'
				THEN mb.[EditDate]
				ELSE CONVERT(VARCHAR(10), mb.[BankVerificationDate], 120)
		 END [bnk_VerificationDate]
		,CASE WHEN mt.IsRegistered = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [tax_IsRegistered]
		,mt.[IncomeTaxNumber]
		,mt.[VATNumber]
		,mt.[PAYENumber]
		,CASE WHEN CONVERT(VARCHAR(10), mt.[TaxClearanceCertificateExpiryDate], 120) = '1900-01-01'
			THEN ''
			ELSE CONVERT(VARCHAR(10), mt.[TaxClearanceCertificateExpiryDate], 120)
		 END [tax_TaxClearanceCertificateExpiryDate]
		,mt.[ValidationResponse]
		,maddr.[IsPreferred]
		,mdaddtyoe.[Name]
		,maddr.[AddressLine1]
		,maddr.[AddressLine2]
		,mdprov.[Name]
		,mdmanu.[Name]
		,mdcity.[Name]
		,mdsuburb.[Name]
		,mdcountry.[Name]
		,ss.EventCode
	FROM [dbo].[MasterSupplierDetail] A
	INNER JOIN [dbo].[MasterSupplierIdentification] D ON D.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
												AND D.[SupplierNumber] = @SupplierNumber
	INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = D.SupplierStateID
	-- Classifications
	INNER JOIN dbo.MDSupplierClassification mdsc ON mdsc.SupplierClassificationID = A.SupplierClassificationID
	INNER JOIN dbo.MDSupplierSubClassification mdssc ON mdssc.SupplierSubClassificationID = A.SupplierSubClassificationID
	INNER JOIN dbo.MDGovernmentType mdgt ON mdgt.GovernmentTypeID = A.GovernmentTypeID
	-- Tax
	INNER JOIN LinkMasterSupplierTax lmst ON lmst.MasterSupplierID = D.[MasterSupplierIdentificationID]
	INNER JOIN MasterTax mt ON mt.MasterTaxID = lmst.MasterTaxID
	-- Contact
	LEFT JOIN [dbo].[LinkMasterSupplierContact] B ON B.[MasterSupplierID] = D.[MasterSupplierIdentificationID]
	LEFT JOIN [dbo].[MasterContact] C ON C.[MasterContactID] = B.[MasterContactID]
										AND C.[IsPreferred] = 1
	-- Bank
	LEFT JOIN (
		SELECT
			SI_I.MasterSupplierIdentificationID,
			mb.*,
			mbvs.EventCode,
			mbvs.Name
		FROM
			[dbo].[LinkMasterBankAccount] lnkMB
			INNER JOIN MasterSupplierIdentification SI_I
				ON SI_I.MasterSupplierIdentificationID = lnkMB.MasterSupplierIdentificationID
				AND SI_I.SupplierNumber = @SupplierNumber
			INNER JOIN [dbo].[MasterBankAccount] mb ON mb.[MasterBankAccountID] = lnkMB.[MasterBankAccountID] and mb.IsPreferredAccount = 1
			INNER JOIN [dbo].[MDBankVerificationStatus] mbvs ON mbvs.[BankVerificationStatusID] = mb.[BankVerificationStatusID]
	) mb
	on mb.MasterSupplierIdentificationID = D.MasterSupplierIdentificationID
	-- Address INNER 
	LEFT JOIN dbo.LinkMasterSupplierAddress lmsa ON lmsa.MasterSupplierID = D.MasterSupplierIdentificationID
	LEFT JOIN dbo.MasterAddress maddr ON maddr.MasterAddressID = lmsa.MasterAddressID
	LEFT JOIN dbo.MDAddressType mdaddtyoe ON mdaddtyoe.AddressTypeID = maddr.AddressTypeID
	LEFT JOIN dbo.MDProvince mdprov ON mdprov.ProvinceID = maddr.ProvinceID
	LEFT JOIN dbo.MDMunicipality mdmanu ON mdmanu.MunicipalityID = maddr.MunicipalityID
	LEFT JOIN dbo.MDCity mdcity ON mdcity.CityID = maddr.CityID
	LEFT JOIN dbo.MDSuburb mdsuburb ON mdsuburb.SuburbID = maddr.SuburbID
	LEFT JOIN dbo.MDCountry mdcountry ON mdcountry.CountryID = maddr.CountryID;
		
	-- Get Request Details
    INSERT INTO @tblSPTGetSupplierData
	SELECT
		 '' [si_UniqueRegistrationReference]
		,D.[SupplierRequestNumber]
		,A.[LegalName]
		,A.[TradingName]
		,mdsc.[Name]
		,mdssc.[Name]
		,mdgt.[Name]
		,A.[SAIDNumber]
		,A.[ForeignIDNumber]
		,A.[ForeignPassportNumber]
		,A.[WorkPermitNumber]
		,A.[SACompanyNumber]
		,A.[NonProfitOrganisationNumber]
		,A.[ForeignCompanyRegistrationNumber]
		,A.[SATrustRegistrationNumber]
		,A.[ForeignTrustRegistrationNumber]
		,A.[AccountingOfficerInternalIdentificationNumber]
		,CASE WHEN CONVERT(VARCHAR(10), A.[RegistrationDate], 120) = '1900-01-01'
			THEN ''
			ELSE CONVERT(VARCHAR(10), A.[RegistrationDate], 120)
		 END [si_RegistrationDate]
		,CASE WHEN C.[IsPreferred] = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [cnt_IsPreferred]
		,C.[Name]
		,C.[Surname]
		,C.[EmailAddress]
		,C.[CellphoneNumber]
		,CASE WHEN rb.[IsPreferredAccount] = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [bnk_IsPreferred]
		,rb.[AccountHolder]
		,rb.[BankName]
		,rb.[AccountNumber]
		,'' [bnk_VerificationResponse]
		,'' [bnk_VerificationStatus]
		,'' [bnk_VerificationDate]
		,CASE WHEN rt.IsRegistered = 1 
			THEN 'Yes'
			ELSE 'No'
		 END [tax_IsRegistered]
		,rt.[IncomeTaxNumber]
		,rt.[VATNumber]
		,rt.[PAYENumber]
		,CASE WHEN CONVERT(VARCHAR(10), rt.[TaxClearanceCertificateExpiryDate], 120) = '1900-01-01'
			THEN ''
			ELSE CONVERT(VARCHAR(10), rt.[TaxClearanceCertificateExpiryDate], 120)
		 END [tax_TaxClearanceCertificateExpiryDate]
		,rt.[ValidationResponse]
		,raddr.[IsPreferred]
		,mdaddtyoe.[Name]
		,raddr.[AddressLine1]
		,raddr.[AddressLine2]
		,mdprov.[Name]
		,mdmanu.[Name]
		,mdcity.[Name]
		,mdsuburb.[Name]
		,mdcountry.[Name]
		,SS.EventCode
	FROM [dbo].[RequestSupplierDetail] A
	INNER JOIN [dbo].[RequestSupplierIdentification] D ON D.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
													AND D.[SupplierRequestNumber] = @SupplierNumber
	INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = D.SupplierStateID
	-- Classifications
	INNER JOIN dbo.[MDSupplierClassification] mdsc ON mdsc.[SupplierClassificationID] = A.[SupplierClassificationID]
	INNER JOIN dbo.[MDSupplierSubClassification] mdssc ON mdssc.[SupplierSubClassificationID] = A.[SupplierSubClassificationID]
	INNER JOIN dbo.[MDGovernmentType] mdgt ON mdgt.[GovernmentTypeID] = A.[GovernmentTypeID]
	-- Contact
	LEFT JOIN [dbo].[LinkRequestSupplierContact] B ON B.[RequestSupplierIdentificationID] = D.[RequestSupplierIdentificationID]
	LEFT JOIN [dbo].[RequestContact] C ON C.[RequestContactID] = B.[RequestContactID]
											AND C.[IsPreferred] = 1
	-- Bank
	LEFT JOIN (
		SELECT
			SI_I.RequestSupplierIdentificationID,
			mb.*
		FROM
			[dbo].LinkRequestSupplierBankAccount lnkMB
			INNER JOIN RequestSupplierIdentification SI_I
				ON SI_I.RequestSupplierIdentificationID = lnkMB.RequestSupplierIdentificationID
				AND SI_I.[SupplierRequestNumber] = @SupplierNumber
			INNER JOIN [dbo].[RequestBankAccount] mb ON mb.[RequestBankAccountID] = lnkMB.[RequestBankAccountID] and mb.IsPreferredAccount = 1
	) rb
	on rb.RequestSupplierIdentificationID = D.RequestSupplierIdentificationID
	
	-- Tax
	LEFT JOIN dbo.[LinkRequestSupplier] lrs ON lrs.[RequestSupplierIdentificationID] = D.[RequestSupplierIdentificationID]
	LEFT JOIN dbo.LinkRequestSupplierTax lrst ON lrst.[RequestSupplierIdentificationID] = D.[RequestSupplierIdentificationID]
	LEFT JOIN dbo.[RequestTax] rt ON rt.[RequestTaxID] = lrst.[RequestTaxID]
	-- Address 
	LEFT JOIN dbo.[LinkRequestSupplierAddress] lrsa ON [lrsa].[RequestSupplierIdentificationID] = [D].[RequestSupplierIdentificationID]
	LEFT JOIN dbo.[RequestAddress] raddr ON raddr.[RequestAddressID] = lrsa.[RequestAddressID]
	LEFT JOIN dbo.[MDAddressType] mdaddtyoe ON mdaddtyoe.[AddressTypeID] = raddr.[AddressTypeID]
	LEFT JOIN dbo.[MDProvince] mdprov ON mdprov.[ProvinceID] = raddr.[ProvinceID]
	LEFT JOIN dbo.[MDMunicipality] mdmanu ON mdmanu.[MunicipalityID] = raddr.[MunicipalityID]
	LEFT JOIN dbo.[MDCity] mdcity ON mdcity.[CityID] = raddr.[City]
	LEFT JOIN dbo.[MDSuburb] mdsuburb ON mdsuburb.SuburbID	 = raddr.[SuburbID]
	LEFT JOIN dbo.[MDCountry] mdcountry ON mdcountry.[CountryID] = raddr.[CountryID]

	--Get all data
    IF (SELECT COUNT(1) FROM @tblSPTGetSupplierData WHERE [addr_IsPreferred] = 1) > 0
        SELECT TOP 1
             [si_UniqueRegistrationReference]
            ,[si_SupplierNumber]
            ,[si_LegalName]
            ,[si_TradingName]
            ,[si_SuppierType]
            ,[si_SupplierSubType]
            ,[si_GovernmentBreakdown]
            ,ISNULL([si_SAIDNumber], 'None') [si_SAIDNumber]
            ,ISNULL([si_ForeignIDNumber], 'None') [si_ForeignIDNumber]
            ,ISNULL([si_ForeignPassportNumber], 'None') [si_ForeignPassportNumber]
            ,ISNULL([si_WorkPermitNumber], 'None') [si_WorkPermitNumber]
            ,ISNULL([si_SACompanyNumber], 'None') [si_SACompanyNumber]
            ,ISNULL([si_NonProfitOrganisationNumber], 'None') [si_NonProfitOrganisationNumber]
            ,ISNULL([si_ForeignCompanyRegistrationNumber], 'None') [si_ForeignCompanyRegistrationNumber]
            ,ISNULL([si_SATrustRegistrationNumber], 'None') [si_SATrustRegistrationNumber]
            ,ISNULL([si_ForeignTrustRegistrationNumber], 'None') [si_ForeignTrustRegistrationNumber]
            ,ISNULL([si_AccountingOfficerInternalIdentificationNumber], 'None') [si_AccountingOfficerInternalIdentificationNumber]
            ,[si_RegistrationDate]
            ,[cnt_IsPreferred]
            ,ISNULL([cnt_Name], 'None') [cnt_Name]
            ,ISNULL([cnt_Surname], 'None') [cnt_Surname]
            ,ISNULL([cnt_EmailAddress], 'None') [cnt_EmailAddress]
            ,ISNULL([cnt_CellphoneNumber], 'None') [cnt_CellphoneNumber]
            ,[bnk_IsPreferred]
            ,ISNULL([bnk_AccountHolder], 'None') [bnk_AccountHolder]
            ,ISNULL([bnk_BankName], 'None') [bnk_BankName]
            ,ISNULL([bnk_AccountNumber], 'None') [bnk_AccountNumber]
            ,ISNULL([bnk_VerificationResponse], 'None') [bnk_VerificationResponse]
            ,ISNULL([bnk_VerificationStatus], 'None') [bnk_VerificationStatus]
            ,ISNULL([bnk_VerificationDate], 'None') [bnk_VerificationDate]
            ,[tax_IsRegistered]
            ,[tax_IncomeTaxNumber]
            ,[tax_VATNumber]
            ,[tax_PAYENumber]
            ,[tax_TaxClearanceCertificateExpiryDate]
            ,[tax_ValidationResponse]
            ,CASE WHEN [addr_IsPreferred] = 1 
				THEN 'Yes'
                ELSE 'No'
             END [addr_IsPreferred]
            ,[addr_AddressType]
            ,[addr_AddressLine1]
            ,[addr_AddressLine2]
            ,[addr_Province]
            ,[addr_Municipality]
            ,[addr_City]
            ,[addr_Suburb]
            ,[addr_Country]
			,[si_SupplierState]
        FROM
            @tblSPTGetSupplierData
        WHERE
            [addr_IsPreferred] = 1 
		ORDER BY [cnt_IsPreferred] DESC
    ELSE
        SELECT TOP 1
             [si_UniqueRegistrationReference]
            ,[si_SupplierNumber]
            ,[si_LegalName]
            ,[si_TradingName]
            ,[si_SuppierType]
            ,[si_SupplierSubType]
            ,[si_GovernmentBreakdown]
            ,ISNULL([si_SAIDNumber], 'None') [si_SAIDNumber]
            ,ISNULL([si_ForeignIDNumber], 'None') [si_ForeignIDNumber]
            ,ISNULL([si_ForeignPassportNumber], 'None') [si_ForeignPassportNumber]
            ,ISNULL([si_WorkPermitNumber], 'None') [si_WorkPermitNumber]
            ,ISNULL([si_SACompanyNumber], 'None') [si_SACompanyNumber]
            ,ISNULL([si_NonProfitOrganisationNumber], 'None') [si_NonProfitOrganisationNumber]
            ,ISNULL([si_ForeignCompanyRegistrationNumber], 'None') [si_ForeignCompanyRegistrationNumber]
            ,ISNULL([si_SATrustRegistrationNumber], 'None') [si_SATrustRegistrationNumber]
            ,ISNULL([si_ForeignTrustRegistrationNumber], 'None') [si_ForeignTrustRegistrationNumber]
            ,ISNULL([si_AccountingOfficerInternalIdentificationNumber], 'None') [si_AccountingOfficerInternalIdentificationNumber]
            ,[si_RegistrationDate]
            ,[cnt_IsPreferred]
            ,ISNULL([cnt_Name], 'None') [cnt_Name]
            ,ISNULL([cnt_Surname], 'None') [cnt_Surname]
            ,ISNULL([cnt_EmailAddress], 'None') [cnt_EmailAddress]
            ,ISNULL([cnt_CellphoneNumber], 'None') [cnt_CellphoneNumber]
            ,[bnk_IsPreferred]
            ,ISNULL([bnk_AccountHolder], 'None') [bnk_AccountHolder]
            ,ISNULL([bnk_BankName], 'None') [bnk_BankName]
            ,ISNULL([bnk_AccountNumber], 'None') [bnk_AccountNumber]
            ,ISNULL([bnk_VerificationResponse], 'None') [bnk_VerificationResponse]
            ,ISNULL([bnk_VerificationStatus], 'None') [bnk_VerificationStatus]
            ,ISNULL([bnk_VerificationDate], 'None') [bnk_VerificationDate]
            ,[tax_IsRegistered]
            ,[tax_IncomeTaxNumber]
            ,[tax_VATNumber]
            ,[tax_PAYENumber]
            ,[tax_TaxClearanceCertificateExpiryDate]
            ,[tax_ValidationResponse]
            ,CASE WHEN addr_IsPreferred = 1 
				THEN 'Yes'
                ELSE 'No'
             END [addr_IsPreferred]
            ,ISNULL([addr_AddressType], 'None') [addr_AddressType]
            ,ISNULL([addr_AddressLine1], 'None') [addr_AddressLine1]
            ,ISNULL([addr_AddressLine2], 'None') [addr_AddressLine2]
            ,ISNULL([addr_Province], 'None') [addr_Province]
            ,ISNULL([addr_Municipality], 'None') [addr_Municipality]
            ,ISNULL([addr_City], 'None') [addr_City]
            ,ISNULL([addr_Suburb], 'None') [addr_Suburb]
            ,ISNULL([addr_Country], 'None') [addr_Country]
			,ISNULL([si_SupplierState], 'None')[si_SupplierState]
        FROM
            @tblSPTGetSupplierData;
END
GO
