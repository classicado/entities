USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DailySupplierData]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DailySupplierData](
	[DailySupplierDataID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SupplierCreatedDate] [datetime] NULL,
	[SupplierEditDate] [datetime] NULL,
	[CommodityBulkFileXMLV1] [varchar](50) NULL,
	[CommodityBulkFileXMLV2] [varchar](50) NULL,
	[SupplierIdentificationEditDate] [datetime] NULL,
	[AccreditationsEditDate] [datetime] NULL,
	[AddressesEditDate] [datetime] NULL,
	[AssociationsEditDate] [datetime] NULL,
	[BankAccountEditDate] [datetime] NULL,
	[CommoditiesEditDate] [datetime] NULL,
	[ContactsEditDate] [datetime] NULL,
	[IndustryClassificationEditDate] [datetime] NULL,
	[DirectorsEditDate] [datetime] NULL,
	[OwnershipNonNaturalsEditDate] [datetime] NULL,
	[TaxEditDate] [datetime] NULL,
	[BBBEEEditDate] [datetime] NULL,
 CONSTRAINT [PK_DailySupplierData] PRIMARY KEY CLUSTERED 
(
	[DailySupplierDataID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
