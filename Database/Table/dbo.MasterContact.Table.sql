USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterContact]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterContact](
	[MasterContactID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[ContactTypeID] [int] NULL,
	[PreferredCommunicationMethodID] [int] NOT NULL,
	[IsPreferred] [bit] NOT NULL,
	[Name] [varchar](500) NULL,
	[Surname] [varchar](500) NULL,
	[EmailAddress] [varchar](500) NULL,
	[TelephoneNumber] [varchar](50) NULL,
	[CellphoneNumber] [varchar](50) NULL,
	[FaxNumber] [varchar](50) NULL,
	[TollFreeNumber] [varchar](50) NULL,
	[WebsiteAddress] [varchar](50) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[IDTypeID] [int] NULL,
	[SAIDNumber] [varchar](50) NULL,
	[ForeignIDNumber] [varchar](50) NULL,
	[ForeignPassportNumber] [varchar](50) NULL,
	[WorkPermit] [varchar](50) NULL,
	[PreferCellphone] [bit] NOT NULL,
	[PreferEmail] [bit] NOT NULL,
	[PreferTelephone] [bit] NOT NULL,
	[PreferFax] [bit] NOT NULL,
	[PreferPostal] [bit] NOT NULL,
	[PreferSMS] [bit] NOT NULL,
	[CSDUser] [bit] NULL,
	[FundingPartnerLegalName] [varchar](120) NULL,
	[IsPrivate] [bit] NOT NULL,
 CONSTRAINT [PK_MasterContact] PRIMARY KEY CLUSTERED 
(
	[MasterContactID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterContact_IsPreferred]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterContact_IsPreferred] ON [dbo].[MasterContact]
(
	[IsPreferred] ASC
)
INCLUDE([MasterContactID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterContact]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterContact] ON [dbo].[MasterContact]
(
	[MasterContactID] ASC,
	[IsPreferred] ASC
)
INCLUDE([Name],[Surname],[EmailAddress],[CellphoneNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_IsActive_IsPreferred_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_IsActive_IsPreferred_Includes] ON [dbo].[MasterContact]
(
	[IsActive] ASC,
	[IsPreferred] ASC
)
INCLUDE([CellphoneNumber],[EmailAddress],[MasterContactID],[TelephoneNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [ix_MasterContact_20230720_45E4]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterContact_20230720_45E4] ON [dbo].[MasterContact]
(
	[EmailAddress] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterContact_IsActive_IDTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterContact_IsActive_IDTypeID] ON [dbo].[MasterContact]
(
	[IsActive] ASC,
	[IDTypeID] ASC
)
INCLUDE([IsPreferred],[SAIDNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [NCI_MasterContact_SAIDNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_MasterContact_SAIDNumber] ON [dbo].[MasterContact]
(
	[SAIDNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterContact] ADD  DEFAULT ((0)) FOR [IsPreferred]
GO
ALTER TABLE [dbo].[MasterContact] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PreferCellphone]  DEFAULT ((0)) FOR [PreferCellphone]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PeferEmail]  DEFAULT ((0)) FOR [PreferEmail]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PreferTelephone]  DEFAULT ((0)) FOR [PreferTelephone]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PreferFax]  DEFAULT ((0)) FOR [PreferFax]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PreferPost]  DEFAULT ((0)) FOR [PreferPostal]
GO
ALTER TABLE [dbo].[MasterContact] ADD  CONSTRAINT [DF_MasterContact_PreferSMS]  DEFAULT ((0)) FOR [PreferSMS]
GO
ALTER TABLE [dbo].[MasterContact] ADD  DEFAULT ((0)) FOR [IsPrivate]
GO
ALTER TABLE [dbo].[MasterContact]  WITH NOCHECK ADD  CONSTRAINT [FK_MasterContact_MDContactType] FOREIGN KEY([ContactTypeID])
REFERENCES [dbo].[MDContactType] ([ContactTypeID])
GO
ALTER TABLE [dbo].[MasterContact] NOCHECK CONSTRAINT [FK_MasterContact_MDContactType]
GO
