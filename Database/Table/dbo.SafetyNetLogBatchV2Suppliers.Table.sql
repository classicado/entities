USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SafetyNetLogBatchV2Suppliers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SafetyNetLogBatchV2Suppliers](
	[SafetyNetLogBatchV2SupplierID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[LogID] [int] NOT NULL,
	[LineIdentifier] [varchar](max) NULL,
	[SupplierNumber] [varchar](20) NOT NULL,
	[Group] [varchar](max) NULL,
	[DepartmentCode] [varchar](max) NULL,
	[Title] [varchar](max) NULL,
	[Initials] [varchar](max) NULL,
	[FirstName] [varchar](max) NULL,
	[LastNameLegalName] [varchar](max) NULL,
	[IDNumber] [varchar](max) NULL,
	[VatNumber] [varchar](max) NULL,
	[TaxNumber] [varchar](max) NULL,
	[PhoneNumber] [varchar](max) NULL,
	[CellNumber] [varchar](max) NULL,
	[EmailAddress] [varchar](max) NULL,
	[SupplierStatus] [varchar](max) NULL,
	[ExportBatchNumber] [varchar](max) NULL,
	[OoSNumber] [varchar](max) NULL,
	[OoSType] [varchar](max) NULL,
	[SupplierType] [varchar](max) NULL,
 CONSTRAINT [PK_SafetyNetLogBatchV2Suppliers] PRIMARY KEY CLUSTERED 
(
	[SafetyNetLogBatchV2SupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [ix_SafetyNetLogBatchV2Suppliers_20230720_2F36]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_SafetyNetLogBatchV2Suppliers_20230720_2F36] ON [dbo].[SafetyNetLogBatchV2Suppliers]
(
	[LogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_SafetyNetLogBatchV2Suppliers_20230720_71C7]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_SafetyNetLogBatchV2Suppliers_20230720_71C7] ON [dbo].[SafetyNetLogBatchV2Suppliers]
(
	[LogID] ASC
)
INCLUDE([SupplierNumber],[Title],[Initials],[FirstName],[LastNameLegalName],[IDNumber],[SupplierStatus]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SafetyNetLogBatchV2Suppliers_SupplierNumber_IX]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [SafetyNetLogBatchV2Suppliers_SupplierNumber_IX] ON [dbo].[SafetyNetLogBatchV2Suppliers]
(
	[SupplierNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
