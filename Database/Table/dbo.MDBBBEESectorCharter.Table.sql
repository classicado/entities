USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEESectorCharter]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEESectorCharter](
	[SectorCharterID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Name] [varchar](250) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[Repealed] [bit] NOT NULL,
	[RepealedEffectiveDate] [datetime] NULL,
	[Revised] [bit] NOT NULL,
	[RevisedEffectiveDate] [datetime] NULL,
	[ParentSectorCharterID] [int] NULL,
	[InterfaceValue] [varchar](200) NULL,
 CONSTRAINT [PK_MDBBBEESectorCharter] PRIMARY KEY CLUSTERED 
(
	[SectorCharterID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDBBBEESectorCharter_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEESectorCharter_TrackChanges] ON [dbo].[MDBBBEESectorCharter]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[Repealed],[RepealedEffectiveDate],[Revised],[RevisedEffectiveDate],[ParentSectorCharterID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
