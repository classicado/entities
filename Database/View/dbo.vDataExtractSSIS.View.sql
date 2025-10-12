USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vDataExtractSSIS]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[vDataExtractSSIS]
as

SELECT [SupplierNumber],[SupplierRequestNumber],[LegalName],[TradingName],[SACompanyNumber],[SAIDNumber],
[ForeignIDNumber],[ForeignPassportNumber],[ForeignCompanyRegistrationNumber],SATrustRegistrationNumber,
ForeignTrustRegistrationNumber,WorkPermitNumber,[NonProfitOrganisationNumber],[IndustryClassification],
[CreatedDate],[Country],[Province],[City],[Suburb],[Name],[Surname],[CellphoneNumber],[TelephoneNumber]
,[EmailAddress],TaxValidationResponce,BBBEEStatusLevelContribution,BBBEERecognitionPercentage
,[IsActive],[SupplierState] FROM [dbo].[DataExtractSSIS]
GO
