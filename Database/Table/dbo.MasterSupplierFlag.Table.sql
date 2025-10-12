USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierFlag]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierFlag](
	[MasterSupplierFlagID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SupplierFlagTypeID] [int] NOT NULL,
	[Value] [bit] NOT NULL,
	[MasterSubsetID] [int] NULL,
	[SubsetID] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUser] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[LastValidationDate] [datetime] NOT NULL,
	[RestrictionReason] [nvarchar](max) NULL,
	[RemoveReason] [nvarchar](max) NULL,
 CONSTRAINT [PK_MasterSupplierFlag] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierFlagID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterSupplierFlag_SupplierFlagTypeID_MasterSubsetID_SubsetID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterSupplierFlag_SupplierFlagTypeID_MasterSubsetID_SubsetID] ON [dbo].[MasterSupplierFlag]
(
	[SupplierFlagTypeID] ASC,
	[MasterSubsetID] ASC,
	[SubsetID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterSubsetID_SubsetID_SupplierFlagTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterSubsetID_SubsetID_SupplierFlagTypeID] ON [dbo].[MasterSupplierFlag]
(
	[MasterSubsetID] ASC,
	[SubsetID] ASC,
	[SupplierFlagTypeID] ASC
)
INCLUDE([MasterSupplierFlagID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterSupplierFlag_MasterSubsetID_SubsetID_MasterSupplierFlagIDSupplierFlagTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterSupplierFlag_MasterSubsetID_SubsetID_MasterSupplierFlagIDSupplierFlagTypeID] ON [dbo].[MasterSupplierFlag]
(
	[MasterSubsetID] ASC,
	[SubsetID] ASC,
	[MasterSupplierFlagID] ASC,
	[SupplierFlagTypeID] ASC
)
INCLUDE([Value],[IsActive],[EditDate],[EditUser],[CreatedDate],[CreatedUserID],[LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierFlag_SupplierFlagTypeID_IsActive_LastValidationDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierFlag_SupplierFlagTypeID_IsActive_LastValidationDate] ON [dbo].[MasterSupplierFlag]
(
	[SupplierFlagTypeID] ASC,
	[IsActive] ASC,
	[LastValidationDate] ASC
)
INCLUDE([MasterSubsetID],[SubsetID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierFlag_SupplierFlagTypeID_SubsetID_IsActive_LastValidationDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierFlag_SupplierFlagTypeID_SubsetID_IsActive_LastValidationDate] ON [dbo].[MasterSupplierFlag]
(
	[SupplierFlagTypeID] ASC,
	[SubsetID] ASC,
	[IsActive] ASC,
	[LastValidationDate] ASC
)
INCLUDE([MasterSubsetID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierFlag_SupplierFlagTypeID_SubsetID_LastValidationDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierFlag_SupplierFlagTypeID_SubsetID_LastValidationDate] ON [dbo].[MasterSupplierFlag]
(
	[SupplierFlagTypeID] ASC,
	[SubsetID] ASC,
	[LastValidationDate] ASC
)
INCLUDE([MasterSubsetID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierFlag_Value_SubsetID_IsActive]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierFlag_Value_SubsetID_IsActive] ON [dbo].[MasterSupplierFlag]
(
	[Value] ASC,
	[SubsetID] ASC,
	[IsActive] ASC
)
INCLUDE([SupplierFlagTypeID],[MasterSubsetID],[LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterSupplierFlag_SubsetID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterSupplierFlag_SubsetID] ON [dbo].[MasterSupplierFlag]
(
	[SubsetID] ASC
)
INCLUDE([SupplierFlagTypeID],[Value],[MasterSubsetID],[LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierFlag] ADD  DEFAULT ('1900/01/01') FOR [LastValidationDate]
GO
