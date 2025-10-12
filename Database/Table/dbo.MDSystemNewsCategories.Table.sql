USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSystemNewsCategories]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSystemNewsCategories](
	[SystemNewsCategoryID] [int] NOT NULL,
	[Name] [varchar](200) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[IconUrl] [varchar](500) NOT NULL,
	[IconColorCode] [varchar](50) NOT NULL,
	[ShowFromAndToDate] [bit] NOT NULL,
	[PopulateSystemNotifications] [bit] NOT NULL,
 CONSTRAINT [PK_MDSystemNewsCategories] PRIMARY KEY CLUSTERED 
(
	[SystemNewsCategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDSystemNewsCategories_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDSystemNewsCategories_TrackChanges] ON [dbo].[MDSystemNewsCategories]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[IconUrl],[IconColorCode],[ShowFromAndToDate],[PopulateSystemNotifications]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDSystemNewsCategories] ADD  CONSTRAINT [DF_MDSystemNewsCategories_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDSystemNewsCategories] ADD  CONSTRAINT [DF_MDSystemNewsCategories_EffectiveDate]  DEFAULT (getdate()) FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDSystemNewsCategories] ADD  CONSTRAINT [DF_MDSystemNewsCategories_ShowFromAndToDate]  DEFAULT ((0)) FOR [ShowFromAndToDate]
GO
ALTER TABLE [dbo].[MDSystemNewsCategories] ADD  CONSTRAINT [DF_MDSystemNewsCategories_PopulateSystemNotifications]  DEFAULT ((0)) FOR [PopulateSystemNotifications]
GO
