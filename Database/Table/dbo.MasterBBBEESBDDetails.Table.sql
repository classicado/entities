USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEESBDDetails]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEESBDDetails](
	[MasterBBBEESBDDetailsID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
	[IsStartupEnterprise] [bit] NOT NULL,
	[AnnualTurnover] [numeric](18, 2) NOT NULL,
	[FinancialYear] [int] NOT NULL,
	[GrossAssetValue] [numeric](18, 2) NOT NULL,
	[IsPastContractOrganStateTerminated] [bit] NOT NULL,
	[PastContractOrganStateTerminatedDescription] [varchar](500) NOT NULL,
	[IsPastBusinessExistDifferentName] [bit] NOT NULL,
	[PastBusinessExistRegistrationNumber] [varchar](100) NOT NULL,
	[IsNPBTMoreThan25PercAnnualTurnover] [bit] NOT NULL,
	[Is25PercSalesFromLocalSupplier] [bit] NOT NULL,
	[Is50PercJobsCreatedBlack] [bit] NOT NULL,
	[Is25PercRawMaterialTransformation] [bit] NOT NULL,
	[Is12DaysAnumAssistingBenificiaries] [bit] NOT NULL,
	[Is85PercLabourCostSAEmp] [bit] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[FinancialYearEndDate] [datetime] NULL,
	[FinancialYearStartDate] [datetime] NOT NULL,
	[PastBusinessBusinessStatusID] [int] NULL,
	[PastBusinessCountryOfOriginID] [int] NULL,
	[PastBusinessForeignCompanyRegistrationNumber] [varchar](50) NULL,
	[PastBusinessForeignIDNumber] [varchar](50) NULL,
	[PastBusinessForeignPassportNumber] [varchar](50) NULL,
	[PastBusinessForeignTrustRegistrationNumber] [varchar](50) NULL,
	[PastBusinessGovernmentTypeID] [int] NULL,
	[PastBusinessIDTypeID] [int] NULL,
	[PastBusinessLegalName] [varchar](500) NULL,
	[PastBusinessSACompanyNumber] [varchar](50) NULL,
	[PastBusinessSAIDNumber] [varchar](50) NULL,
	[PastBusinessSATrustRegistrationNumber] [varchar](50) NULL,
	[PastBusinessSupplierClassificationID] [int] NULL,
	[PastBusinessSupplierSubClassificationID] [int] NULL,
	[PastBusinessWorkPermitNumber] [varchar](50) NULL,
	[IsEME] [bit] NULL,
	[IsScoredAsGeneric] [bit] NULL,
	[IsScoredAsQSE] [bit] NULL,
 CONSTRAINT [PK_MasterBBBEESBDDetails] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEESBDDetailsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEESBDDetails]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEESBDDetails_MasterBBBEEDetails] FOREIGN KEY([MasterBBBEEDetailsID])
REFERENCES [dbo].[MasterBBBEEDetails] ([MasterBBBEEDetailsID])
GO
ALTER TABLE [dbo].[MasterBBBEESBDDetails] CHECK CONSTRAINT [FK_MasterBBBEESBDDetails_MasterBBBEEDetails]
GO
