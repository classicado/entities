USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDInterfaceTrackingStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDInterfaceTrackingStatus](
	[InterfaceTrackingStatusID] [int] NOT NULL,
	[Name] [varchar](200) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[EventCode] [varchar](500) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDInterfaceTrackingStatus] PRIMARY KEY CLUSTERED 
(
	[InterfaceTrackingStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDInterfaceTrackingStatus_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDInterfaceTrackingStatus_TrackChanges] ON [dbo].[MDInterfaceTrackingStatus]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[EventCode]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDInterfaceTrackingStatus] ADD  CONSTRAINT [DF_MDInterfaceTrackingStatus_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDInterfaceTrackingStatus] ADD  CONSTRAINT [DF_MDInterfaceTrackingStatus_EffectiveDate]  DEFAULT (getdate()) FOR [EffectiveDate]
GO
