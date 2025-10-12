USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDDirectorStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDDirectorStatus](
	[DirectorStatusID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDDirectorStatus] PRIMARY KEY CLUSTERED 
(
	[DirectorStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDDirectorStatus_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDDirectorStatus_TrackChanges] ON [dbo].[MDDirectorStatus]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MDDirectorStatus_DirectorStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MDDirectorStatus_DirectorStatusID] ON [dbo].[MDDirectorStatus]
(
	[DirectorStatusID] ASC
)
INCLUDE([IsActive]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDDirectorStatus] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDDirectorStatus] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
