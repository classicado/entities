USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOwnershipNonNatural]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOwnershipNonNatural](
	[MasterOwnershipNonNaturalID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](50) NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SharesInterestPercentage] [numeric](18, 2) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[AccountingOfficerInternalIdentificationNumber] [varchar](50) NULL,
	[BusinessStatusID] [varchar](50) NULL,
	[ForeignCompanyRegistrationNumber] [varchar](50) NULL,
	[ForeignTrustRegistrationNumber] [varchar](50) NULL,
	[GovernmentTypeID] [varchar](50) NULL,
	[IDTypeID] [int] NULL,
	[InternationalSecuritiesIdentificationNumber] [varchar](50) NULL,
	[NonProfitOrganisationNumber] [varchar](500) NULL,
	[OoSIDNumber] [varchar](50) NULL,
	[SACompanyNumber] [varchar](50) NULL,
	[SAIDNumber] [varchar](50) NULL,
	[SATrustRegistrationNumber] [varchar](50) NULL,
	[SupplierClassificationID] [int] NULL,
	[SupplierSubClassificationID] [int] NULL,
 CONSTRAINT [PK_MasterOwnershipNonNatural] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipNonNaturalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterOwnershipNonNatural] ADD  CONSTRAINT [DF__MasterOwn__Share__3DBB16F3]  DEFAULT ((0)) FOR [SharesInterestPercentage]
GO
