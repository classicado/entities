USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SearchResults_old]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SearchResults_old](
	[UserID] [int] NOT NULL,
	[RowNumber] [bigint] NOT NULL,
	[SearchDateTime] [datetime] NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](20) NOT NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](500) NULL,
	[Name] [varchar](150) NULL,
	[Surname] [varchar](150) NULL,
	[EmailAddress] [varchar](150) NULL,
	[CellphoneNumber] [varchar](30) NULL,
	[RestrictedSupplier] [bit] NULL,
	[LocalAddress] [bit] NULL,
	[RegistrationCode] [uniqueidentifier] NULL,
	[TaxStatus] [bit] NULL,
	[Restricted] [bit] NULL,
	[Active] [bit] NULL,
	[InBusiness] [int] NULL,
	[AddToReport] [bit] NOT NULL,
	[LocalPreferredAddress] [bit] NULL
) ON [PRIMARY]
GO
/****** Object:  Index [CIX_SearchResults_RowNumber_UserID]    Script Date: 2025-10-12 12:09:40 PM ******/
CREATE CLUSTERED INDEX [CIX_SearchResults_RowNumber_UserID] ON [dbo].[SearchResults_old]
(
	[UserID] ASC,
	[RowNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SearchResults_old] ADD  DEFAULT ((0)) FOR [AddToReport]
GO
