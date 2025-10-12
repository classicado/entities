USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSupplierClassification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSupplierClassification](
	[SupplierClassificationID] [int] NOT NULL,
	[Name] [varchar](50) NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[AllowInternationalCell] [bit] NOT NULL,
	[AllowInternationalID] [bit] NOT NULL,
 CONSTRAINT [PK_MDSupplierClassification] PRIMARY KEY CLUSTERED 
(
	[SupplierClassificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDSupplierClassification_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDSupplierClassification_TrackChanges] ON [dbo].[MDSupplierClassification]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDSupplierClassification] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDSupplierClassification] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDSupplierClassification] ADD  DEFAULT ((0)) FOR [AllowInternationalCell]
GO
ALTER TABLE [dbo].[MDSupplierClassification] ADD  DEFAULT ((0)) FOR [AllowInternationalID]
GO
