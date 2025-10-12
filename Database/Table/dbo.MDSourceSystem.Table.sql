USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSourceSystem]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSourceSystem](
	[SourceSystemID] [int] NOT NULL,
	[Code] [varchar](50) NULL,
	[Name] [varchar](50) NULL,
	[IsActive] [bit] NULL,
	[EffectiveDate] [datetime] NULL,
	[EventCode] [varchar](50) NULL,
 CONSTRAINT [PK_MDSourceSystem] PRIMARY KEY CLUSTERED 
(
	[SourceSystemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDSourceSystem_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDSourceSystem_TrackChanges] ON [dbo].[MDSourceSystem]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[EventCode]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
