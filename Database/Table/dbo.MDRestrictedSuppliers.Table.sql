USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDRestrictedSuppliers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDRestrictedSuppliers](
	[Name] [varchar](200) NOT NULL,
	[Code] [varchar](5) NULL,
	[IdentificationNumber] [varchar](50) NOT NULL,
	[Reason] [varchar](500) NOT NULL,
	[PeriodFrom] [date] NULL,
	[PeriodTo] [date] NULL,
	[AuthorisedBy] [varchar](200) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[DataIssue] [bit] NULL,
	[EDitDate] [datetime] NULL,
	[RestrictedSupplierID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SupplierRestrictionID] [int] NULL,
	[RemoveReason] [nvarchar](max) NULL,
 CONSTRAINT [PK_MDRestrictedSuppliers] PRIMARY KEY CLUSTERED 
(
	[RestrictedSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDRestrictedSuppliers_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDRestrictedSuppliers_TrackChanges] ON [dbo].[MDRestrictedSuppliers]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[IdentificationNumber],[Reason],[PeriodFrom],[PeriodTo],[AuthorisedBy],[DataIssue],[EDitDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MDRestrictedSuppliers_IsActive]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MDRestrictedSuppliers_IsActive] ON [dbo].[MDRestrictedSuppliers]
(
	[IsActive] ASC
)
INCLUDE([EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MDRestrictedSuppliers_IsActive_PeriodTo]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MDRestrictedSuppliers_IsActive_PeriodTo] ON [dbo].[MDRestrictedSuppliers]
(
	[IsActive] ASC,
	[PeriodTo] ASC
)
INCLUDE([Name],[IdentificationNumber],[Reason],[PeriodFrom],[AuthorisedBy],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [MIS_IX_MDRestrictedSuppliers_IdentificationNumber_IsActive_PeriodTo]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MDRestrictedSuppliers_IdentificationNumber_IsActive_PeriodTo] ON [dbo].[MDRestrictedSuppliers]
(
	[IdentificationNumber] ASC,
	[IsActive] ASC,
	[PeriodTo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDRestrictedSuppliers] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDRestrictedSuppliers] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
