USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTDataMigrationExtractMaster]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane 
-- Create date: 22 Jan 2016
-- Description:	exec [dbo].[RPTDataMigrationExtractMaster] 'nationwide',1
-- =============================================
CREATE PROCEDURE [dbo].[RPTDataMigrationExtractMaster]
(
  @Province varchar(30) ,
 @IncludeTax INT

)
AS
BEGIN
				SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

DECLARE @provinceid int

TRUNCATE TABLE [dbo].[DataExtractSSIS]

IF @Province = 'Nationwide'
BEGIN



INSERT INTO [dbo].[DataExtractSSIS]
           ([SupplierNumber]
           ,[SupplierRequestNumber]
           ,[LegalName]
           ,[TradingName]
           ,[SACompanyNumber]
           ,[SAIDNumber]
           ,[ForeignIDNumber]
           ,[ForeignPassportNumber]
           ,[ForeignCompanyRegistrationNumber]
           ,[Country]
           ,[Province]
           ,[IndustryClassification]
           ,[CreatedDate]
           ,[CellphoneNumber]
           ,[TelephoneNumber]
           ,[EmailAddress]
           ,[Name]
           ,[Surname]
           ,[Suburb]
           ,[CommodityFamilies]
           ,[IncomeTaxNumber]
           ,[PAYENumber]
           ,[VATNumber]
           ,[AccountHolder]
           ,[AccountNumber]
           ,[BranchName]
           ,[BranchNumber]
		   ,[NonProfitOrganisationNumber]
		   ,SATrustRegistrationNumber
		   ,ForeignTrustRegistrationNumber
		   ,WorkPermitNumber
	       ,UniqueRegistrationReferenceNumber
		   ,TaxValidationResponce
		   ,City
		   ,BBBEEStatusLevelContribution
		   ,BBBEERecognitionPercentage
		   ,[IsActive]
           ,[SupplierState])
	SELECT DISTINCT
			CASE WHEN SI.SupplierNumber= '' THEN NULL ELSE SI.SupplierNumber END AS SupplierNumber,
			NULL AS SupplierRequestNumber,
			CASE WHEN SD.LegalName  = '' THEN NULL ELSE SD.LegalName END AS LegalName,
			CASE WHEN SD.TradingName = '' THEN NULL ELSE SD.TradingName END AS TradingName,
			CASE WHEN SD.SACompanyNumber = '' THEN NULL ELSE SD.SACompanyNumber END AS SACompanyNumber,
			CASE WHEN SD.SAIDNumber = '' THEN NULL ELSE SD.SAIDNumber END AS SAIDNumber,
			CASE WHEN SD.ForeignIDNumber  = '' THEN NULL ELSE SD.ForeignIDNumber END AS ForeignIDNumber,
			CASE WHEN SD.ForeignPassportNumber = '' THEN NULL ELSE SD.ForeignPassportNumber END AS ForeignPassportNumber,
			CASE WHEN SD.ForeignCompanyRegistrationNumber = '' THEN NULL ELSE SD.ForeignCompanyRegistrationNumber END AS ForeignCompanyRegistrationNumber,
			CASE WHEN SUPPLIERADDRESS.Country = '' THEN NULL ELSE SUPPLIERADDRESS.Country END AS Country,
			CASE WHEN SUPPLIERADDRESS.Province = '' THEN NULL ELSE SUPPLIERADDRESS.Province END AS Province,
			CASE WHEN SUPPLIERINDUSTRY.IndustryClassification = '' THEN NULL ELSE SUPPLIERINDUSTRY.IndustryClassification END AS IndustryClassification,
			CASE WHEN SD.CreatedDate = '' THEN NULL ELSE SD.CreatedDate END AS CreatedDate,
			CASE WHEN SUPPLIERCONTACT.CellphoneNumber = '' THEN NULL ELSE SUPPLIERCONTACT.CellphoneNumber END AS CellphoneNumber,
			CASE WHEN SUPPLIERCONTACT.TelephoneNumber = '' THEN NULL ELSE SUPPLIERCONTACT.TelephoneNumber END AS TelephoneNumber,
			CASE WHEN SUPPLIERCONTACT.EmailAddress = '' THEN NULL ELSE SUPPLIERCONTACT.EmailAddress END AS EmailAddress,
			CASE WHEN SUPPLIERCONTACT.Name = '' THEN NULL ELSE SUPPLIERCONTACT.Name END AS Name,
			CASE WHEN SUPPLIERCONTACT.Surname = '' THEN NULL ELSE SUPPLIERCONTACT.Surname END AS Surname,
			CASE WHEN SUPPLIERADDRESS.Suburb = '' THEN NULL ELSE SUPPLIERADDRESS.Suburb END AS [Suburb],
			NULL AS CommoditySegments,
			--		(SELECT   mdcf.Name +',' AS [text()]
			--		from [dbo].[MasterCommodity] mc
			--		inner join [dbo].[MasterCommodityGroup] mcg
			--		on mc.MasterCommodityID = mcg.MasterCommodityID
			--		inner join [dbo].[MasterCommodityGroupItem] mcgi
			--		on mcgi.MasterCommodityGroupID = mcg.MasterCommodityGroupID
			--		inner join LinkMasterSupplierCommodity lmsc
			--		on lmsc.MasterCommodityID = mcg.MasterCommodityID
			--		inner join MDCommodity mdc
			--		on mcgi.CommodityID = mdc.CommodityID
			--		inner join MDCommodityClass mdcc
			--		on mdcc.CommodityClassID = mdc.ClassID
			--		inner join MDCommodityFamily mdcf
			--		on mdcf.CommodityFamilyID = mdcc.FamilyID
			--		and lmsc.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
			--		group by lmsc.MasterSupplierIdentificationID,mdcf.Name
			--For XML PATH ('') ) AS CommoditySegments,			
			(Select TOP 1 CASE WHEN a.IncomeTaxNumber = '' THEN NULL ELSE a.IncomeTaxNumber END AS IncomeTaxNumber
				 FROM MasterTax a   WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b   WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS IncomeTaxNumber,
			(
			Select TOP 1 CASE WHEN a.PAYENumber = '' THEN NULL ELSE a.PAYENumber END AS PAYENumber
				 FROM MasterTax a   WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b   WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS PAYENumber,
			(
			Select TOP 1 CASE WHEN a.VATNumber = '' THEN NULL ELSE a.VATNumber END AS VATNumber
				 FROM MasterTax a  WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b  WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
				 WHERE @IncludeTax = 1
			
			) AS VATNumber,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.AccountHolder END AS AccountHolder,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.AccountNumber END AS AccountNumber ,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.BranchName END AS BranchName,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.BranchNumber END AS BranchNumber,
			SD.[NonProfitOrganisationNumber],
			SD.SATrustRegistrationNumber,
			SD.ForeignTrustRegistrationNumber,
			SD.WorkPermitNumber,
			SI.SupplierRegistrationSecurityNumber AS UniqueRegistrationReferenceNumber,
			(Select TOP 1 a.ValidationResponse 
				 FROM MasterTax a  WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b  WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
				 WHERE @IncludeTax = 1
			
			) AS TaxValidationResponce,
			SUPPLIERADDRESS.City,
			(Select TOP 1 mdslc.Name 
				FROM MasterBBBEEDetails mdbeed 
				inner join LinkMasterSupplierBBBEEDetails lmdbeed
				on lmdbeed.MasterBBBEEDetailsID = mdbeed.MasterBBBEEDetailsID
				AND lmdbeed.MasterSupplierIdentificationID = si.MasterSupplierIdentificationID
				INNER JOIN MDBBBEEStatusLevelOfContributor mdslc
				ON mdslc.BBBEEStatusLevelOfContributorID = mdbeed.BBBEEStatusLevelOfContributorID
			
			) AS BBBEEStatusLevelContribution,
			(Select TOP 1 mdslc.RecognitionPercentages 
				FROM MasterBBBEEDetails mdbeed 
				inner join LinkMasterSupplierBBBEEDetails lmdbeed
				on lmdbeed.MasterBBBEEDetailsID = mdbeed.MasterBBBEEDetailsID
				AND lmdbeed.MasterSupplierIdentificationID = si.MasterSupplierIdentificationID
				INNER JOIN MDBBBEEStatusLevelOfContributor mdslc
				ON mdslc.BBBEEStatusLevelOfContributorID = mdbeed.BBBEEStatusLevelOfContributorID
			
			) AS BBBEERecognitionPercentage
			,CASE WHEN si.IsActive = 1 THEN 'Yes' WHEN si.IsActive = 0 THEN 'No' END
			,smdst.Name
	FROM
                    MasterSupplierIdentification SI  WITH (NOLOCK)
                    -- SI Details
                    INNER JOIN MasterSupplierDetail SD  WITH (NOLOCK)
                           ON SI.MasterSupplierIdentificationID = SD.MasterSupplierIdentificationID
                    INNER JOIN MDSupplierState smdst ON smdst.SupplierStateID = SI.SupplierStateID
                    -- SI Address
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 SupplierNumber, mdcit.name as City, c.name Country, p.name as Province, mdsub.Name as Suburb FROM LinkMasterSupplierAddress LA
                                         INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
                                         INNER JOIN MDProvince P  WITH (NOLOCK) ON P.ProvinceID = ma.ProvinceID
                                         INNER JOIN MDCountry C  WITH (NOLOCK) ON C.CountryID = MA.CountryID
                                         INNER JOIN MDSuburb mdsub WITH (NOLOCK) ON mdsub.SuburbID = MA.SuburbID
                                         INNER JOIN MDCity mdcit WITH (NOLOCK) ON mdsub.CityID = mdcit.CityID
                                         WHERE LA.MasterSupplierID=SI.MasterSupplierIdentificationID
                                         ORDER BY MA.IsPreferred ASC
                                  )SUPPLIERADDRESS
                    
             --     SI Contact
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber , mc.CellphoneNumber, mc.TelephoneNumber, mc.EmailAddress, mc.name, mc.Surname FROM LinkMasterSupplierContact LMC  WITH (NOLOCK)
                                         INNER JOIN MasterContact MC WITH (NOLOCK) ON MC.MasterContactID = LMC.MasterContactID
                        WHERE LMC.MasterSupplierID = SI.MasterSupplierIdentificationID
                                         ORDER BY MC.IsPreferred ASC 
                                  )SUPPLIERCONTACT
                                  ----   SI User
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber FROM LinkMasterSupplierUser LMSU
                                         INNER JOIN [USER] U ON U.UserID=LMSU.UserID
                                         WHERE LMSU.MasterSupplierIdentificationID=SI.MasterSupplierIdentificationID
                                                AND lmsu.RoleID NOT IN (8,9,5,1)
                                                AND U.IsActive=1
                                                ORDER BY LMSU.UserID
                                  )SUPPLIERUSER
                    -- Bank
                    OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber , mdbv.BankVerificationStatusID 
										 ,mba.AccountHolder
										 ,mba.AccountNumber
										 ,mba.BranchName 
										 ,mba.BranchNumber 
										 FROM LinkMasterBankAccount lmba WITH (NOLOCK)
                                         INNER JOIN MasterBankAccount mba WITH (NOLOCK) ON mba.MasterBankAccountID = lmba.MasterBankAccountID 
                                         INNER JOIN MDBankVerificationStatus mdbv WITH (NOLOCK) ON mdbv.BankVerificationStatusID = mba.BankVerificationStatusID 
                                         WHERE lmba.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
                                                AND mdbv.IsActive = 1                   
                                         ORDER BY mba.IsPreferredAccount DESC
                    
                                  )SUPPLIERBANK
             --     MD Province
                    OUTER APPLY
                                  (
                                         SELECT TOP 1 IC.Name as IndustryClassification, * FROM MasterIndustryClassification mic   
                                         INNER JOIN MDIndustryClassification IC   WITH (NOLOCK) ON mic.MDIndustryClassificationID = IC.IndustryClassificationID
                                         WHERE mic.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
                                         ORDER BY mic.CoreIndustryIndicator DESC
                                  )SUPPLIERINDUSTRY
			where SUPPLIERINDUSTRY.CoreIndustryIndicator = 1



END

ELSE
BEGIN

SET @provinceid = (SELECT PROVINCEid FROM MDProvince where  name = @Province)

INSERT INTO [dbo].[DataExtractSSIS]
           ([SupplierNumber]
           ,[SupplierRequestNumber]
           ,[LegalName]
           ,[TradingName]
           ,[SACompanyNumber]
           ,[SAIDNumber]
           ,[ForeignIDNumber]
           ,[ForeignPassportNumber]
           ,[ForeignCompanyRegistrationNumber]
           ,[Country]
           ,[Province]
           ,[IndustryClassification]
           ,[CreatedDate]
           ,[CellphoneNumber]
           ,[TelephoneNumber]
           ,[EmailAddress]
           ,[Name]
           ,[Surname]
           ,[Suburb]
           ,[CommodityFamilies]
           ,[IncomeTaxNumber]
           ,[PAYENumber]
           ,[VATNumber]
           ,[AccountHolder]
           ,[AccountNumber]
           ,[BranchName]
           ,[BranchNumber]
		   ,[NonProfitOrganisationNumber]
		   ,SATrustRegistrationNumber
		   ,ForeignTrustRegistrationNumber
		   ,WorkPermitNumber
	       ,UniqueRegistrationReferenceNumber
		   ,TaxValidationResponce
		   ,City
		   ,BBBEEStatusLevelContribution
		   ,BBBEERecognitionPercentage
		    ,[IsActive]
           ,[SupplierState])
SELECT DISTINCT
			SI.SupplierNumber,
			'' AS SupplierRequestNumber,
			SD.LegalName,
			SD.TradingName,
			SD.SACompanyNumber,
			SD.SAIDNumber,
			SD.ForeignIDNumber,
			SD.ForeignPassportNumber,
			SD.ForeignCompanyRegistrationNumber,
			SUPPLIERADDRESS.Country,
			SUPPLIERADDRESS.Province,
			SUPPLIERINDUSTRY.IndustryClassification,
			SD.CreatedDate,
			SUPPLIERCONTACT.CellphoneNumber,
			SUPPLIERCONTACT.TelephoneNumber,
			SUPPLIERCONTACT.EmailAddress,
			SUPPLIERCONTACT.Name,
			SUPPLIERCONTACT.Surname,
			SUPPLIERADDRESS.[Suburb],
			NULL AS CommoditySegments,
			--		(SELECT   mdcf.Name +',' AS [text()]
			--		from [dbo].[MasterCommodity] mc
			--		inner join [dbo].[MasterCommodityGroup] mcg
			--		on mc.MasterCommodityID = mcg.MasterCommodityID
			--		inner join [dbo].[MasterCommodityGroupItem] mcgi
			--		on mcgi.MasterCommodityGroupID = mcg.MasterCommodityGroupID
			--		inner join LinkMasterSupplierCommodity lmsc
			--		on lmsc.MasterCommodityID = mcg.MasterCommodityID
			--		inner join MDCommodity mdc
			--		on mcgi.CommodityID = mdc.CommodityID
			--		inner join MDCommodityClass mdcc
			--		on mdcc.CommodityClassID = mdc.ClassID
			--		inner join MDCommodityFamily mdcf
			--		on mdcf.CommodityFamilyID = mdcc.FamilyID
			--		and lmsc.MasterSupplierIdentificationID = 55
			--		group by lmsc.MasterSupplierIdentificationID,mdcf.Name
			--For XML PATH ('') ) AS CommodityFamilies,			
			(Select TOP 1 CASE WHEN a.IncomeTaxNumber = '' THEN NULL ELSE a.IncomeTaxNumber END AS IncomeTaxNumber
				 FROM MasterTax a   WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b   WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS IncomeTaxNumber,
			(
			Select TOP 1 CASE WHEN a.PAYENumber = '' THEN NULL ELSE a.PAYENumber END AS PAYENumber
				 FROM MasterTax a   WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b   WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS PAYENumber,
			(
			Select TOP 1 CASE WHEN a.VATNumber = '' THEN NULL ELSE a.VATNumber END AS VATNumber
				 FROM MasterTax a  WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b  WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
				 WHERE @IncludeTax = 1
			
			) AS VATNumber,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.AccountHolder END AS AccountHolder,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.AccountNumber END AS AccountNumber ,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.BranchName END AS BranchName,
			CASE WHEN SUPPLIERBANK.BankVerificationStatusID <>4 then NULL ELSE SUPPLIERBANK.BranchNumber END AS BranchNumber,
			SD.[NonProfitOrganisationNumber],
			SD.SATrustRegistrationNumber,
			SD.ForeignTrustRegistrationNumber,
			SD.WorkPermitNumber,
			SI.SupplierRegistrationSecurityNumber AS UniqueRegistrationReferenceNumber,
			(Select TOP 1 a.ValidationResponse 
				 FROM MasterTax a  WITH (NOLOCK)
				 INNER JOIN LinkMasterSupplierTax b  WITH (NOLOCK)
				 ON b.MasterTaxID = a.MasterTaxID
				 AND b.MasterSupplierID = SI.MasterSupplierIdentificationID
				 AND @IncludeTax = 1
				 WHERE @IncludeTax = 1
			
			) AS TaxValidationResponce,
			SUPPLIERADDRESS.name as City,

			(Select TOP 1 mdslc.Name 
				FROM MasterBBBEEDetails mdbeed 
				inner join LinkMasterSupplierBBBEEDetails lmdbeed
				on lmdbeed.MasterBBBEEDetailsID = mdbeed.MasterBBBEEDetailsID
				AND lmdbeed.MasterSupplierIdentificationID = si.MasterSupplierIdentificationID
				INNER JOIN MDBBBEEStatusLevelOfContributor mdslc
				ON mdslc.BBBEEStatusLevelOfContributorID = mdbeed.BBBEEStatusLevelOfContributorID
			
			) AS BBBEEStatusLevelContribution,
			(Select TOP 1 mdslc.RecognitionPercentages 
				FROM MasterBBBEEDetails mdbeed 
				inner join LinkMasterSupplierBBBEEDetails lmdbeed
				on lmdbeed.MasterBBBEEDetailsID = mdbeed.MasterBBBEEDetailsID
				AND lmdbeed.MasterSupplierIdentificationID = si.MasterSupplierIdentificationID
				INNER JOIN MDBBBEEStatusLevelOfContributor mdslc
				ON mdslc.BBBEEStatusLevelOfContributorID = mdbeed.BBBEEStatusLevelOfContributorID
			
			) AS BBBEERecognitionPercentage
			 
			,CASE WHEN si.IsActive = 1 THEN 'Yes' WHEN si.IsActive = 0 THEN 'No' END
			,smdst.Name
	FROM
                    MasterSupplierIdentification SI  WITH (NOLOCK)
                    -- SI Details
                    INNER JOIN MasterSupplierDetail SD  WITH (NOLOCK)
                           ON SI.MasterSupplierIdentificationID = SD.MasterSupplierIdentificationID
                    INNER JOIN MDSupplierState smdst ON smdst.SupplierStateID = SI.SupplierStateID
                    -- SI Address
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 SupplierNumber, mdcit.name, c.name Country, p.name as Province, mdsub.Name as Suburb FROM LinkMasterSupplierAddress LA
                                         INNER JOIN MasterAddress MA ON MA.MasterAddressID=LA.MasterAddressID
                                         INNER JOIN MDProvince P  WITH (NOLOCK) ON P.ProvinceID = ma.ProvinceID
                                         INNER JOIN MDCountry C  WITH (NOLOCK) ON C.CountryID = MA.CountryID
                                         INNER JOIN MDSuburb mdsub WITH (NOLOCK) ON mdsub.SuburbID = MA.SuburbID
                                         INNER JOIN MDCity mdcit WITH (NOLOCK) ON mdsub.CityID = mdcit.CityID
                                         WHERE LA.MasterSupplierID=SI.MasterSupplierIdentificationID
                                         ORDER BY MA.IsPreferred ASC
                                  )SUPPLIERADDRESS
                    
             --     SI Contact
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber , mc.CellphoneNumber, mc.TelephoneNumber, mc.EmailAddress, mc.name, mc.Surname FROM LinkMasterSupplierContact LMC  WITH (NOLOCK)
                                         INNER JOIN MasterContact MC WITH (NOLOCK) ON MC.MasterContactID = LMC.MasterContactID
                        WHERE LMC.MasterSupplierID = SI.MasterSupplierIdentificationID
                                         ORDER BY MC.IsPreferred ASC
                                  )SUPPLIERCONTACT
                                  ----   SI User
                                  OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber FROM LinkMasterSupplierUser LMSU
                                         INNER JOIN [USER] U ON U.UserID=LMSU.UserID
                                         WHERE LMSU.MasterSupplierIdentificationID=SI.MasterSupplierIdentificationID
                                                AND lmsu.RoleID NOT IN (8,9,5,1)
                                                AND U.IsActive=1
                                                ORDER BY LMSU.UserID
                                  )SUPPLIERUSER
                    -- Bank
                    OUTER APPLY
                                  (
                                         SELECT TOP 1 si.SupplierNumber , mdbv.BankVerificationStatusID 
										 ,mba.AccountHolder
										 ,mba.AccountNumber
										 ,mba.BranchName 
										 ,mba.BranchNumber 
										 FROM LinkMasterBankAccount lmba WITH (NOLOCK)
                                         INNER JOIN MasterBankAccount mba WITH (NOLOCK) ON mba.MasterBankAccountID = lmba.MasterBankAccountID 
                                         INNER JOIN MDBankVerificationStatus mdbv WITH (NOLOCK) ON mdbv.BankVerificationStatusID = mba.BankVerificationStatusID 
                                         WHERE lmba.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
                                                AND mdbv.IsActive = 1                   
                                         ORDER BY mba.IsPreferredAccount DESC
                    
                                  )SUPPLIERBANK
             --     MD Province
                    OUTER APPLY
                                  (
                                         SELECT TOP 1 IC.Name as IndustryClassification, * FROM MasterIndustryClassification mic   
                                         INNER JOIN MDIndustryClassification IC   WITH (NOLOCK) ON mic.MDIndustryClassificationID = IC.IndustryClassificationID
                                         WHERE mic.MasterSupplierIdentificationID = SI.MasterSupplierIdentificationID
                                         ORDER BY mic.CoreIndustryIndicator DESC
                                  )SUPPLIERINDUSTRY
			where SUPPLIERINDUSTRY.CoreIndustryIndicator = 1
END

END
GO
