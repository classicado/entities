USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSupplierSubClassification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSupplierSubClassification](
	[SupplierSubClassificationID] [int] NOT NULL,
	[Name] [varchar](70) NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[AllowInternationalCell] [bit] NOT NULL,
	[AllowInternationalID] [bit] NOT NULL,
	[EventCode] [varchar](500) NULL,
 CONSTRAINT [PK_MDSupplierSubClassification] PRIMARY KEY CLUSTERED 
(
	[SupplierSubClassificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDSupplierSubClassification_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDSupplierSubClassification_TrackChanges] ON [dbo].[MDSupplierSubClassification]
(
	[Name] ASC
)
INCLUDE([Code],[EventCode],[IsActive],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDSupplierSubClassification] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDSupplierSubClassification] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDSupplierSubClassification] ADD  DEFAULT ((0)) FOR [AllowInternationalCell]
GO
ALTER TABLE [dbo].[MDSupplierSubClassification] ADD  DEFAULT ((0)) FOR [AllowInternationalID]
GO
