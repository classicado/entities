USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015
-- Description:	exec [dbo].[GetMasterSuppliersXML] '', 'Daily', '1900-01-01','1900-01-01', '1', '1', '1', '1',3250,3252,'No'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSuppliersXML]
(

              @InputSNumber varchar(15) --= ''--Set supplier number, or if '' then return all suppliers, ir suppl nr incorrect format or not exist, return nothing
              ,@InputType varchar(10) --= 'Daily'--Type of return set - full, daily, monthly
              ,@InputDailyDate as date --= null --Day of a date of which previous day suppl is returned
              ,@InputMonthlyDate as date --= null--Month of a date of which previous month suppl is returned
              ,@InputReturnContacts varchar(1) --= '1' --Set if contact should be returned
              ,@InputReturnAddresses varchar(1) --= '1'--Set if address should be returned
              ,@InputReturnBankAccounts varchar(1) --= '1'--Set if bank account should be returned
              ,@InputReturnCommodities varchar(1) --= '1' --Set if commodities should be returned
              --,@InputNumberOfSupplier int --Set nr of suppliers to be returned
              ,@Cola INT
              ,@Colb INT
			  ,@InputEnvironmentUAT varchar(10) 

)
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
                           SET transaction isolation level read uncommitted;

---------------------------------------------------------------------- DECLARE INTERAL VARS
-- Declare and initialise variables of which subsets to return
DECLARE @SNumber varchar(15) = '' -- Supplier number if specific supplier info to be returned
              ,@ReturnContacts varchar(1) = '' --Set if contact should be returned
              ,@ReturnAddresses varchar(1) = ''--Set if address should be returned
              ,@ReturnBankAccounts varchar(1) = ''--Set if bank account should be returned
              ,@ReturnCommodities varchar(1) = ''--Set if commodities should be returned
              ,@ReturnDailyDate date = null--Variable of suppliers last edited on specific day (Date)
              ,@ReturnMonthlyDate date = null--Variable of suppliers last edited on specific month (Date)
              --,@NumberOfSuppliers int
              ,@ErrorMessage NVARCHAR(4000) = 'No error.'
              ,@ErrorNumber INT = 51000
              ,@ErrorState INT = 1

----------------------------------------------------------------- CHECK INPUT VARS

--Check filetype, if wrong then throw error and return
if upper(@InputType) <> 'SINGLE' and upper(@InputType) <> 'FULL' and upper(@InputType) <> 'MONTHLY' and upper(@InputType) <> 'DAILY'
begin
       SET @ErrorMessage = 'File type input must be either ''Single'' or ''Full'' or ''Monthly'' or ''Daily''.';
    THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
       RETURN;
end

--PRINT @InputType

--If it's single type, then set supplier number, else it remains ''
if upper(@InputType) = 'SINGLE'
begin
       if @InputSNumber = '' or @InputSNumber is null
       begin
              SET @ErrorMessage = 'Supplier number cannot be empty if Type=Single.';
              THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
              RETURN;
       end
       else
       begin
              set @SNumber = @InputSNumber
       end
end

--PRINT @InputSNumber

--Check MONTHLY, then set monthly date
if upper(@InputType) = 'MONTHLY'
begin
       if @InputMonthlyDate = '' or @InputMonthlyDate is null or @InputMonthlyDate <= '1900-01-01'
       begin
              Set @InputMonthlyDate = getdate()
              SET @ReturnMonthlyDate = dateadd(Month,-1,@InputMonthlyDate);
       end
       else
       begin
              --Sets the date to the previous month
              Set @ReturnMonthlyDate = dateadd(Month,-1,@InputMonthlyDate);
       end
end

--PRINT @InputMonthlyDate

--Check DAILY, then set daily date
if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'true')
begin
        if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01') 
       begin
              Set @InputDailyDate = getdate(); ----for  UAT
              SET @ReturnDailyDate = @InputDailyDate;
       end
	    else
       begin
              --Sets the date to the previous day
              SET @ReturnDailyDate = @InputDailyDate;
       end

END 
if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'false')
BEGIN 
       if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01')
       begin
              Set @InputDailyDate = getdate();
              SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
       end
	     else
       begin
              --Sets the date to the previous day
              SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
       end
end


--PRINT @InputMonthlyDate
--Check contacts bool
if @InputReturnContacts = '' or @InputReturnContacts = '1' set @ReturnContacts = @InputReturnContacts
else
begin
       SET @ErrorMessage = 'Contacts parameter in unexpected format.';
    THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
       RETURN;
end

--Check address bool
if @InputReturnAddresses = '' or @InputReturnAddresses = '1' set @ReturnAddresses = @InputReturnAddresses
else
begin
       SET @ErrorMessage = 'Address parameter in unexpected format.';
    THROW @ErrorNumber, @ErrorMessage, @ErrorState;
       RETURN;
end

--Check bank accounts bool
if @InputReturnBankAccounts = '' or @InputReturnBankAccounts = '1' set @ReturnBankAccounts = @InputReturnBankAccounts
else
begin
       SET @ErrorMessage = 'Bank account parameter in unexpected format.';
    THROW @ErrorNumber, @ErrorMessage, @ErrorState;
       RETURN;
end

--Check commodity bool
if @InputReturnCommodities = '' or @InputReturnCommodities = '1' set @ReturnCommodities = @InputReturnCommodities
else
begin
       SET @ErrorMessage = 'Commodity parameter in unexpected format.';
    THROW @ErrorNumber, @ErrorMessage, @ErrorState;
       RETURN;
end


--Set nr of suppliers to be returned
--Set @NumberOfSuppliers = @InputNumberOfSupplier

---------------------------------------------------------------------

--Rather get the ID than using the supplier number
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SNumber);


--------------------------
--CREATE TABLE [dbo].[XMLSupplier](
--	[InputType] varchar(10),
--	[sXML] [xml] NULL
--) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
---------------------------------------------------------------------
-- Select header, then SI, then Contacs, Addresses, Bank accounts, commodities and locations


IF            (@Cola=1 and @Colb = 0)
BEGIN 
--PRINT '@Cola=0 and @Colb = 0'
--PRINT @ReturnMonthlyDate



Select (

--File header info
SELECT
       GETDATE() [Header/DateTimeCreated]
       ,@InputType [Header/FileType]
       ,@ReturnMonthlyDate [Header/MonthlyDate]
       ,@ReturnDailyDate [Header/DailyDate]
       ,'CSD' [Header/SupplierSourceSystem]
       ,Count(*) [Header/SupplierCount]
       ,(
       -- Get main Supplier Identification information
       SELECT 
              msi.[SupplierNumber] [SupplierIdentification/SupplierNumber]
              ,msi.[SupplierRegistrationSecurityNumber] [SupplierIdentification/UniqueRegistrationReferenceNumber]
              ,CASE WHEN msi.[IsActive]= 0 THEN 'false' WHEN msi.[IsActive]= 1 THEN 'true' END AS  [SupplierIdentification/IsActive]
              ,msi.[SupplierInactiveReason] [SupplierIdentification/SupplierInactiveReason]
              ,msi.[SupplierInactiveDate] [SupplierIdentification/SupplierInactiveDate]
              ,CASE WHEN msi.[IsAssociated]= 0 THEN 'false' WHEN msi.[IsAssociated]= 1 THEN 'true' END AS [SupplierIdentification/IsAssociated]
              ,mdsc.[Code] [SupplierIdentification/SupplierTypeCode]
              ,mdsc.[Name] [SupplierIdentification/SupplierTypeName]
              ,mdssc.[Code] [SupplierIdentification/SupplierSubTypeCode]
              ,mdssc.[Name] [SupplierIdentification/SupplierSubTypeName]
              ,mdgt.[Code] [SupplierIdentification/GovernmentTypeCode]
              ,mdgt.[Name] [SupplierIdentification/GovernmentTypeName]
              ,MasterICSub.Code [SupplierIdentification/IndustryClassificationCode]
              ,MasterICSub.name [SupplierIdentification/IndustryClassificationName]
              ,mdc.[Code] [SupplierIdentification/CountryOfOriginCode]
              ,mdc.[Name] [SupplierIdentification/CountryOfOriginName]
              ,ms.[LegalName] [SupplierIdentification/LegalName]
              ,ms.[TradingName] [SupplierIdentification/TradingName]
              ,mdit.[Code] [SupplierIdentification/IDTypeCode]
              ,mdit.[Name] [SupplierIdentification/IDTypeName]
              ,ms.[SAIDNumber] [SupplierIdentification/SAIDNumber]
              ,ms.[ForeignIDNumber] [SupplierIdentification/ForeignIDNumber]
              ,ms.[ForeignPassportNumber] [SupplierIdentification/ForeignPassportNumber]
              ,ms.[WorkPermitNumber] [SupplierIdentification/WorkPermitNumber]
              ,ms.[SACompanyNumber] [SupplierIdentification/SACompanyNumber]
              ,ms.[RegistrationDate] [SupplierIdentification/RegistrationDate]
              ,ms.[ForeignCompanyRegistrationNumber] [SupplierIdentification/ForeignCompanyRegistrationNumber]
              ,ms.[SATrustRegistrationNumber] [SupplierIdentification/SATrustRegistrationNumber]
              ,ms.ForeignTrustRegistrationNumber  [SupplierIdentification/ForeignTrustRegistrationNumber]
              ,ms.[DateOperationsStarted]  [SupplierIdentification/DateOperationsStarted]
              ,Case when msi.HaveBankAccount = 1 then 'true'  when msi.HaveBankAccount = 0 then 'false' end  [SupplierIdentification/HaveBankAccount]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN '0'  ELSE mdbs.Code END [SupplierIdentification/BusinessStatusCode]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN  'No Status' ELSE mdbs.Name  END [SupplierIdentification/BusinessStatusName]
              ,ms.LastValidationDate  [SupplierIdentification/BusinessStatusLastVerificationDate]
              ,msi.[CreatedDate] [SupplierIdentification/CreatedDate]
              ,msi.[EditDate] [SupplierIdentification/EditDate]
			  --fix
              ,(SELECT   mdsf.name AS [SupplierFlagType] 
                                  ,mdsf.[description] AS [SupplierFlagDescription] 
                                  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
                                  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
								  ,(
									select (
											SELECT SUBSTRING((
												select 
												'; ' + msfd.Department AS [text()] 
												from MasterGovEmployeeDepartment msfd
												where 
													msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																FOR XML PATH(''))
																, 3, 8000)
											)
									FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

									)
                     FROM MasterSupplierFlag msf
                     INNER JOIN  MDSubset  mdssf
                     ON msf.SubsetID = mdssf.SubsetID
                     AND msf.SubsetID = 1
                     INNER JOIN LinkMasterSupplierSupplierFlag lmssf
                     ON lmssf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                     AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                     INNER JOIN MDSupplierFlag mdsf
                     ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
                     
                FOR XML PATH('SupplierFlag'), ROOT ('SupplierFlags'), ELEMENTS XSINIL, type
              )
              ,(
					SELECT
                         mc.MasterContactID [ContactID]
                        ,Mastermc.code [ContactTypeCode]
                        ,Mastermc.name [ContactTypeName]
                        ,CASE WHEN mc.[IsPreferred]= 1 THEN 'true'  WHEN mc.[IsPreferred]= 0 THEN 'false' END AS [IsPreferred]
                        ,mc.[Name]
                        ,mc.[Surname]
                        ,mdit.[Code] [IdentificationTypeCode]
                        ,mdit.[Name] [IdentificationTypeName]
                        ,mc.[SAIDNumber]
                        ,mc.[ForeignIDNumber]
                        ,mc.[ForeignPassportNumber]
                        ,mc.[WorkPermit] as [WorkPermitNumber]
                       --,CASE WHEN mc.[IsActive]= 0 THEN 'false' WHEN mc.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                        ,CASE WHEN mc.[PreferCellphone]= 1 THEN 'true' WHEN mc.[PreferCellphone]= 0 THEN 'false' END AS [PreferCellphone]
                        ,CASE WHEN mc.[PreferEmail]= 1 THEN 'true' WHEN mc.[PreferEmail]= 0 THEN 'false' END AS [PreferEmail]
                        ,CASE WHEN mc.[PreferFax]= 1 THEN 'true' WHEN mc.[PreferFax]= 0 THEN 'false' END AS [PreferFax]
                        ,CASE WHEN mc.[PreferPostal]= 1 THEN 'true' WHEN mc.[PreferPostal]= 0 THEN 'false' END AS [PreferPostal]
                        ,CASE WHEN mc.[PreferSMS]= 1 THEN 'true'  WHEN mc.[PreferSMS]= 0 THEN 'false' END AS [PreferSMS]
                        ,CASE WHEN mc.[PreferTelephone]= 1 THEN 'true' WHEN mc.[PreferTelephone]= 0 THEN 'false' END AS [PreferTelephone]
                        ,mc.[EmailAddress]
                        ,mc.[CellphoneNumber]
                        ,mc.[FaxNumber]
                        ,mc.[TelephoneNumber]
                        ,CASE WHEN mc.[CSDUser]= 1 THEN 'true' WHEN mc.[CSDUser]= 0 THEN 'false' END AS [CSDUser]
                        ,CASE WHEN mc.[IsActive]= 1 THEN 'true' WHEN mc.[IsActive]= 0 THEN 'false' END AS [IsActive]
                                             ,mc.CreatedDate
                                            ,mc.[EditDate]

                     FROM
                           [dbo].[MasterContact] mc WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                                                                       AND lmsc.[MasterContactID] = mc.[MasterContactID]
                     INNER JOIN [dbo].[MDIDType] mdit ON mdit.[IDTypeID] = mc.[IDTypeID]
                                  OUTER APPLY
                           (
                                  select top 1 mdct.Name, mdct.Code from LinkMasterContactType lct
                                                         inner join MDContactType mdct on mdct.ContactTypeID=lct.ContactTypeID
                                                         where lct.MasterContactID=mc.MasterContactID
                                                         order by mdct.Code desc
                           ) Mastermc

                     WHERE 
                           '1' = @ReturnContacts-- OR @ReturnContacts is NULL -- Returns contacts if set @ReturnCommodities
						   AND MC.IsPrivate=0 -- v2 2018-03-26
                     FOR XML PATH('Contact'), ROOT ('Contacts'),  ELEMENTS XSINIL, type
              )
              -- Get addresses as subquery through link table and master data for business codes
              ,(
                     SELECT
                        ma.MasterAddressID [AddressID]
                        ,CASE WHEN ma.[IsPreferred]=1 THEN 'true' WHEN ma.[IsPreferred]= 0  THEN 'false' END AS [IsPreferred]
                       --,CASE WHEN ma.[IsActive]= 0 THEN 'false' WHEN ma.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                        ,mdat.[Code] [AddressTypeCode]
                        ,mdat.[Name] [AddressTypeName]
                        ,ma.[AddressLine1]
                        ,ma.[AddressLine2]
                        ,mdc.[Code] [CountryCode]
                        ,mdc.[Name] [CountryName]
                        ,mdp.[Code] [ProvinceCode]
                        ,mdp.[Name] [ProvinceName]
                        ,mdd.[Code] [DistrictCode]
                        ,mdd.[Name] [DistrictName]
                        ,mdm.[Code] [MunicipalityCode]
                        ,mdm.[Name] [MunicipalityName]
                        ,mdcy.[Code] [CityCode]
                        ,mdcy.[Name] [CityName]
                        ,mds.[Code] [SuburbCode]
                        ,mds.[Name] [SuburbName]
                        --,mdw.[Code] [WardCode]
                        ,mdw.[WardCode] [WardCode]
                        ,mdw.[Code] [WardName]
                        ,Case when ma.countryid = 249 
                        then Right('0000'+ cast(ma.[PostalCode] as varchar(4)),4) 
                        else  NULL END AS   [PostalCode] 
                        ,CASE WHEN ma.[SameAsPostal] = 1 THEN 'true' WHEN ma.[SameAsPostal]= 0 THEN 'false' END AS [IsPostalAddress] 
                        ,CASE WHEN ma.[SameAsDelivery] =1 THEN 'true'  WHEN ma.[SameAsDelivery]= 0 THEN 'false' END AS [IsDeliveryAddress]
                        ,CASE WHEN ma.[SameAsPhysical] = 1 THEN 'true' WHEN ma.[SameAsPhysical] = 0 THEN 'false' END AS [IsPhysicalAddress]
                        ,CASE WHEN ma.[SameAsPayment]= 1 THEN 'true' WHEN ma.[SameAsPayment]= 0 THEN 'false' END AS [IsPaymentAddress]
                        ,ma.CreatedDate
                            , ma.[EditDate] 
                     FROM
                           [dbo].[MasterAddress] ma WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierAddress] lmsa ON lmsa.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                                                                                                         AND lmsa.[MasterAddressID] = ma.[MasterAddressID]
                     INNER JOIN [dbo].[MDAddressType] mdat ON mdat.[AddressTypeID] = ma.[AddressTypeID]
                     INNER JOIN [dbo].[MDCountry] mdc ON mdc.[CountryID] = ma.[CountryID]
                     LEFT JOIN [dbo].[MDProvince] mdp ON mdp.[ProvinceID] = ma.[ProvinceID]
                     LEFT JOIN [dbo].[MDDistrict] mdd ON mdd.[DistrictID] = ma.[DistrictID]
                     LEFT JOIN [dbo].[MDMunicipality] mdm ON mdm.[MunicipalityID] = ma.[MunicipalityID]
                     LEFT JOIN [dbo].[MDCity] mdcy ON mdcy.[CityID] = ma.[CityID]
                     LEFT JOIN [dbo].[MDSuburb] mds ON mds.[SuburbID] = ma.[SuburbID]
                     LEFT JOIN [dbo].[MDWard] mdw ON mdw.[WardID] = ma.[WardID]
                     WHERE 
                           '1' = @ReturnAddresses OR @ReturnAddresses IS NULL -- Returns address if set
                     FOR XML PATH('Address'), ROOT ('Addresses'),  ELEMENTS XSINIL, TYPE
              )

              -- Get bank accounts as subquery through link table and master data for business codes
              ,(
                     SELECT A.* FROM 
                     (SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           ,mdbat.[Name] [BankAccountTypeName]
                           ,mba.[BankName]
                           ,mdbs.Code AS BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount
                           ,mdbavs.code AS BankAccountStatusCode
                           ,mdbavs.Name AS BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           ,NULL AS CountryName 
                           ,NULL AS ZipCode
                           ,mba.CreatedDate
                           ,mba.EditDate

                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                      LEFT JOIN MDBanks mdbs  WITH (NOLOCK) ON mdbs.BankID =mba.BankID
					 WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND MBA.BankVerificationStatusID = 4
                           AND mba.IsForeignBankAccount = 0
                     UNION 
                     SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           ,mdbat.[Name] [BankAccountTypeName]
                           ,mba.[BankName]
                           ,'' as BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount
                           ,mdbavs.code AS BankAccountStatusCode
                           ,mdbavs.Name AS BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,mba.AddressLine1    
                           ,mba.AddressLine2    
                           ,mbmdc.code AS CountryCode
                           ,mbmdc.Name AS CountryName
                           ,mba.PostalCode as ZipCode
                           ,mba.CreatedDate
                         ,mba.EditDate

                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                     LEFT JOIN   MDCountry mbmdc  WITH (NOLOCK) ON mbmdc.CountryID = mba.CountryID
                     WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND mba.IsForeignBankAccount = 1

                     UNION
                     SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,NULL AS [AccountHolder]
                           ,NULL AS  [BankAccountTypeCode]
                           ,NULL AS  [BankAccountTypeName]
                           ,NULL AS  [BankName]
                           ,NULL AS   BankCode
                           ,NULL AS [BranchName]
                           ,NULL AS [BranchNumber]
                           ,NULL AS [AccountNumber]
                           ,NULL AS IsForeignBankAccount
                           ,mdbavs.Code as BankAccountStatusCode
                           ,mdbavs.name as BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           ,NULL AS CountryName 
                           ,NULL AS ZipCode
                           ,NULL AS CreatedDate
                           ,NULL AS EditDate

                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     LEFT JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                     WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND mba.IsForeignBankAccount = 0
                           AND MBA.BankVerificationStatusID <> 4) A
                     FOR XML PATH('BankAccount'), ROOT ('BankAccounts'), ELEMENTS XSINIL, TYPE
              )
              ,(
                                         SELECT top 1
                      MasterTaxSub.[IncomeTaxNumber]
                     ,CASE WHEN MasterTaxSub.[IsRegistered] = 1 THEN 'true' WHEN MasterTaxSub.[IsRegistered] = 0 THEN 'false'END AS [IsRegistered]
                     ,MasterTaxSub.[LastValidationDate] AS [LastVerificationDate]
                     ,MasterTaxSub.[PAYENumber]
                     ,MasterTaxSub.[TaxClearanceCertificateExpiryDate]
                     ,MasterTaxSub.[VATNumber]
                     ,CASE WHEN MasterTaxSub.[IsValidCertificate]= 1 THEN 'true' WHEN MasterTaxSub.[IsValidCertificate]= 0 THEN 'false' END AS [IsValidCertificate]
                     ,MasterTaxSub.[ValidationResponse]
                     ,MasterTaxSub.CreatedDate
                     ,MasterTaxSub.EditDate

                     FROM
                           [dbo].[MasterTax] mt WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierTax] lmt WITH (NOLOCK) 
					 ON lmt.MasterSupplierID = msi.[MasterSupplierIdentificationID]
                     AND lmt.MasterTaxID = mt.MasterTaxID
					  outer apply
											   (
													  select top 1 mt.* from LinkMasterSupplierTax lmst
													  inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
													  where lmst.MasterSupplierID=msi.MasterSupplierIdentificationID
													  order by mt.EditDate desc
											   ) MasterTaxSub
                     FOR XML PATH('SupplierDetailsTax'),  ELEMENTS XSINIL, TYPE
              )

              ,(
                     SELECT
                           mo.MasterOwnershipID [DirectorID]
                           ,mo.[Name]
                           ,mo.[Surname]
                           ,mo.[AppointmentDate]
                           ,CASE WHEN mo.[IsActive]= 1 THEN 'true' WHEN mo.[IsActive] = 0 THEN 'false' END AS [IsActive]
                           ,mdco.Code  as CountryTypeCode
                           ,mdco.Name as  [CountryTypeName]
                           ,mddt.Code  as IDTypeCode
                           ,mddt.Name as  [IDTypeName]
                           ,mds.code as DirectorStatusTypeCode
                           ,mds.Name  [DirectorStatusTypeName]
                           ,mo.[SAIDNumber]
                           ,mo.[ForeignIDNumber]
                           ,mo.[ForeignPassportNumber]
                           ,mo.[WorkPermitNumber]
                           ,mo.LastValidationDate  [LastVerificationDate]
						   --fix
                           ,(select mdtp.Code as DirectorTypeCode ,mdtp.Name as DirectorTypeName from MasterOwnershipDirectorType mosdt 
                                                INNER JOIN  [dbo].[MDDirectorType] mdtp
                                                ON mosdt.DirectorTypeID = mdtp.DirectorTypeID
                                                where mosdt.MasterOwnershipID = mo.MasterOwnershipID
                                                FOR XML PATH('DirectorType'), ROOT ('DirectorTypes'), ELEMENTS XSINIL, type) -----new
                           ,
								  (SELECT   mdsf.name AS [SupplierFlagType] 
													  ,mdsf.[description] AS [SupplierFlagDescription] 
													  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
													  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
													  ,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + msfd.Department AS [text()] 
																	from MasterGovEmployeeDepartment msfd
																	where 
																		msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=1
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type
														)
														,(
														select (
																
																	select 
																	'' AS [text()] 
																	
																)
														WHERE MDSF.SupplierFlagID=2 
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
														,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + mdsfd.EventCode + ': ' + msfdet.Value AS [text()] 
																	from MasterSupplierFlagDetail msfdet
																	inner join MDSupplierFlagDetail mdsfd on mdsfd.SupplierFlagDetailID=msfdet.SupplierFlagDetailID
																	where 
																		msfdet.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=3 
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)

                           FROM  MasterSupplierFlag msf
                           INNER JOIN  MDSubset  mdssf
                           ON msf.SubsetID = mdssf.SubsetID
                           AND msf.SubsetID = 6    --SUBSET Directors
                           INNER JOIN LinkMasterSupplierSupplierFlag lmssf
                           ON lmssf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                           AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                           INNER JOIN LinkMasterSupplierOwnership lmso ON lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
                           INNER JOIN MasterOwnership mob ON lmso.MasterOwnershipID = mob.MasterOwnershipID
                           AND msf.MasterSubsetID = mob.MasterOwnershipID   ---- for directors
                           AND mob.MasterOwnershipID  = mo.MasterOwnershipID
                           INNER JOIN MDSupplierFlag mdsf
                           ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
                           FOR XML PATH('DirectorFlag'), ROOT ('DirectorFlags'), ELEMENTS XSINIL, type
                           )
                           ,mo.CreatedDate
                           ,mo.[EditDate]
                     FROM [dbo].[MasterOwnership] mo
                     INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) 
                     ON  lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                     AND lmsc.[MasterOwnershipID] = mo.[MasterOwnershipID]
                     INNER JOIN [dbo].[MDDirectorStatus] mds
                     ON mo.[DirectorStatusID] = mds.DirectorStatusID
                     INNER JOIN [dbo].[MDCountry] mdco
                     ON mo.CountryID =mdco.CountryID
                     INNER JOIN [dbo].[MDIDType] mddt
                     ON mo.IDTypeID = mddt.IDTypeID
                     FOR XML PATH('Director'), ROOT ('Directors'),  ELEMENTS XSINIL, type
                 )

              ,(
                SELECT 
                                         msaso.MasterAssociationID  AS AssociationID,
                                         msird.SupplierNumber as SupplierNumberRequestor,
                                         msirr.SupplierNumber as  SupplierNumberRequested,
                                         mdaso.Code AS AssociationTypeCode,
                                         mdaso.Name AS AssociationTypeName,
                                         mdasost.Code AS AssociationStatusTypeCode,
                                         mdasost.Name AS AssociationStatusTypeName,
                                         msaso.CreatedDate,
                                         msaso.EditDate

                           from MasterSupplierAssociation msaso   WITH (NOLOCK)
                           INNER JOIN  MDAssociation mdaso   WITH (NOLOCK)on mdaso.AssociationID = msaso.AssociationTypeID
                           INNER JOIN  MDAssociationStatus mdasost   WITH (NOLOCK) on mdasost.AssociationStatusID = msaso.AssociationStatusID
                           INNER JOIN MasterSupplierIdentification msirr   WITH (NOLOCK)
                           on msirr.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequested
                           INNER JOIN MasterSupplierIdentification msird   WITH (NOLOCK)
                           on msird.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequestor
                           AND (msaso.MasterSupplierIdentificationIDRequested=msi.MasterSupplierIdentificationID 
                                  or msaso.MasterSupplierIdentificationIDRequestor =msi.MasterSupplierIdentificationID)
                                         FOR XML PATH('SupplierAssociation'), ROOT ('SupplierAssociations'),  ELEMENTS XSINIL, type

              )

              --Get commodity group
              ,(select * FROM 
                     (SELECT
                           SupplierCommodity.MasterCommodityID AS[CommodityGroupID]
                        ,SupplierCommodity.[Name]
                        ,SupplierCommodity.[Description]
                         ,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
                        ,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
                           ,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]
                       
                           --For comm group get commodity hierarchy of segm, fam, class, comm
                        ,(
                                  SELECT
                                         
                                     
                                         SupplierCommodityItem.[CommodityCode]
                                     ,SupplierCommodityItem.[CommodityName]
                                     ,SupplierCommodityItem.[ClassName]
                                         ,SupplierCommodityItem.[ClassCode]
                                     ,SupplierCommodityItem.[FamilyName]
                                         ,SupplierCommodityItem.[FamilyCode]
                                         ,SupplierCommodityItem.[SegmentName]
                                         ,SupplierCommodityItem.[SegmentCode]
                                  FROM
                                         dbo.[MasterCommodity] A WITH (NOLOCK)
                                  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                                AND B.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
                                  INNER JOIN vFTSMDCommodityXML SupplierCommodityItem WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID]
								  INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID 
									AND MDC.IsActive=1 -- v2 2018-04-26
                                  
                                  WHERE
                                         A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                  FOR XML PATH('SupplierCommodityItems'), ROOT('SupplierCommodityItems'), ELEMENTS XSINIL, TYPE
                           )
                           --For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
                           ,(
                                  SELECT
                                         SupplierCommodityLocation.[WardNumber]
                                     ,SupplierCommodityLocation.[WardCode]
                                         ,SupplierCommodityLocation.[SuburbName]
                                         ,SupplierCommodityLocation.[SuburbCode]
                                         ,SupplierCommodityLocation.[CityName]
                                         ,SupplierCommodityLocation.[CityCode]
                                         ,SupplierCommodityLocation.[MunicipalityName]
                                    ,SupplierCommodityLocation.[MunicipalityCode]
                                         ,SupplierCommodityLocation.[DistrictName]
                                     ,SupplierCommodityLocation.[DistrictCode]
                                     ,SupplierCommodityLocation.[ProvinceName]
                                  ,SupplierCommodityLocation.[ProvinceCode]

   
                                  FROM
                                         dbo.[MasterCommodity] A WITH (NOLOCK)
                                  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                                                                                                                           AND B.[MasterCommodityID] = A.[MasterCommodityID]
          --                        INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON 
								  ----C.[MasterCommodityGroupID] = MCG.[MasterCommodityGroupID] AND 
								  --C.[MasterCommodityID] = A.[MasterCommodityID] 
                                  INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID]
                                  --INNER JOIN dbo.[MDSuburb] Suburb WITH (NOLOCK) ON Suburb.[SuburbID] = Ward.[SuburbID]
                                  --INNER JOIN dbo.[MDCity] City WITH (NOLOCK) ON City.[CityID] = Suburb.[CityID]
                                  --INNER JOIN dbo.[MDMunicipality] Municipality WITH (NOLOCK) ON Municipality.[MunicipalityID] = City.[MunicipalityID]
                                  --INNER JOIN dbo.[MDDistrict] District WITH (NOLOCK) ON District.[DistrictID] = Municipality.[DistrictID]
                                  --INNER JOIN dbo.[MDProvince] Province WITH (NOLOCK) ON Province.[ProvinceID] = District.[ProvinceID]
                                  WHERE 
                                         A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                         AND A.[ProvinceWide] = 0
                                  FOR XML AUTO, ROOT('SupplierCommodityLocations'), ELEMENTS XSINIL, TYPE
                           )
                           -- Get the provinces if it is province wide
                           ,(
                                  SELECT
                                         SupplierCommodityProvince.[Name] [ProvinceName]
                                         ,SupplierCommodityProvince.[Code] [ProvinceCode]
                                  FROM
                                         dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
                                  INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
                                  INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                                                                                                           AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]
                                                                                                                           AND mc.[ProvinceWide] = 1
                                  FOR XML AUTO, ROOT('SupplierCommodityProvinces'), ELEMENTS XSINIL, TYPE
                           )
                                                ,SupplierCommodity.CreatedDate
                                                   ,SupplierCommodity.[EditDate]
                     --CommGroup node
                     FROM
                           dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
                     INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) 
                     ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                     AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                     --INNER JOIN dbo.[MasterCommodityGroup] MCG WITH (NOLOCK) ON MCG.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                     WHERE
                           '1' = @ReturnCommodities OR @ReturnCommodities IS NULL -- Returns contacts if set 
                           FOR XML AUTO, ELEMENTS XSINIL, TYPE
              ) as SupplierCommodityDetails(SupplierCommodityList)
              -- Description:      exec [dbo].[GetMasterSuppliersXMLyy] '', 'Full', '1900-01-01','1900-01-01', '1', '1', '1', '1',1,2
              FOR XML AUTO, ELEMENTS XSINIL, TYPE
              )
              
              -- Get Accreditations as subquery through link table and master data for business codes
              ,(
                     SELECT   ab.MasterAccreditationID [AccreditationID]
                                  ,ab.[Description]
                                  ,ab.RegistrationDate 
                                  ,ab.AccreditationNumber
                                  ,ab.ExpiryDate
                                  ,Case when ab.IsVerified = 1 then 'true' when ab.IsVerified = 0 then 'false' end as IsVerified
                                  ,Case when ab.IsActive = 1 then 'true' when ab.IsActive = 0 then 'false' end as IsActive
                                  ,d.Code  as StatusCode
                                  ,d.[Name] AS StatusName
                                  ,(select AccreditationBody.Code AS AccreditationBodyCode
                                                ,AccreditationBody.[name] AS AccreditationBodyName
                                  ,(select AccreditationBodyParent.Code AS AccreditationBodyParentCode
                                                ,AccreditationBodyParent.name AS AccreditationBodyParentName
                                         FROM                 MasterAccreditation a
                                         INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                         ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                         AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                         INNER JOIN           [dbo].[MDAccreditationBody] c
                                         ON                         a.AccreditationBodyID = c.AccreditationBodyID
                                         INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBodyParent
                                         ON                         c.ParentAccreditationBodyID = AccreditationBodyParent.AccreditationBodyID
                                         WHERE
                                         ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                         FOR XML AUTO ,ELEMENTS , TYPE)
                                         FROM                 MasterAccreditation a
                                         INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                         ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                         AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                         INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBody
                                         ON                         a.AccreditationBodyID = AccreditationBody.AccreditationBodyID
                                         WHERE
                                         ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                         FOR XML AUTO ,ELEMENTS , TYPE)
                                  ,ab.CreatedDate
                                                                     ,ab.EditDate

                     FROM                 MasterAccreditation ab
                     INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                     ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                     AND                        ab.MasterAccreditationID = b.MasterAccreditationID
                     INNER JOIN           [dbo].[MDAccreditationStatus] d
                     ON                         ab.StatusID = d.AccreditationStatusID
                     FOR XML PATH('Accreditation'), ROOT ('Accreditations'), ELEMENTS XSINIL, TYPE
              )


              ---BBBEE
              ,(
                           SELECT top 1
                        mdbect.code   AS [CertificateTypeCode]
                       ,mdbect.name   AS [CertificateTypeName]
                       ,mdvebr.code   AS [VerificationRegulatorCode]
                       ,mdvebr.name   AS [VerificationRegulatorName]
                       ,Case when Mastermbed.[CertificateNumber] = '' THEN NULL ELSE Mastermbed.[CertificateNumber]  END AS [CertificateNumber]
                       ,Case when Mastermbed.[CertificateIssueDate] = '' THEN NULL ELSE  Mastermbed.[CertificateIssueDate] END AS [CertificateIssueDate]
                       ,Case when Mastermbed.[CertificateIssueExpiryDate] = '' THEN NULL ELSE Mastermbed.[CertificateIssueExpiryDate] END AS [CertificateExpiryDate]
                       ,Case when mbed.BBBEEStatusLevelOfContributorID  = '' THEN NULL ELSE mdbesloc.code  END AS [StatusLevelOfContributorCode]
                       ,Case when mbed.BBBEEStatusLevelOfContributorID  = '' THEN NULL ELSE mdbesloc.Name  END AS [StatusLevelOfContributorName]
                       , convert(varchar(15), Mastermbed.[BlackOwnership]) as [BlackOwnership]
                       , convert(varchar(15), Mastermbed.[BlackWomanOwnership]) as [BlackWomanOwnership]
                       ,Case when Mastermbed.[IsAcceptUnderstandAffidavid] = 1 THEN 'true'  when Mastermbed.[IsAcceptUnderstandAffidavid] = 0 THEN 'false' END AS [IsAcceptUnderstandAffidavid]
                       ,Case when Mastermbed.[CertificateSignByName] = '' THEN NULL ELSE Mastermbed.[CertificateSignByName]   END AS [CertificateSignedBy]
                       ,Case when Mastermbed.[CertificateSignDate] = '' THEN NULL ELSE Mastermbed.[CertificateSignDate]   END AS [CertificateSignDate]
                       ,mdbesc.code  AS [SectorCharterCode]
                       ,mdbesc.name  AS [SectorCharterName]
                       ,mdbescb.code  AS [SubSectorCharterCode]
                       ,mdbescb.name  AS [SubSectorCharterName]
                       ,Case  when Mastermbed.[ValueAddingSupplier] = 1 THEN 'true'when Mastermbed.[ValueAddingSupplier] = 0 THEN 'false' END AS [ValueAddingSupplier]
                       ,Case  when Mastermbed.[EmpoweringSupplier] = 1 THEN 'true' when Mastermbed.[EmpoweringSupplier] = 0 THEN 'false' END AS [EmpoweringSupplier]
                       ,mdbeira.Code   AS[IRBARegisteredAuditorCode]
                       ,mdbeira.AuditorName   AS[IRBARegisteredAuditorName]
                       ,mdsva.Code   AS [SANASAccreditedAgencyCode]
                       ,mdsva.name   AS [SANASAccreditedAgencyName]
                       ,Case when Mastermbed.[OwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[OwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[OwnershipScore]  END AS [OwnershipScore]
                       ,Case when Mastermbed.[ManagementControlScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ManagementControlScore] IS NULL THEN 0.00 ELSE Mastermbed.[ManagementControlScore]  END AS [ManagementControlScore]
                       ,Case when Mastermbed.[EmploymentEquityScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmploymentEquityScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmploymentEquityScore]  END AS [EmploymentEquityScore]
                       ,Case when Mastermbed.[SkillsDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SkillsDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SkillsDevelopmentScore]  END AS [SkillsDevelopmentScore]
                       ,Case when Mastermbed.[PreferentialProcurementScore] = 0.00 THEN 0.00 WHEN Mastermbed.[PreferentialProcurementScore] IS NULL THEN 0.00 ELSE Mastermbed.[PreferentialProcurementScore]  END AS [PreferentialProcurementScore]
                       ,Case when Mastermbed.[EnterpriseDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EnterpriseDevelopmentScore]  END AS [EnterpriseDevelopmentScore]
                       ,Case when Mastermbed.[SocioEconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SocioEconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SocioEconomicDevelopmentScore]  END AS [SocioEconomicDevelopmentScore]
                       ,Case when Mastermbed.[EnterpriseSupplierDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseSupplierDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.EnterpriseSupplierDevelopmentScore END AS EnterpriseSupplierDevelopmentScore
                       ,Case when Mastermbed.[LandOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[LandOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[LandOwnershipScore]  END AS[LandOwnershipScore]
                       ,Case when Mastermbed.[EmpowermentFinancingScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmpowermentFinancingScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmpowermentFinancingScore]  END AS [EmpowermentFinancingScore]
                       ,Case when Mastermbed.[AccessFinancialServicesScore] = 0.00 THEN 0.00 WHEN Mastermbed.[AccessFinancialServicesScore] IS NULL THEN 0.00 ELSE Mastermbed.[AccessFinancialServicesScore]  END AS [AccessFinancialServicesScore]
                       ,Case when Mastermbed.[EconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EconomicDevelopmentScore]  END AS [EconomicDevelopmentScore]
                       ,Case when Mastermbed.[ForeignOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ForeignOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[ForeignOwnershipScore]  END AS[ForeignOwnershipScore]
                       ,mdbetat.Code   AS[TotalAnnualTurnoverCode]
                       ,mdbetat.name AS[TotalAnnualTurnoverName]
                       ,Case when Mastermbed.[FinancialYearEndDate] = '' THEN NULL ELSE Mastermbed.[FinancialYearEndDate] END AS [FinancialYearEndDate]
                       ,Case when msd.[FinancialYearStartDate] = '' THEN NULL ELSE  msd.[FinancialYearStartDate]  END AS [FinancialYearStartDate]
                       ,Case when Mastermbed.[CreatedDate] = '' THEN NULL ELSE  Mastermbed.[CreatedDate]  END AS [CreatedDate]                
                       ,Case when Mastermbed.[EditDate] = '' THEN NULL ELSE  Mastermbed.[EditDate]  END AS [EditDate]

              FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
              INNER JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
              AND mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
			  INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
              INNER JOIN MDBBBEECertificateType mdbect  WITH (NOLOCK) ON mdbect.CertificateTypeID =mbed.CertificateTypeID
              left JOIN MDBBBEEStatusLevelOfContributor mdbesloc  WITH (NOLOCK) ON mdbesloc.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
              left JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)ON mdbesc.SectorCharterID= mbed.SectorCharterID
              left JOIN MDBBBEESectorCharter mdbescb  WITH (NOLOCK) ON mdbescb.ParentSectorCharterID= mbed.SubSectorCharterID
              left JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK) ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID
              left JOIN MDBBBEEIRBARegisteredAuditors mdbeira  WITH (NOLOCK) ON mdbeira.IRBARegisteredAuditorID = mbed.IRBARegisteredAuditorID
              left JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK) ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
              left JOIN MDBBBEETotalAnnualTurnover mdbetat  WITH (NOLOCK) ON mdbetat.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
			  	    outer apply
                           (
                                  select top 1 mic.* from [dbo].[MasterBBBEEDetails] mic 
								 INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails mdic WITH (NOLOCK) 
								 ON mdic.MasterBBBEEDetailsID = mic.MasterBBBEEDetailsID
								 and  msi.MasterSupplierIdentificationID = mdic.MasterSupplierIdentificationID
                                  order by mic.EditDate desc
                           ) Mastermbed

              FOR XML PATH('SupplierDetailsBBBEE'),  ELEMENTS XSINIL, TYPE
       )

              
       --Suppliers node
       FROM
              [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
       INNER JOIN [dbo].[MDSupplierClassification] mdsc WITH (NOLOCK) ON mdsc.SupplierClassificationID = ms.SupplierClassificationID
       INNER JOIN [dbo].[MDSupplierSubClassification] mdssc WITH (NOLOCK) ON mdssc.SupplierSubClassificationID = ms.SupplierSubClassificationID
       INNER JOIN [dbo].[MDGovernmentType] mdgt WITH (NOLOCK) ON mdgt.GovernmentTypeID = ms.GovernmentTypeID
	   --INNER JOIN [dbo].[MasterIndustryClassification] mic on msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
    --   INNER JOIN [dbo].[MDIndustryClassification] mdic WITH (NOLOCK) ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID and mic.CoreIndustryIndicator = 1 
       --
	    outer apply
                           (
                                  select top 1 * from [dbo].[MasterIndustryClassification] mic 
								 INNER JOIN [dbo].[MDIndustryClassification] mdic WITH (NOLOCK) 
								 ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID
								 and  msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
                                  and mic.CoreIndustryIndicator = 1 
                                  order by mic.PercentageRanking desc
                           ) MasterICSub
	   --
	   INNER JOIN [dbo].[MDCountry] mdc WITH (NOLOCK) ON mdc.CountryID = ms.CountryOfOriginID
       INNER JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.IDTypeID = ms.IDTypeID
       LEFT JOIN [dbo].[MDBusinessStatus] mdbs WITH (NOLOCK) ON mdbs.BusinessStatusID = ms.BusinessStatusID 
       WHERE 
              (ms.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID is not null) or (@SNumber ='')
              and
              (cast(msi.EditDate as date) = @ReturnDailyDate or @ReturnDailyDate is null) -- Get only the records that was edited on specific date
              and
              ((month(cast(msi.EditDate as date)) = month(@ReturnMonthlyDate)) or @ReturnMonthlyDate is null) -- Get only the records of specific month (year and month)
              and
              ((year(cast(msi.EditDate as date)) = year(@ReturnMonthlyDate)) or @ReturnMonthlyDate is null) -- Get only the records of specific year (year and month)
       ORDER BY 
              msi.[MasterSupplierIdentificationID]
       FOR XML PATH('Supplier'), ROOT('Suppliers'), ELEMENTS XSINIL, TYPE
       )

--Header node select
FROM
              [dbo].[MasterSupplierIdentification] msio WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] mso WITH (NOLOCK) ON mso.MasterSupplierIdentificationID = msio.MasterSupplierIdentificationID
WHERE 
       (cast(msio.EditDate as date) = @ReturnDailyDate or @ReturnDailyDate is null) -- Get only the records that was edited on date set
       and
       ((month(cast(msio.EditDate as date)) = month(@ReturnMonthlyDate)) or @ReturnMonthlyDate is null) -- Get only the records of specific month (year and month)
       and
       ((year(cast(msio.EditDate as date)) = year(@ReturnMonthlyDate)) or @ReturnMonthlyDate is null) -- Get only the records of specific year (year and month)
FOR XML PATH('CSDSupplierBulkXMLFile'), ELEMENTS XSINIL, TYPE

)as COL_XML



END
ELSE 
BEGIN 

--PRINT 'Inside_else'

DECLARE  @TempMasterSupplierIdentificationDaily TABLE( MasterSupplierIdentificationID INT NULL)
DECLARE  @TempMasterSupplierIdentificationMonthly TABLE( MasterSupplierIdentificationID INT NULL)

          insert into @TempMasterSupplierIdentificationDaily (MasterSupplierIdentificationID)
          select 
                      MasterSupplierIdentificationID
              from MasterSupplierIdentification WITH(NOLOCK)
              where convert(varchar, EditDate, 102)= @ReturnDailyDate
              and MasterSupplierIdentificationID between @Cola and @Colb
              and @InputType = 'DAILY'
              order by MasterSupplierIdentificationID 

              insert into @TempMasterSupplierIdentificationMonthly (MasterSupplierIdentificationID)
              select MasterSupplierIdentificationID
              from MasterSupplierIdentification WITH(NOLOCK)
              where  month(convert(varchar, EditDate, 102))=  month(convert(varchar,(DATEADD(month, -1, GETDATE())),102))
              and year(convert(varchar, EditDate, 102)) = year(convert(varchar,(DATEADD(month, -1, GETDATE())),102))
              and MasterSupplierIdentificationID between @Cola and @Colb
              and @InputType = 'MONTHLY'
              order by MasterSupplierIdentificationID 


Select (

--File header info
SELECT
       GETDATE() [Header/DateTimeCreated]
       ,@InputType [Header/FileType]
       ,@ReturnMonthlyDate [Header/MonthlyDate]
       ,@ReturnDailyDate [Header/DailyDate]
       ,'CSD' [Header/SupplierSourceSystem]
       ,Count(*) [Header/SupplierCount]
       ,(
       -- Get main Supplier Identification information
       SELECT 
               msi.[SupplierNumber] [SupplierIdentification/SupplierNumber]
              ,msi.[SupplierRegistrationSecurityNumber] [SupplierIdentification/UniqueRegistrationReferenceNumber]
              ,CASE WHEN msi.[IsActive]= 0 THEN 'false' WHEN msi.[IsActive]= 1 THEN 'true' END AS  [SupplierIdentification/IsActive]
              ,msi.[SupplierInactiveReason] [SupplierIdentification/SupplierInactiveReason]
              ,msi.[SupplierInactiveDate] [SupplierIdentification/SupplierInactiveDate]
              ,CASE WHEN msi.[IsAssociated]= 0 THEN 'false' WHEN msi.[IsAssociated]= 1 THEN 'true' END AS [SupplierIdentification/IsAssociated]
              ,mdsc.[Code] [SupplierIdentification/SupplierTypeCode]
              ,mdsc.[Name] [SupplierIdentification/SupplierTypeName]
              ,mdssc.[Code] [SupplierIdentification/SupplierSubTypeCode]
              ,mdssc.[Name] [SupplierIdentification/SupplierSubTypeName]
              ,mdgt.[Code] [SupplierIdentification/GovernmentTypeCode]
              ,mdgt.[Name] [SupplierIdentification/GovernmentTypeName]
              ,MasterICSub.Code [SupplierIdentification/IndustryClassificationCode]
              ,MasterICSub.name [SupplierIdentification/IndustryClassificationName]
              ,mdc.[Code] [SupplierIdentification/CountryOfOriginCode]
              ,mdc.[Name] [SupplierIdentification/CountryOfOriginName]
              ,ms.[LegalName] [SupplierIdentification/LegalName]
              ,ms.[TradingName] [SupplierIdentification/TradingName]
              ,mdit.[Code] [SupplierIdentification/IDTypeCode]
              ,mdit.[Name] [SupplierIdentification/IDTypeName]
              ,ms.[SAIDNumber] [SupplierIdentification/SAIDNumber]
              ,ms.[ForeignIDNumber] [SupplierIdentification/ForeignIDNumber]
              ,ms.[ForeignPassportNumber] [SupplierIdentification/ForeignPassportNumber]
              ,ms.[WorkPermitNumber] [SupplierIdentification/WorkPermitNumber]
              ,ms.[SACompanyNumber] [SupplierIdentification/SACompanyNumber]
              ,ms.[RegistrationDate] [SupplierIdentification/RegistrationDate]
              ,ms.[ForeignCompanyRegistrationNumber] [SupplierIdentification/ForeignCompanyRegistrationNumber]
              ,ms.[SATrustRegistrationNumber] [SupplierIdentification/SATrustRegistrationNumber]
              ,ms.ForeignTrustRegistrationNumber  [SupplierIdentification/ForeignTrustRegistrationNumber]
              ,ms.[DateOperationsStarted]  [SupplierIdentification/DateOperationsStarted]
              ,Case when msi.HaveBankAccount = 1 then 'true'  when msi.HaveBankAccount = 0 then 'false' end [SupplierIdentification/HaveBankAccount]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN '0'  ELSE mdbs.Code END [SupplierIdentification/BusinessStatusCode]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN  'No Status' ELSE mdbs.Name  END [SupplierIdentification/BusinessStatusName]
              ,ms.LastValidationDate  [SupplierIdentification/BusinessStatusLastVerificationDate]
              ,msi.[CreatedDate] [SupplierIdentification/CreatedDate]
              ,msi.[EditDate] [SupplierIdentification/EditDate]
			  --fix
              ,(SELECT   mdsf.name AS [SupplierFlagType] 
                                  ,mdsf.[description] AS [SupplierFlagDescription] 
                                  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
                                  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
								  ,(
									select (
											SELECT SUBSTRING((
												select 
												'; ' + msfd.Department AS [text()] 
												from MasterGovEmployeeDepartment msfd
												where 
													msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																FOR XML PATH(''))
																, 3, 8000)
											)
									FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

									)
                     FROM MasterSupplierFlag msf
                     INNER JOIN  MDSubset  mdssf
                     ON msf.SubsetID = mdssf.SubsetID
                     AND msf.SubsetID = 1
                     INNER JOIN LinkMasterSupplierSupplierFlag lmssf
                     ON lmssf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                     AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                     INNER JOIN MDSupplierFlag mdsf
                     ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
                     
					 
					 WHERE (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
                FOR XML PATH('SupplierFlag'), ROOT ('SupplierFlags'), ELEMENTS XSINIL, type
              )

              -----REMOVE END
               -- Get contacts as subquery through link table
              ,(
					SELECT
                         mc.MasterContactID [ContactID]
                        ,Mastermc.code [ContactTypeCode]
                        ,Mastermc.name [ContactTypeName]
                        ,CASE WHEN mc.[IsPreferred]= 1 THEN 'true'  WHEN mc.[IsPreferred]= 0 THEN 'false' END AS [IsPreferred]
                        ,mc.[Name]
                        ,mc.[Surname]
                        ,mdit.[Code] [IdentificationTypeCode]
                        ,mdit.[Name] [IdentificationTypeName]
                        ,mc.[SAIDNumber]
                        ,mc.[ForeignIDNumber]
                        ,mc.[ForeignPassportNumber]
                        ,mc.[WorkPermit] as [WorkPermitNumber]
                       --,CASE WHEN mc.[IsActive]= 0 THEN 'false' WHEN mc.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                        ,CASE WHEN mc.[PreferCellphone]= 1 THEN 'true' WHEN mc.[PreferCellphone]= 0 THEN 'false' END AS [PreferCellphone]
                        ,CASE WHEN mc.[PreferEmail]= 1 THEN 'true' WHEN mc.[PreferEmail]= 0 THEN 'false' END AS [PreferEmail]
                        ,CASE WHEN mc.[PreferFax]= 1 THEN 'true' WHEN mc.[PreferFax]= 0 THEN 'false' END AS [PreferFax]
                        ,CASE WHEN mc.[PreferPostal]= 1 THEN 'true' WHEN mc.[PreferPostal]= 0 THEN 'false' END AS [PreferPostal]
                        ,CASE WHEN mc.[PreferSMS]= 1 THEN 'true'  WHEN mc.[PreferSMS]= 0 THEN 'false' END AS [PreferSMS]
                        ,CASE WHEN mc.[PreferTelephone]= 1 THEN 'true' WHEN mc.[PreferTelephone]= 0 THEN 'false' END AS [PreferTelephone]
                        ,mc.[EmailAddress]
                        ,mc.[CellphoneNumber]
                        ,mc.[FaxNumber]
                        ,mc.[TelephoneNumber]
                        ,CASE WHEN mc.[CSDUser]= 1 THEN 'true' WHEN mc.[CSDUser]= 0 THEN 'false' END AS [CSDUser]
                        ,CASE WHEN mc.[IsActive]= 1 THEN 'true' WHEN mc.[IsActive]= 0 THEN 'false' END AS [IsActive]
                                             ,mc.CreatedDate
                                            ,mc.[EditDate]

                     FROM
                           [dbo].[MasterContact] mc WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                                                                       AND lmsc.[MasterContactID] = mc.[MasterContactID]
                     INNER JOIN [dbo].[MDIDType] mdit ON mdit.[IDTypeID] = mc.[IDTypeID]
                                  OUTER APPLY
                           (
                                  select top 1 mdct.Name, mdct.Code from LinkMasterContactType lct
                                                         inner join MDContactType mdct on mdct.ContactTypeID=lct.ContactTypeID
                                                         where lct.MasterContactID=mc.MasterContactID
                                                         order by mdct.Code desc
                           ) Mastermc
                     WHERE 
                           '1' = @ReturnContacts-- OR @ReturnContacts is NULL -- Returns contacts if set @ReturnCommodities
                           AND
						   (
							   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
							   OR 
							   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
							   OR
							   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
							)
							AND MC.IsPrivate=0 -- v2 2018-03-26
                     FOR XML PATH('Contact'), ROOT ('Contacts'),  ELEMENTS XSINIL, type
              )
              -- Get addresses as subquery through link table and master data for business codes
              ,(
                     SELECT
                         ma.MasterAddressID [AddressID]
                        ,CASE WHEN ma.[IsPreferred]=1 THEN 'true' WHEN ma.[IsPreferred]= 0  THEN 'false' END AS [IsPreferred]
                       --,CASE WHEN ma.[IsActive]= 0 THEN 'false' WHEN ma.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                        ,mdat.[Code] [AddressTypeCode]
                        ,mdat.[Name] [AddressTypeName]
                        ,ma.[AddressLine1]
                        ,ma.[AddressLine2]
                        ,mdc.[Code] [CountryCode]
                        ,mdc.[Name] [CountryName]
                        ,mdp.[Code] [ProvinceCode]
                        ,mdp.[Name] [ProvinceName]
                        ,mdd.[Code] [DistrictCode]
                        ,mdd.[Name] [DistrictName]
                        ,mdm.[Code] [MunicipalityCode]
                        ,mdm.[Name] [MunicipalityName]
                        ,mdcy.[Code] [CityCode]
                        ,mdcy.[Name] [CityName]
                        ,mds.[Code] [SuburbCode]
                        ,mds.[Name] [SuburbName]
                        --,mdw.[Code] [WardCode]
                        ,mdw.[WardCode] [WardCode]
                        ,mdw.[Code] [WardName]
                        ,Case when ma.countryid = 249 
                        then Right('0000'+ cast(ma.[PostalCode] as varchar(4)),4) 
                        else  NULL END AS   [PostalCode] 
                        ,CASE WHEN ma.[SameAsPostal] = 1 THEN 'true' WHEN ma.[SameAsPostal]= 0 THEN 'false' END AS [IsPostalAddress] 
                        ,CASE WHEN ma.[SameAsDelivery] =1 THEN 'true'  WHEN ma.[SameAsDelivery]= 0 THEN 'false' END AS [IsDeliveryAddress]
                        ,CASE WHEN ma.[SameAsPhysical] = 1 THEN 'true' WHEN ma.[SameAsPhysical] = 0 THEN 'false' END AS [IsPhysicalAddress]
                        ,CASE WHEN ma.[SameAsPayment]= 1 THEN 'true' WHEN ma.[SameAsPayment]= 0 THEN 'false' END AS [IsPaymentAddress]
                        ,ma.CreatedDate
                                             , ma.[EditDate] 
                     FROM
                           [dbo].[MasterAddress] ma WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierAddress] lmsa   WITH (NOLOCK) ON lmsa.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                                                                                                         AND lmsa.[MasterAddressID] = ma.[MasterAddressID]
                     INNER JOIN [dbo].[MDAddressType] mdat   WITH (NOLOCK) ON mdat.[AddressTypeID] = ma.[AddressTypeID]
                     INNER JOIN [dbo].[MDCountry] mdc   WITH (NOLOCK) ON mdc.[CountryID] = ma.[CountryID]
                     LEFT JOIN [dbo].[MDProvince] mdp   WITH (NOLOCK) ON mdp.[ProvinceID] = ma.[ProvinceID]
                     LEFT JOIN [dbo].[MDDistrict] mdd   WITH (NOLOCK) ON mdd.[DistrictID] = ma.[DistrictID]
                     LEFT JOIN [dbo].[MDMunicipality] mdm   WITH (NOLOCK) ON mdm.[MunicipalityID] = ma.[MunicipalityID]
                     LEFT JOIN [dbo].[MDCity] mdcy   WITH (NOLOCK) ON mdcy.[CityID] = ma.[CityID]
                     LEFT JOIN [dbo].[MDSuburb] mds   WITH (NOLOCK) ON mds.[SuburbID] = ma.[SuburbID]
                     LEFT JOIN [dbo].[MDWard] mdw   WITH (NOLOCK) ON mdw.[WardID] = ma.[WardID]
                     WHERE 
                           '1' = @ReturnAddresses OR @ReturnAddresses IS NULL -- Returns address if set
                           AND 
						   (
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
						   )
                     FOR XML PATH('Address'), ROOT ('Addresses'),  ELEMENTS XSINIL, TYPE
					 
              )

              -- Get bank accounts as subquery through link table and master data for business codes
              ,(
                     SELECT A.* FROM 
                     (SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount-----New 20160419
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           ,mdbat.[Name] [BankAccountTypeName]
                           ,mba.[BankName]
                           ,mdbs.Code AS BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount
                           ,mdbavs.code AS BankAccountStatusCode
                           ,mdbavs.Name AS BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           ,NULL AS CountryName 
                           ,NULL AS ZipCode
                           ,mba.CreatedDate
                           ,mba.EditDate
                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                      LEFT JOIN MDBanks mdbs  WITH (NOLOCK) ON mdbs.BankID =mba.BankID
					 WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND MBA.BankVerificationStatusID = 4
                           AND mba.IsForeignBankAccount = 0
                           AND 
						   (
							(msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
							OR 
							(msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
						   )
                     UNION 
                     SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,mba.[AccountHolder]
                           ,mdbat.[Code] [BankAccountTypeCode]
                           ,mdbat.[Name] [BankAccountTypeName]
                           ,mba.[BankName]
                           ,'' as BankCode
                           ,mba.[BranchName]
                           ,mba.[BranchNumber]
                           ,mba.[AccountNumber]
                           ,Case When mba.IsForeignBankAccount = 0 then 'false' When mba.IsForeignBankAccount = 1 then 'true' end as IsForeignBankAccount
                           ,mdbavs.code AS BankAccountStatusCode
                           ,mdbavs.Name AS BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,mba.AddressLine1    
                           ,mba.AddressLine2    
                           ,mbmdc.code AS CountryCode
                           ,mbmdc.Name AS CountryName
                           ,mba.PostalCode as ZipCode
                           ,mba.CreatedDate
                           ,mba.EditDate
                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     INNER JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                     LEFT JOIN   MDCountry mbmdc  WITH (NOLOCK) ON mbmdc.CountryID = mba.CountryID
                     WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND mba.IsForeignBankAccount = 1
                           AND 
						   (
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
						   )

                     UNION
                     SELECT
                           Case when mba.IsPreferredAccount = 0 then 'false' when mba.IsPreferredAccount = 1 then 'true' end as IsPreferredAccount
                           ,mba.MasterBankAccountID [BankAccountID]
                           ,NULL AS [AccountHolder]
                           ,NULL AS  [BankAccountTypeCode]
                           ,NULL AS  [BankAccountTypeName]
                           ,NULL AS [BankName]
                           ,NULL AS  BankCode
                           ,NULL AS [BranchName]
                           ,NULL AS [BranchNumber]
                           ,NULL AS [AccountNumber]
                           ,NULL AS IsForeignBankAccount
                           ,mdbavs.Code as BankAccountStatusCode
                           ,mdbavs.name as BankAccountStatusName
                           --,CASE WHEN mba.[IsActive]= 0 THEN 'false' WHEN mba.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                           ,NULL AS AddressLine1      
                           ,NULL AS AddressLine2      
                           ,NULL AS  CountryCode      
                           ,NULL AS CountryName 
                           ,NULL AS ZipCode

                           ,NULL AS CreatedDate
                                  ,NULL AS EditDate
                     FROM
                           [dbo].[MasterBankAccount] mba WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterBankAccount] lmba WITH (NOLOCK) ON lmba.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                  AND lmba.[MasterBankAccountID] = mba.[MasterBankAccountID]
                     INNER JOIN [dbo].[MDBankAccountType] mdbat WITH (NOLOCK) ON mdbat.[BankAccountTypeID] = mba.[BankAccountTypeID]
                     LEFT JOIN  MDBankVerificationStatus mdbavs WITH (NOLOCK) ON mdbavs.BankVerificationStatusID = mba.BankVerificationStatusID
                     WHERE 
                           ('1' = @ReturnBankAccounts OR @ReturnBankAccounts IS NULL) -- Returns bank accounts if set
                           AND mba.IsForeignBankAccount = 0
                           AND MBA.BankVerificationStatusID <> 4
                           AND (
							(msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
							   OR 
							   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
							   OR
							   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL'))) A
                     FOR XML PATH('BankAccount'), ROOT ('BankAccounts'), ELEMENTS XSINIL, TYPE
              )

              ,(
				     SELECT top 1
                      MasterTaxSub.[IncomeTaxNumber]
                     ,CASE WHEN MasterTaxSub.[IsRegistered] = 1 THEN 'true' WHEN MasterTaxSub.[IsRegistered] = 0 THEN 'false'END AS [IsRegistered]
                     ,MasterTaxSub.[LastValidationDate] AS [LastVerificationDate]
                     ,MasterTaxSub.[PAYENumber]
                     ,MasterTaxSub.[TaxClearanceCertificateExpiryDate]
                     ,MasterTaxSub.[VATNumber]
                     ,CASE WHEN MasterTaxSub.[IsValidCertificate]= 1 THEN 'true' WHEN MasterTaxSub.[IsValidCertificate]= 0 THEN 'false' END AS [IsValidCertificate]
                     ,MasterTaxSub.[ValidationResponse]
                     ,MasterTaxSub.CreatedDate
                     ,MasterTaxSub.EditDate

                     FROM
                           [dbo].[MasterTax] mt WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierTax] lmt WITH (NOLOCK) 
					 ON lmt.MasterSupplierID = msi.[MasterSupplierIdentificationID]
                     AND lmt.MasterTaxID = mt.MasterTaxID
					  outer apply
											   (
													  select top 1 mt.* from LinkMasterSupplierTax lmst
													  inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
													  where lmst.MasterSupplierID=msi.MasterSupplierIdentificationID
													  order by mt.EditDate desc
											   ) MasterTaxSub
                     WHERE (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
                     FOR XML PATH('SupplierDetailsTax'),  ELEMENTS XSINIL, TYPE
              )


			  --fix
			  -- Description:	exec [dbo].[GetMasterSuppliersXML1] '', 'Full', '1900-01-01','1900-01-01', '1', '1', '1', '1',55048,55048
              ,(
                     SELECT
                           mo.MasterOwnershipID [DirectorID]
                           ,mo.[Name]
                           ,mo.[Surname]
                           ,mo.[AppointmentDate]
                           ,CASE WHEN mo.[IsActive]= 1 THEN 'true' WHEN mo.[IsActive] = 0 THEN 'false' END AS [IsActive]
                           ,mdco.Code  as CountryTypeCode
                           ,mdco.Name as  [CountryTypeName]
                           ,mddt.Code  as IDTypeCode
                           ,mddt.Name as  [IDTypeName]
                           ,mds.code as DirectorStatusTypeCode
                           ,mds.Name  [DirectorStatusTypeName]
                           ,mo.[SAIDNumber]
                           ,mo.[ForeignIDNumber]
                           ,mo.[ForeignPassportNumber]
                           ,mo.[WorkPermitNumber]
                           ,mo.LastValidationDate  [LastVerificationDate]
						   --fix
                           ,(select mdtp.Code as DirectorTypeCode ,mdtp.Name as DirectorTypeName from MasterOwnershipDirectorType mosdt 
                                                INNER JOIN  [dbo].[MDDirectorType] mdtp
                                                ON mosdt.DirectorTypeID = mdtp.DirectorTypeID
                                                where mosdt.MasterOwnershipID = mo.MasterOwnershipID
                                                FOR XML PATH('DirectorType'), ROOT ('DirectorTypes'), ELEMENTS XSINIL, type) -----new
                           ,
								  (SELECT   mdsf.name AS [SupplierFlagType] 
													  ,mdsf.[description] AS [SupplierFlagDescription] 
													  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
													  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
													  ,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + msfd.Department AS [text()] 
																	from MasterGovEmployeeDepartment msfd
																	where 
																		msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=1
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type
														)
														,(
														select (
																
																	select 
																	'' AS [text()] 
																	
																)
														WHERE MDSF.SupplierFlagID=2 
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
														,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + mdsfd.EventCode + ': ' + msfdet.Value AS [text()] 
																	from MasterSupplierFlagDetail msfdet
																	inner join MDSupplierFlagDetail mdsfd on mdsfd.SupplierFlagDetailID=msfdet.SupplierFlagDetailID
																	where 
																		msfdet.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=3 
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
                           FROM  MasterSupplierFlag msf
                           INNER JOIN  MDSubset  mdssf
                           ON msf.SubsetID = mdssf.SubsetID
                           AND msf.SubsetID = 6    --SUBSET Directors
                           INNER JOIN LinkMasterSupplierSupplierFlag lmssf
                           ON lmssf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                           AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                           INNER JOIN LinkMasterSupplierOwnership lmso ON lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
                           INNER JOIN MasterOwnership mob ON lmso.MasterOwnershipID = mob.MasterOwnershipID
                           AND msf.MasterSubsetID = mob.MasterOwnershipID   ---- for directors
                           AND mob.MasterOwnershipID  = mo.MasterOwnershipID
                           INNER JOIN MDSupplierFlag mdsf
                           ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
                           FOR XML PATH('DirectorFlag'), ROOT ('DirectorFlags'), ELEMENTS XSINIL, type
                           )
                           ,mo.CreatedDate
                           ,mo.[EditDate]
                     FROM [dbo].[MasterOwnership] mo
                     INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) 
                     ON  lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
                     AND lmsc.[MasterOwnershipID] = mo.[MasterOwnershipID]
                     INNER JOIN [dbo].[MDDirectorStatus] mds
                     ON mo.[DirectorStatusID] = mds.DirectorStatusID
                     INNER JOIN [dbo].[MDCountry] mdco
                     ON mo.CountryID =mdco.CountryID
                     INNER JOIN [dbo].[MDIDType] mddt
                     ON mo.IDTypeID = mddt.IDTypeID
                     where (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')

                     FOR XML PATH('Director'), ROOT ('Directors'),  ELEMENTS XSINIL, type
                 )




              --SupplierAssociation
              ,(
                SELECT 
                                         msaso.MasterAssociationID AS AssociationID,
                                         msird.SupplierNumber as SupplierNumberRequestor,
                                         msirr.SupplierNumber as  SupplierNumberRequested,
                                         mdaso.Code AS AssociationTypeCode,
                                         mdaso.Name AS AssociationTypeName,
                                         mdasost.Code AS AssociationStatusTypeCode,
                                         mdasost.Name AS AssociationStatusTypeName,
                                                msaso.CreatedDate,
                                         msaso.EditDate

                           from MasterSupplierAssociation msaso   WITH (NOLOCK)
                           INNER JOIN  MDAssociation mdaso   WITH (NOLOCK)on mdaso.AssociationID = msaso.AssociationTypeID
                           INNER JOIN  MDAssociationStatus mdasost   WITH (NOLOCK) on mdasost.AssociationStatusID = msaso.AssociationStatusID
                           INNER JOIN MasterSupplierIdentification msirr   WITH (NOLOCK)
                           on msirr.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequested
                           INNER JOIN MasterSupplierIdentification msird   WITH (NOLOCK)
                           on msird.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequestor
                           AND (msaso.MasterSupplierIdentificationIDRequested=msi.MasterSupplierIdentificationID 
                                  or msaso.MasterSupplierIdentificationIDRequestor =msi.MasterSupplierIdentificationID)
                                         FOR XML PATH('SupplierAssociation'), ROOT ('SupplierAssociations'),  ELEMENTS XSINIL, type

              )

			  ----fix
              --Get commodity group
              ,(
              SELECT * FROM 
              (
                     SELECT
                           SupplierCommodity.MasterCommodityID  as [CommodityGroupID]
                           ,SupplierCommodity.[Name] 
                        ,SupplierCommodity.[Description] 
                        ,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
                        ,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
                        ,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]


                           --For comm group get commodity hierarchy of segm, fam, class, comm
                        ,(
                                  SELECT
                                         
                                     
                                         SupplierCommodityItem.[CommodityCode]
                                     ,SupplierCommodityItem.[CommodityName]
                                     ,SupplierCommodityItem.[ClassName]
                                         ,SupplierCommodityItem.[ClassCode]
                                     ,SupplierCommodityItem.[FamilyName]
                                         ,SupplierCommodityItem.[FamilyCode]
                                         ,SupplierCommodityItem.[SegmentName]
                                         ,SupplierCommodityItem.[SegmentCode]
                                  FROM
                                         dbo.[MasterCommodity] A WITH (NOLOCK)
                                  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                                                AND B.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
                                  INNER JOIN vFTSMDCommodityXML SupplierCommodityItem  WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID]
								  INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID 
									AND MDC.IsActive=1 -- v2 2018-04-26
                                  
                                  WHERE
                                         A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                  FOR XML AUTO, ROOT('SupplierCommodityItems'), ELEMENTS XSINIL, TYPE
                           )
                           --For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
                           ,(
                                  SELECT
                                         SupplierCommodityLocation.[WardNumber]
                                     ,SupplierCommodityLocation.[WardCode]
                                         ,SupplierCommodityLocation.[SuburbName]
                                         ,SupplierCommodityLocation.[SuburbCode]
                                         ,SupplierCommodityLocation.[CityName]
                                         ,SupplierCommodityLocation.[CityCode]
                                         ,SupplierCommodityLocation.[MunicipalityName]
                                    ,SupplierCommodityLocation.[MunicipalityCode]
                                         ,SupplierCommodityLocation.[DistrictName]
                                     ,SupplierCommodityLocation.[DistrictCode]
                                     ,SupplierCommodityLocation.[ProvinceName]
                                  ,SupplierCommodityLocation.[ProvinceCode]
                                  FROM
                                         dbo.[MasterCommodity] A WITH (NOLOCK)
                                  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                                                                                                                           AND B.[MasterCommodityID] = A.[MasterCommodityID]
          --                        INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON 
								  ----C.[MasterCommodityGroupID] = MCG.[MasterCommodityGroupID]AND 
								  --C.[MasterCommodityID] = A.[MasterCommodityID] 
                                  INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
                                  INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID]
                                  --INNER JOIN dbo.[MDSuburb] Suburb WITH (NOLOCK) ON Suburb.[SuburbID] = Ward.[SuburbID]
                                  --INNER JOIN dbo.[MDCity] City WITH (NOLOCK) ON City.[CityID] = Suburb.[CityID]
                                  --INNER JOIN dbo.[MDMunicipality] Municipality WITH (NOLOCK) ON Municipality.[MunicipalityID] = City.[MunicipalityID]
                                  --INNER JOIN dbo.[MDDistrict] District WITH (NOLOCK) ON District.[DistrictID] = Municipality.[DistrictID]
                                  --INNER JOIN dbo.[MDProvince] Province WITH (NOLOCK) ON Province.[ProvinceID] = District.[ProvinceID]
                                  WHERE 
                                         A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                         AND A.[ProvinceWide] = 0
                                  FOR XML AUTO, ROOT('SupplierCommodityLocations'), ELEMENTS XSINIL, TYPE
                           )
                           -- Get the provinces if it is province wide
                           ,(
                                  SELECT
                                         SupplierCommodityProvince.[Name] [ProvinceName]
                                         ,SupplierCommodityProvince.[Code] [ProvinceCode]
                                     
                                  FROM
                                         dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
                                   INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
                                  INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                                                                                                                           AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]
                                                                                                                           AND mc.[ProvinceWide] = 1
                                  WHERE (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
									   OR 
									   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
									   OR
									   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
                                  FOR XML AUTO, ROOT('SupplierCommodityProvinces'), ELEMENTS XSINIL, TYPE
                           )

                           ,SupplierCommodity.CreatedDate
                        ,SupplierCommodity.[EditDate]
                     --CommGroup node
                     FROM
                           dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
                     INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
                                                                                                                           AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                     --INNER JOIN dbo.[MasterCommodityGroup] MCG WITH (NOLOCK) ON MCG.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
                     WHERE
                           '1' = @ReturnCommodities OR @ReturnCommodities IS NULL -- Returns contacts if set 
                           FOR XML AUTO, ELEMENTS XSINIL, TYPE
              ) as SupplierCommodityDetails(SupplierCommodityList)
              -- Description:      exec [dbo].[GetMasterSuppliersXMLyy] '', 'Full', '1900-01-01','1900-01-01', '1', '1', '1', '1',1,2
              FOR XML AUTO, ELEMENTS XSINIL, TYPE
              )



              -- Get Accreditations as subquery through link table and master data for business codes
              ,(
                     SELECT   ab.MasterAccreditationID [AccreditationID]
                                  ,ab.[Description]
                                  ,ab.RegistrationDate 
                                  ,ab.AccreditationNumber
                                  ,ab.ExpiryDate
                                  ,Case when ab.IsVerified = 1 then 'true' when ab.IsVerified = 0 then 'false' end as IsVerified
                                  ,Case when ab.IsActive = 1 then 'true' when ab.IsActive = 0 then 'false' end as IsActive
                                  ,d.Code  as StatusCode
                                  ,d.[Name] AS StatusName
                                  ,(select AccreditationBody.Code AS AccreditationBodyCode
                                                ,AccreditationBody.[name] AS AccreditationBodyName
                                  ,(select AccreditationBodyParent.Code AS AccreditationBodyParentCode
                                                ,AccreditationBodyParent.name AS AccreditationBodyParentName
                                         FROM                 MasterAccreditation a
                                         INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                         ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                         AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                         INNER JOIN           [dbo].[MDAccreditationBody] c
                                         ON                         a.AccreditationBodyID = c.AccreditationBodyID
                                         INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBodyParent
                                         ON                         c.ParentAccreditationBodyID = AccreditationBodyParent.AccreditationBodyID
                                         WHERE
                                         ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                         FOR XML AUTO ,ELEMENTS , TYPE)
                                         FROM                 MasterAccreditation a
                                         INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                         ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                         AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                         INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBody
                                         ON                         a.AccreditationBodyID = AccreditationBody.AccreditationBodyID
                                         WHERE
                                         ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                         FOR XML AUTO ,ELEMENTS , TYPE)
                                  ,ab.CreatedDate
                                  ,ab.EditDate
                     FROM                 MasterAccreditation ab
                     INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                     ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                     AND                        ab.MasterAccreditationID = b.MasterAccreditationID
                     INNER JOIN           [dbo].[MDAccreditationStatus] d
                     ON                         ab.StatusID = d.AccreditationStatusID
                     WHERE (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
						   OR 
						   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
						   OR
						   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
                     FOR XML PATH('Accreditation'), ROOT ('Accreditations'), ELEMENTS XSINIL, TYPE
              )


              ---BBBEE
              ,(
                           SELECT top 1
                        mdbect.code   AS [CertificateTypeCode]
                       ,mdbect.name   AS [CertificateTypeName]
                       ,mdvebr.code   AS [VerificationRegulatorCode]
                       ,mdvebr.name   AS [VerificationRegulatorName]
                       ,Case when Mastermbed.[CertificateNumber] = '' THEN NULL ELSE Mastermbed.[CertificateNumber]  END AS [CertificateNumber]
                       ,Case when Mastermbed.[CertificateIssueDate] = '' THEN NULL ELSE  Mastermbed.[CertificateIssueDate] END AS [CertificateIssueDate]
                       ,Case when Mastermbed.[CertificateIssueExpiryDate] = '' THEN NULL ELSE Mastermbed.[CertificateIssueExpiryDate] END AS [CertificateExpiryDate]
                       ,Case when mbed.BBBEEStatusLevelOfContributorID  = '' THEN NULL ELSE mdbesloc.code  END AS [StatusLevelOfContributorCode]
                       ,Case when mbed.BBBEEStatusLevelOfContributorID  = '' THEN NULL ELSE mdbesloc.Name  END AS [StatusLevelOfContributorName]
                       , convert(varchar(15), Mastermbed.[BlackOwnership]) as [BlackOwnership]
                       , convert(varchar(15), Mastermbed.[BlackWomanOwnership]) as [BlackWomanOwnership]
                       ,Case when Mastermbed.[IsAcceptUnderstandAffidavid] = 1 THEN 'true'  when Mastermbed.[IsAcceptUnderstandAffidavid] = 0 THEN 'false' END AS [IsAcceptUnderstandAffidavid]
                       ,Case when Mastermbed.[CertificateSignByName] = '' THEN NULL ELSE Mastermbed.[CertificateSignByName]   END AS [CertificateSignedBy]
                       ,Case when Mastermbed.[CertificateSignDate] = '' THEN NULL ELSE Mastermbed.[CertificateSignDate]   END AS [CertificateSignDate]
                       ,mdbesc.code  AS [SectorCharterCode]
                       ,mdbesc.name  AS [SectorCharterName]
                       ,mdbescb.code  AS [SubSectorCharterCode]
                       ,mdbescb.name  AS [SubSectorCharterName]
                       ,Case  when Mastermbed.[ValueAddingSupplier] = 1 THEN 'true'when Mastermbed.[ValueAddingSupplier] = 0 THEN 'false' END AS [ValueAddingSupplier]
                       ,Case  when Mastermbed.[EmpoweringSupplier] = 1 THEN 'true' when Mastermbed.[EmpoweringSupplier] = 0 THEN 'false' END AS [EmpoweringSupplier]
                       ,mdbeira.Code   AS[IRBARegisteredAuditorCode]
                       ,mdbeira.AuditorName   AS[IRBARegisteredAuditorName]
                       ,mdsva.Code   AS [SANASAccreditedAgencyCode]
                       ,mdsva.name   AS [SANASAccreditedAgencyName]
                       ,Case when Mastermbed.[OwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[OwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[OwnershipScore]  END AS [OwnershipScore]
                       ,Case when Mastermbed.[ManagementControlScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ManagementControlScore] IS NULL THEN 0.00 ELSE Mastermbed.[ManagementControlScore]  END AS [ManagementControlScore]
                       ,Case when Mastermbed.[EmploymentEquityScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmploymentEquityScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmploymentEquityScore]  END AS [EmploymentEquityScore]
                       ,Case when Mastermbed.[SkillsDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SkillsDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SkillsDevelopmentScore]  END AS [SkillsDevelopmentScore]
                       ,Case when Mastermbed.[PreferentialProcurementScore] = 0.00 THEN 0.00 WHEN Mastermbed.[PreferentialProcurementScore] IS NULL THEN 0.00 ELSE Mastermbed.[PreferentialProcurementScore]  END AS [PreferentialProcurementScore]
                       ,Case when Mastermbed.[EnterpriseDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EnterpriseDevelopmentScore]  END AS [EnterpriseDevelopmentScore]
                       ,Case when Mastermbed.[SocioEconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SocioEconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SocioEconomicDevelopmentScore]  END AS [SocioEconomicDevelopmentScore]
                       ,Case when Mastermbed.[EnterpriseSupplierDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseSupplierDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.EnterpriseSupplierDevelopmentScore END AS EnterpriseSupplierDevelopmentScore
                       ,Case when Mastermbed.[LandOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[LandOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[LandOwnershipScore]  END AS[LandOwnershipScore]
                       ,Case when Mastermbed.[EmpowermentFinancingScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmpowermentFinancingScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmpowermentFinancingScore]  END AS [EmpowermentFinancingScore]
                       ,Case when Mastermbed.[AccessFinancialServicesScore] = 0.00 THEN 0.00 WHEN Mastermbed.[AccessFinancialServicesScore] IS NULL THEN 0.00 ELSE Mastermbed.[AccessFinancialServicesScore]  END AS [AccessFinancialServicesScore]
                       ,Case when Mastermbed.[EconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EconomicDevelopmentScore]  END AS [EconomicDevelopmentScore]
                       ,Case when Mastermbed.[ForeignOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ForeignOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[ForeignOwnershipScore]  END AS[ForeignOwnershipScore]
                       ,mdbetat.Code   AS[TotalAnnualTurnoverCode]
                       ,mdbetat.name AS[TotalAnnualTurnoverName]
                 ,Case when Mastermbed.[FinancialYearEndDate] = '' THEN NULL ELSE Mastermbed.[FinancialYearEndDate] END AS [FinancialYearEndDate]
                       ,Case when msd.[FinancialYearStartDate] = '' THEN NULL ELSE  msd.[FinancialYearStartDate]  END AS [FinancialYearStartDate]
                       ,Case when Mastermbed.[CreatedDate] = '' THEN NULL ELSE  Mastermbed.[CreatedDate]  END AS [CreatedDate]                
                       ,Case when Mastermbed.[EditDate] = '' THEN NULL ELSE  Mastermbed.[EditDate]  END AS [EditDate]

              FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
              INNER JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
              AND mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
			  INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
              INNER JOIN MDBBBEECertificateType mdbect  WITH (NOLOCK) ON mdbect.CertificateTypeID =mbed.CertificateTypeID
              left JOIN MDBBBEEStatusLevelOfContributor mdbesloc  WITH (NOLOCK) ON mdbesloc.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
              left JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)ON mdbesc.SectorCharterID= mbed.SectorCharterID
              left JOIN MDBBBEESectorCharter mdbescb  WITH (NOLOCK) ON mdbescb.ParentSectorCharterID= mbed.SubSectorCharterID
              left JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK) ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID
              left JOIN MDBBBEEIRBARegisteredAuditors mdbeira  WITH (NOLOCK) ON mdbeira.IRBARegisteredAuditorID = mbed.IRBARegisteredAuditorID
              left JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK) ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
              left JOIN MDBBBEETotalAnnualTurnover mdbetat  WITH (NOLOCK) ON mdbetat.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID		
					outer apply
                           (
                                  select top 1 mic.* from [dbo].[MasterBBBEEDetails] mic 
								 INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails mdic WITH (NOLOCK) 
								 ON mdic.MasterBBBEEDetailsID = mic.MasterBBBEEDetailsID
								 and  msi.MasterSupplierIdentificationID = mdic.MasterSupplierIdentificationID
                                  order by mic.EditDate desc
                           ) Mastermbed


              FOR XML PATH('SupplierDetailsBBBEE'),  ELEMENTS XSINIL, TYPE
       )

    

       --Suppliers node
       FROM
              [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
       INNER JOIN [dbo].[MDSupplierClassification] mdsc WITH (NOLOCK) ON mdsc.SupplierClassificationID = ms.SupplierClassificationID
       INNER JOIN [dbo].[MDSupplierSubClassification] mdssc WITH (NOLOCK) ON mdssc.SupplierSubClassificationID = ms.SupplierSubClassificationID
       INNER JOIN [dbo].[MDGovernmentType] mdgt WITH (NOLOCK) ON mdgt.GovernmentTypeID = ms.GovernmentTypeID
	   --INNER JOIN [dbo].[MasterIndustryClassification] mic on msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
    --   INNER JOIN [dbo].[MDIndustryClassification] mdic WITH (NOLOCK) ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID and mic.CoreIndustryIndicator = 1 
       --
	   	    outer apply
                           (
                                  select top 1 * from [dbo].[MasterIndustryClassification] mic 
								 INNER JOIN [dbo].[MDIndustryClassification] mdic WITH (NOLOCK) 
								 ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID
								 and  msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
                                  and mic.CoreIndustryIndicator = 1 
                                  order by mic.PercentageRanking desc
                           ) MasterICSub
	   --
	   
	   INNER JOIN [dbo].[MDCountry] mdc WITH (NOLOCK) ON mdc.CountryID = ms.CountryOfOriginID
       INNER JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.IDTypeID = ms.IDTypeID
       LEFT JOIN [dbo].[MDBusinessStatus] mdbs WITH (NOLOCK) ON mdbs.BusinessStatusID = ms.BusinessStatusID 
       WHERE (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
			   OR 
			   (msi.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
			   OR
			   (msi.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
       ORDER BY 
              msi.[MasterSupplierIdentificationID]
       FOR XML PATH('Supplier'), ROOT('Suppliers'), ELEMENTS XSINIL, TYPE
       )

--Header node select
FROM
              [dbo].[MasterSupplierIdentification] msio WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] mso WITH (NOLOCK) ON mso.MasterSupplierIdentificationID = msio.MasterSupplierIdentificationID
WHERE  (msio.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationDaily) and @InputType = 'DAILY')
       OR 
       (msio.[MasterSupplierIdentificationID] in (select [MasterSupplierIdentificationID] from @TempMasterSupplierIdentificationMonthly) and @InputType = 'MONTHLY')
       OR
       (msio.[MasterSupplierIdentificationID] between @Cola and @Colb and @InputType = 'FULL')
       FOR XML PATH('CSDSupplierBulkXMLFile'), ELEMENTS XSINIL, TYPE

) as COL_XML
--PRINT 'END_ELSE'

END
END
GO
