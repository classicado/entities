USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierBulkFileXMLLastWriteDatesV3]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierBulkFileXMLLastWriteDatesV3](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierIdentification] [datetime] NULL,
	[Accreditations] [datetime] NULL,
	[Addresses] [datetime] NULL,
	[Associations] [datetime] NULL,
	[BankAccount] [datetime] NULL,
	[Commodities] [datetime] NULL,
	[Contacts] [datetime] NULL,
	[IndustryClassifications] [datetime] NULL,
	[Directors] [datetime] NULL,
	[OwnershipNonNaturals] [datetime] NULL,
	[Tax] [datetime] NULL,
	[BBBEE] [datetime] NULL,
 CONSTRAINT [PK_SupplierBulkFileXMLLastWriteDatesV3] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
