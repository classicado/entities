USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetBankAccount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetBulkFileSubsetBankAccount] 'MAAA0000518'
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetBankAccount]
    @MasterSupplierNumber VARCHAR(11)
AS
BEGIN
	SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

DECLARE @MasterSupplierIdentificationID int = ( select top 1  [MasterSupplierIdentificationID] from [MasterSupplierIdentification] where SupplierNumber =   @MasterSupplierNumber)
 

SELECT CASE
        WHEN mba.ispreferredaccount = 0 THEN 'false'
        WHEN mba.ispreferredaccount = 1 THEN 'true'
      END                     AS IsPreferredAccount,
      mba.masterbankaccountid [BankAccountID],
      mba.[accountholder],
      mdbat.[code]            [BankAccountTypeCode],
      mdbat.[name]            [BankAccountTypeName],
      mba.[bankname],
      mdbs.code               AS BankCode,
      mba.[branchname],
      mba.[branchnumber],
      mba.[accountnumber],
      CASE
        WHEN mba.isforeignbankaccount = 0 THEN 'false'
        WHEN mba.isforeignbankaccount = 1 THEN 'true'
      END                     AS IsForeignBankAccount,
      mdbavs.code             AS BankAccountStatusCode,
      mdbavs.NAME             AS BankAccountStatusName 
      ,
      NULL                    AS AddressLine1,
      NULL                    AS AddressLine2,
      NULL                    AS CountryCode,
      NULL                    AS CountryName,
      NULL                    AS ZipCode,
      mba.createddate,
      mba.editdate






		

		,mba.[MasterBankAccountID]
		,mba.[AccountHolder] 
		,mba.[BankName]
		--,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END AS BankCode
		,mba.[BranchName]
		,mba.[BranchNumber]
		,mba.[AccountNumber]
	--	,mdbavs.[Code] [BankAccountStatusCode]
	--	,mdbavs.[Name] [BankAccountStatusName]
	--	,mba.[IsForeignBankAccount]
	--	,'' as  CountryCode --ISNULL(F.[Code], '') [CountryCode]
	--	,'' as CountryName --ISNULL(F.[Name], '') [CountryName]
--		,ISNULL(mba.[AddressLine1], '') [AddressLine1]
--		,ISNULL(mba.[AddressLine2], '') [AddressLine2]
		,ISNULL(mba.[PostalCode], '') [PostalCode] 
	--	,[IsPreferredAccount]
	--	,mba.[MasterBankAccountID]'BankAccountID'
		,mba.[IsPreferredAccount]'IsPreferred'
		,mba.[IsActive] 
	--	,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END 'BankCode' 
	,mba.[BankVerificationDate] 'BankAccountVerificationDate' 
	--	,ISNULL(mba.[PostalCode], '') 'ZipCode'
		,mba.[FirstName]
		,mba.[Initials]
		,mba.[LastName]
		,mba.[Title]
		,mba.[IsIdentifierLinkedAtBank]
		,mba.[IsSharedFundingAccount]
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'

FROM   [dbo].[masterbankaccount] mba WITH (nolock)
      INNER JOIN [dbo].[linkmasterbankaccount] lmba WITH (nolock)              ON lmba.[mastersupplieridentificationid] = @MasterSupplierIdentificationID AND lmba.[masterbankaccountid] = mba.[masterbankaccountid]
      INNER JOIN [dbo].[mdbankaccounttype] mdbat WITH (nolock)              ON mdbat.[bankaccounttypeid] = mba.[bankaccounttypeid]
      INNER JOIN mdbankverificationstatus mdbavs WITH (nolock)              ON mdbavs.bankverificationstatusid =                 mba.bankverificationstatusid
      LEFT JOIN mdbanks mdbs WITH (nolock)             ON mdbs.bankid = mba.bankid
WHERE   MBA.bankverificationstatusid = 4      AND mba.isforeignbankaccount = 0
UNION
SELECT CASE
        WHEN mba.ispreferredaccount = 0 THEN 'false'
        WHEN mba.ispreferredaccount = 1 THEN 'true'
      END                     AS IsPreferredAccount,
      mba.masterbankaccountid [BankAccountID],
      mba.[accountholder],
      mdbat.[code]            [BankAccountTypeCode],
      mdbat.[name]            [BankAccountTypeName],
      mba.[bankname],
      ''                      AS BankCode,
      mba.[branchname],
      mba.[branchnumber],
      mba.[accountnumber],
      CASE
        WHEN mba.isforeignbankaccount = 0 THEN 'false'
        WHEN mba.isforeignbankaccount = 1 THEN 'true'
      END                     AS IsForeignBankAccount,
      mdbavs.code             AS BankAccountStatusCode,
      mdbavs.NAME             AS BankAccountStatusName 
      ,
      mba.addressline1,
      mba.addressline2,
      mbmdc.code              AS CountryCode,
      mbmdc.NAME              AS CountryName,
      mba.postalcode          AS ZipCode,
      mba.createddate,
      mba.editdate


	  
	

		,mba.[MasterBankAccountID]
		,mba.[AccountHolder] 
		,mba.[BankName]
		--,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END AS BankCode
		,mba.[BranchName]
		,mba.[BranchNumber]
		,mba.[AccountNumber]
	--	,mdbavs.[Code] [BankAccountStatusCode]
	--	,mdbavs.[Name] [BankAccountStatusName]
	--	,mba.[IsForeignBankAccount]
	--	,'' as  CountryCode --ISNULL(F.[Code], '') [CountryCode]
	--	,'' as CountryName --ISNULL(F.[Name], '') [CountryName]
--		,ISNULL(mba.[AddressLine1], '') [AddressLine1]
--		,ISNULL(mba.[AddressLine2], '') [AddressLine2]
		,ISNULL(mba.[PostalCode], '') [PostalCode] 
	--	,[IsPreferredAccount]
	--	,mba.[MasterBankAccountID]'BankAccountID'
		,mba.[IsPreferredAccount]'IsPreferred'
		,mba.[IsActive] 
	--	,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END 'BankCode' 
	,mba.[BankVerificationDate] 'BankAccountVerificationDate' 
	--	,ISNULL(mba.[PostalCode], '') 'ZipCode'
		,mba.[FirstName]
		,mba.[Initials]
		,mba.[LastName]
		,mba.[Title]
		,mba.[IsIdentifierLinkedAtBank]
		,mba.[IsSharedFundingAccount]
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'


FROM   [dbo].[masterbankaccount] mba WITH (nolock)
      INNER JOIN [dbo].[linkmasterbankaccount] lmba WITH (nolock)              ON lmba.[mastersupplieridentificationid] = @MasterSupplierIdentificationID AND lmba.[masterbankaccountid] = mba.[masterbankaccountid]
      INNER JOIN [dbo].[mdbankaccounttype] mdbat WITH (nolock)              ON mdbat.[bankaccounttypeid] = mba.[bankaccounttypeid]
      INNER JOIN mdbankverificationstatus mdbavs WITH (nolock)              ON mdbavs.bankverificationstatusid =                 mba.bankverificationstatusid
      LEFT JOIN mdcountry mbmdc WITH (nolock)             ON mbmdc.countryid = mba.countryid
WHERE   mba.isforeignbankaccount = 1
UNION
SELECT CASE
        WHEN mba.ispreferredaccount = 0 THEN 'false'
        WHEN mba.ispreferredaccount = 1 THEN 'true'
      END                     AS IsPreferredAccount,
      mba.masterbankaccountid [BankAccountID],
      NULL                    AS [AccountHolder],
      NULL                    AS [BankAccountTypeCode],
      NULL                    AS [BankAccountTypeName],
      NULL                    AS [BankName],
      NULL                    AS BankCode,
      NULL                    AS [BranchName],
      NULL                    AS [BranchNumber],
      NULL                    AS [AccountNumber],
      NULL                    AS IsForeignBankAccount,
      mdbavs.code             AS BankAccountStatusCode,
      mdbavs.NAME             AS BankAccountStatusName 
      ,
      NULL                    AS AddressLine1,
      NULL                    AS AddressLine2,
      NULL                    AS CountryCode,
      NULL                    AS CountryName,
      NULL                    AS ZipCode,
      NULL                    AS CreatedDate,
      NULL                    AS EditDate


	  
		

		,mba.[MasterBankAccountID]
		,mba.[AccountHolder] 
		,mba.[BankName]
		--,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END AS BankCode
		,mba.[BranchName]
		,mba.[BranchNumber]
		,mba.[AccountNumber]
	--	,mdbavs.[Code] [BankAccountStatusCode]
	--	,mdbavs.[Name] [BankAccountStatusName]
	--	,mba.[IsForeignBankAccount]
	--	,'' as  CountryCode --ISNULL(F.[Code], '') [CountryCode]
	--	,'' as CountryName --ISNULL(F.[Name], '') [CountryName]
--		,ISNULL(mba.[AddressLine1], '') [AddressLine1]
--		,ISNULL(mba.[AddressLine2], '') [AddressLine2]
		,ISNULL(mba.[PostalCode], '') [PostalCode] 
	--	,[IsPreferredAccount]
	--	,mba.[MasterBankAccountID]'BankAccountID'
		,mba.[IsPreferredAccount]'IsPreferred'
		,mba.[IsActive] 
	--	,CASE WHEN mba.[IsForeignBankAccount] = 1 THEN ISNULL(NULL, '') ELSE mdbs.Code END 'BankCode' 
	,mba.[BankVerificationDate] 'BankAccountVerificationDate' 
	--	,ISNULL(mba.[PostalCode], '') 'ZipCode'
		,mba.[FirstName]
		,mba.[Initials]
		,mba.[LastName]
		,mba.[Title]
		,mba.[IsIdentifierLinkedAtBank]
		,mba.[IsSharedFundingAccount]
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'


FROM   [dbo].[masterbankaccount] mba WITH (nolock)
      INNER JOIN [dbo].[linkmasterbankaccount] lmba WITH (nolock)              ON lmba.[mastersupplieridentificationid] = @MasterSupplierIdentificationID AND lmba.[masterbankaccountid] = mba.[masterbankaccountid]
      INNER JOIN [dbo].[mdbankaccounttype] mdbat WITH (nolock)              ON mdbat.[bankaccounttypeid] = mba.[bankaccounttypeid]
      LEFT JOIN mdbankverificationstatus mdbavs WITH (nolock)             ON mdbavs.bankverificationstatusid =                mba.bankverificationstatusid
WHERE   mba.isforeignbankaccount = 0      AND MBA.bankverificationstatusid <> 4
END
GO
