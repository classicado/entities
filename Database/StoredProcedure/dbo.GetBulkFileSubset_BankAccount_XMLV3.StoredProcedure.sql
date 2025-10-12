USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_BankAccount_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_BankAccount_XMLV3 'MAAA0000516'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_BankAccount_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  
      
					(SELECT
					-- VERIFIED ACCOUNTS NOT FOREIGN
                     (SELECT 
                           mba.MasterBankAccountID [BankAccountID] -- v2 2017-01-14
						   ,Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount-----New 20160419
						   ,Case when mba.IsActive = 0 then 'false' when mba.IsActive = 1 then 'true' end as IsActive  -- v2 2017-01-14
						   ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount -- v2 2017-01-14
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           --,mdbat.[Name] [BankAccountTypeName] -- v2 2017-01-14
                           ,mba.[BankName]
                           ,mdbs.Code AS BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,mdbavs.code AS BankAccountStatusCode
						   ,mba.BankVerificationDate [BankAccountVerificationDate] -- v2 2017-01-14
                           --,mdbavs.Name AS BankAccountStatusName -- v2 2017-01-14
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           --,NULL AS CountryName  -- v2 2017-01-14
                           ,NULL AS ZipCode
						   ,mba.FirstName -- v2 2017-01-14
						   ,mba.Initials -- v2 2017-01-14
						   ,mba.LastName -- v2 2017-01-14
                           ,mba.Title -- v2 2017-01-14
						   ,Case when mba.IsIdentifierLinkedAtBank = 0 then 'false' when mba.IsIdentifierLinkedAtBank = 1 then 'true' end as IsIdentifierLinkedAtBank -- v2 2017-01-14
						   ,Case when mba.IsSharedFundingAccount = 0 then 'false' when mba.IsSharedFundingAccount = 1 then 'true' end as IsSharedFundingAccount-----New 20160419
						   ,
								-- v2 2017-01-14
								(
									SELECT distinct lbc.MasterContactID as FundingContactID	
										,Case when lbc.ReceiveFundingPartnerOTP = 0 then 'false' when lbc.ReceiveFundingPartnerOTP = 1 then 'true' end as ReceiveFundingPartnerOTP
									 FROM LinkMasterBankAccountContacts lbc
									 WHERE lbc.MasterBankAccountID=mba.MasterBankAccountID
									FOR XML PATH(''), ROOT ('FundingContact'), ELEMENTS XSINIL, type 
								  ) as FundingContacts
							
							,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
                           ,mba.CreatedDate
                           ,mba.EditDate
                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                      LEFT JOIN MDBanks mdbs  WITH (NOLOCK) ON mdbs.BankID =mba.BankID
					  --LEFT JOIN MasterIndustryClassification MI ON MI.MasterSupplierIdentificationID=MBA.MasterBankAccountID
					 WHERE   MBA.BankVerificationStatusID = 4
                           AND mba.IsForeignBankAccount = 0
                            
					FOR XML PATH('BankAccount'),  ELEMENTS XSINIL, TYPE
					)
					,
					(
					-- FOREIGN ACCOUNTS
                     SELECT 
                           mba.MasterBankAccountID [BankAccountID] -- v2 2017-01-14
						   ,Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
						   ,Case when mba.IsActive = 0 then 'false' when mba.IsActive = 1 then 'true' end as IsActive  -- v2 2017-01-14
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount -- v2 2017-01-14
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           --,mdbat.[Name] [BankAccountTypeName] -- v2 2017-01-14
                           ,mba.[BankName]
                           ,'' as BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,mdbavs.code AS BankAccountStatusCode
						   ,mba.BankVerificationDate [BankAccountVerificationDate] -- v2 2017-01-14
                           --,mdbavs.Name AS BankAccountStatusName -- v2 2017-01-14
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,mba.AddressLine1    
                           ,mba.AddressLine2    
                           ,mbmdc.code AS CountryCode
                           --,mbmdc.Name AS CountryName -- v2 2017-01-14
                           ,mba.PostalCode as ZipCode
						   ,mba.FirstName -- v2 2017-01-14
						   ,mba.Initials -- v2 2017-01-14
						   ,mba.LastName -- v2 2017-01-14
                           ,mba.Title -- v2 2017-01-14
						   ,Case when mba.IsIdentifierLinkedAtBank = 0 then 'false' when mba.IsIdentifierLinkedAtBank = 1 then 'true' end as IsIdentifierLinkedAtBank -- v2 2017-01-14
						   ,Case when mba.IsSharedFundingAccount = 0 then 'false' when mba.IsSharedFundingAccount = 1 then 'true' end as IsSharedFundingAccount-----New 20160419
						   ,
								-- v2 2017-01-14
								(
									SELECT distinct lbc.MasterContactID as FundingContactID	
										,Case when lbc.ReceiveFundingPartnerOTP = 0 then 'false' when lbc.ReceiveFundingPartnerOTP = 1 then 'true' end as ReceiveFundingPartnerOTP
									 FROM LinkMasterBankAccountContacts lbc
									 WHERE lbc.MasterBankAccountID=mba.MasterBankAccountID
									FOR XML PATH(''), ROOT ('FundingContact'), ELEMENTS XSINIL, type 
								  ) as FundingContacts
							
							,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
						   ,mba.CreatedDate
                           ,mba.EditDate
                     FROM [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                     LEFT JOIN   MDCountry mbmdc  WITH (NOLOCK) ON mbmdc.CountryID = mba.CountryID
					  
                     WHERE   mba.IsForeignBankAccount = 1
                            
						FOR XML PATH('BankAccount'),  ELEMENTS XSINIL, TYPE
						)
						,
						(
                     --NOT VERIFIED NOT FOREIGN
                     SELECT 
                           mba.MasterBankAccountID [BankAccountID] -- v2 2017-01-14
						   ,Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
						   ,Case when mba.IsActive = 0 then 'false' when mba.IsActive = 1 then 'true' end as IsActive  -- v2 2017-01-14
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount -- v2 2017-01-14
                           ,NULL AS [AccountHolder]
                           ,NULL AS  [BankAccountTypeCode]
                           --,NULL AS  [BankAccountTypeName] -- v2 2017-01-14
                           ,NULL AS [BankName]
                           ,NULL AS  BankCode
                           ,NULL AS [BranchName]
                           ,NULL AS [BranchNumber]
                           ,NULL AS [AccountNumber]
                           ,mdbavs.Code as BankAccountStatusCode
						   ,mba.BankVerificationDate [BankAccountVerificationDate] -- v2 2017-01-14
                           --,mdbavs.name as BankAccountStatusName -- v2 2017-01-14
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           --,NULL AS CountryName  -- v2 2017-01-14
                           ,NULL AS ZipCode
						   ,NULL AS FirstName -- v2 2017-01-14
						   ,NULL AS Initials -- v2 2017-01-14
						   ,NULL AS LastName -- v2 2017-01-14
                           ,NULL AS Title -- v2 2017-01-14
						   ,NULL AS IsIdentifierLinkedAtBank -- v2 2017-01-14
						   ,NULL AS IsSharedFundingAccount-----New 20160419
						   ,
								-- v2 2017-01-14
								(
									SELECT distinct lbc.MasterContactID as FundingContactID	
										,Case when lbc.ReceiveFundingPartnerOTP = 0 then 'false' when lbc.ReceiveFundingPartnerOTP = 1 then 'true' end as ReceiveFundingPartnerOTP
									 FROM LinkMasterBankAccountContacts lbc
									 WHERE lbc.MasterBankAccountID=mba.MasterBankAccountID
									FOR XML PATH(''), ROOT ('FundingContact'), ELEMENTS XSINIL, type 
								  ) as FundingContacts
							
							,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
							,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
                           ,mba.CreatedDate
                           ,mba.EditDate
                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     LEFT JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
					 WHERE   mba.IsForeignBankAccount = 0
                           AND MBA.BankVerificationStatusID <> 4
                             
                     FOR XML PATH('BankAccount'),  ELEMENTS XSINIL, TYPE
              )
			  FOR XML PATH('BankAccounts'),  ELEMENTS XSINIL, TYPE)

 ) as COL_XML
 
END

GO
