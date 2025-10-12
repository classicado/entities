USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierIdentification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierIdentification](
	[MasterSupplierIdentificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SupplierInactiveReason] [varchar](60) NULL,
	[IsAssociated] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[SupplierInactiveDate] [datetime] NULL,
	[CreateUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[SupplierRegistrationSecurityNumber] [uniqueidentifier] NOT NULL,
	[HaveBankAccount] [bit] NOT NULL,
	[SupplierStateID] [int] NOT NULL,
	[TmpExpiryDate] [datetime] NOT NULL,
	[TmpExtendReason] [varchar](100) NOT NULL,
	[PMGSupplierStatus] [varchar](5) NULL,
 CONSTRAINT [PK_SupplierMaster] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UNQ__MasterSupplierIdentification__SupplierNumber] UNIQUE NONCLUSTERED 
(
	[SupplierNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INDEX_MasterSupplierIdentification]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterSupplierIdentification] ON [dbo].[MasterSupplierIdentification]
(
	[MasterSupplierIdentificationID] ASC,
	[SupplierNumber] ASC,
	[SupplierStateID] ASC,
	[IsActive] ASC
)
INCLUDE([SupplierRegistrationSecurityNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterSupplierIdentification_CreatedDate_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterSupplierIdentification_CreatedDate_] ON [dbo].[MasterSupplierIdentification]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([CreatedDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_CreatedDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_CreatedDate] ON [dbo].[MasterSupplierIdentification]
(
	[CreatedDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_EditDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_EditDate] ON [dbo].[MasterSupplierIdentification]
(
	[EditDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_IsActive_HaveBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_IsActive_HaveBankAccount] ON [dbo].[MasterSupplierIdentification]
(
	[IsActive] ASC,
	[HaveBankAccount] ASC
)
INCLUDE([SupplierNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierIdentification_IsActive_SupplierNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_IsActive_SupplierNumber] ON [dbo].[MasterSupplierIdentification]
(
	[IsActive] ASC,
	[SupplierNumber] ASC
)
INCLUDE([SupplierRegistrationSecurityNumber],[SupplierStateID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_IsActive_SupplierStateID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_IsActive_SupplierStateID] ON [dbo].[MasterSupplierIdentification]
(
	[IsActive] ASC,
	[SupplierStateID] ASC
)
INCLUDE([SupplierNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_IsActive_SupplierStateID_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_IsActive_SupplierStateID_2] ON [dbo].[MasterSupplierIdentification]
(
	[IsActive] ASC,
	[SupplierStateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_Performance]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_Performance] ON [dbo].[MasterSupplierIdentification]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([SupplierNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierIdentification_SupplierNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_SupplierNumber] ON [dbo].[MasterSupplierIdentification]
(
	[SupplierNumber] ASC
)
INCLUDE([MasterSupplierIdentificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierIdentification_SupplierNumber_PMGSupplierStatus_EditDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_SupplierNumber_PMGSupplierStatus_EditDate] ON [dbo].[MasterSupplierIdentification]
(
	[SupplierNumber] ASC
)
INCLUDE([PMGSupplierStatus],[EditDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierIdentification_SupplierStateID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierIdentification_SupplierStateID] ON [dbo].[MasterSupplierIdentification]
(
	[SupplierStateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [ix_SupplierNumber_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_SupplierNumber_Includes] ON [dbo].[MasterSupplierIdentification]
(
	[SupplierNumber] ASC
)
INCLUDE([IsActive],[MasterSupplierIdentificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ((0)) FOR [IsAssociated]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT (newid()) FOR [SupplierRegistrationSecurityNumber]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ((0)) FOR [HaveBankAccount]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ((0)) FOR [SupplierStateID]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ('1900-01-01') FOR [TmpExpiryDate]
GO
ALTER TABLE [dbo].[MasterSupplierIdentification] ADD  DEFAULT ('') FOR [TmpExtendReason]
GO
