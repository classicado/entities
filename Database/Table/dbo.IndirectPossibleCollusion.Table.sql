USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[IndirectPossibleCollusion]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IndirectPossibleCollusion](
	[IndirectPossibleCollusionId] [int] IDENTITY(1,1) NOT NULL,
	[IDTypeID] [int] NULL,
	[MasterOwnershipID] [int] NULL,
	[SupplierNumber] [varchar](100) NULL,
	[Name] [varchar](500) NULL,
	[IDTypeDesc] [varchar](1000) NULL,
	[LegalName] [varchar](1000) NULL,
	[IDNumber] [varchar](500) NULL,
	[CreateDate] [datetime] NOT NULL,
	[EditeDate] [datetime] NULL,
	[Deleted] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[RFQId] [int] NOT NULL,
	[MasterSupplierIdentificationID] [int] NULL,
 CONSTRAINT [PK_IndirectPossibleCollusion] PRIMARY KEY CLUSTERED 
(
	[IndirectPossibleCollusionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_IndirectPossibleCollusion_RFQid_MasterSupplierIdentificationID_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_IndirectPossibleCollusion_RFQid_MasterSupplierIdentificationID_] ON [dbo].[IndirectPossibleCollusion]
(
	[RFQId] ASC,
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
