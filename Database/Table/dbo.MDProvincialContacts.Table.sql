USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDProvincialContacts]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDProvincialContacts](
	[ProvincialContactID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[ProvinceID] [int] NULL,
	[Name] [varchar](350) NOT NULL,
	[Email] [varchar](50) NOT NULL,
	[TelephoneNumber] [varchar](50) NULL,
	[FaxNumber] [varchar](50) NULL,
	[CellphoneNumber] [varchar](50) NULL,
	[Description] [varchar](250) NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_ProvincialContacts] PRIMARY KEY CLUSTERED 
(
	[ProvincialContactID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDProvincialContacts_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDProvincialContacts_TrackChanges] ON [dbo].[MDProvincialContacts]
(
	[Name] ASC
)
INCLUDE([EffectiveDate],[IsActive],[Email],[ProvinceID],[TelephoneNumber],[FaxNumber],[CellphoneNumber],[Description]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDProvincialContacts] ADD  DEFAULT (getdate()) FOR [EffectiveDate]
GO
