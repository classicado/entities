USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDOrganOfState]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDOrganOfState](
	[OrganOfStateID] [int] NOT NULL,
	[Name] [varchar](250) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[ProvinceID] [int] NULL,
	[PFMASchedule] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDOrganOfState] PRIMARY KEY CLUSTERED 
(
	[OrganOfStateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDOrganOfState_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDOrganOfState_TrackChanges] ON [dbo].[MDOrganOfState]
(
	[Name] ASC
)
INCLUDE([Code],[EffectiveDate],[IsActive],[ProvinceID],[PFMASchedule]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDOrganOfState] ADD  DEFAULT ((1)) FOR [IsActive]
GO
