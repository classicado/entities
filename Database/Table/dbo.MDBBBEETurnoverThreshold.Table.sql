USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEETurnoverThreshold]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEETurnoverThreshold](
	[TurnoverThresholdID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[EnterpriseTypeID] [int] NOT NULL,
	[Prior1May2015Min] [int] NOT NULL,
	[Prior1May2015Max] [int] NOT NULL,
	[From1May2015Min] [int] NOT NULL,
	[From1May2015Max] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[NewThresholdMax] [int] NULL,
	[NewThresholdMin] [int] NULL,
	[OldThresholdMax] [int] NULL,
	[OldThresholdMin] [int] NULL,
	[SectorCharterID] [int] NOT NULL,
 CONSTRAINT [PK_MDBBBEETurnoverThreshold] PRIMARY KEY CLUSTERED 
(
	[TurnoverThresholdID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDBBBEETurnoverThreshold_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEETurnoverThreshold_TrackChanges] ON [dbo].[MDBBBEETurnoverThreshold]
(
	[EnterpriseTypeID] ASC
)
INCLUDE([IsActive],[EffectiveDate],[NewThresholdMax],[NewThresholdMin],[OldThresholdMax],[OldThresholdMin],[SectorCharterID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
