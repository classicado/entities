USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DataExtractSSIS]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DataExtractSSIS](
	[SupplierNumber] [nvarchar](max) NULL,
	[SupplierRequestNumber] [nvarchar](max) NULL,
	[LegalName] [nvarchar](max) NULL,
	[TradingName] [nvarchar](max) NULL,
	[SACompanyNumber] [nvarchar](max) NULL,
	[SAIDNumber] [nvarchar](max) NULL,
	[ForeignIDNumber] [nvarchar](max) NULL,
	[ForeignPassportNumber] [nvarchar](max) NULL,
	[ForeignCompanyRegistrationNumber] [nvarchar](max) NULL,
	[Country] [nvarchar](max) NULL,
	[Province] [nvarchar](max) NULL,
	[IndustryClassification] [nvarchar](max) NULL,
	[CreatedDate] [nvarchar](max) NULL,
	[CellphoneNumber] [nvarchar](max) NULL,
	[TelephoneNumber] [nvarchar](max) NULL,
	[EmailAddress] [nvarchar](max) NULL,
	[Name] [nvarchar](max) NULL,
	[Surname] [nvarchar](max) NULL,
	[Suburb] [nvarchar](max) NULL,
	[CommodityFamilies] [nvarchar](max) NULL,
	[IncomeTaxNumber] [nvarchar](max) NULL,
	[PAYENumber] [nvarchar](max) NULL,
	[VATNumber] [nvarchar](max) NULL,
	[AccountHolder] [nvarchar](max) NULL,
	[AccountNumber] [nvarchar](max) NULL,
	[BranchName] [nvarchar](max) NULL,
	[BranchNumber] [nvarchar](max) NULL,
	[NonProfitOrganisationNumber] [nvarchar](max) NULL,
	[BBBEERecognitionPercentage] [nvarchar](max) NULL,
	[BBBEEStatusLevelContribution] [nvarchar](max) NULL,
	[City] [nvarchar](max) NULL,
	[ForeignTrustRegistrationNumber] [nvarchar](max) NULL,
	[SATrustRegistrationNumber] [nvarchar](max) NULL,
	[TaxValidationResponce] [nvarchar](max) NULL,
	[UniqueRegistrationReferenceNumber] [nvarchar](max) NULL,
	[WorkPermitNumber] [nvarchar](max) NULL,
	[IsActive] [nvarchar](11) NULL,
	[SupplierState] [nvarchar](400) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
