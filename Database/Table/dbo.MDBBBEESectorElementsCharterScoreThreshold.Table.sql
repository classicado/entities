USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEESectorElementsCharterScoreThreshold]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEESectorElementsCharterScoreThreshold](
	[SectorElementsCharterScoreThresholdID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SectorElementsID] [int] NOT NULL,
	[SectorCharterID] [int] NOT NULL,
	[TotalScoreMax] [int] NOT NULL,
	[BonusScoreMax] [int] NOT NULL,
 CONSTRAINT [PK_MDBBBEESectorElementsCharterScoreThreshold] PRIMARY KEY CLUSTERED 
(
	[SectorElementsCharterScoreThresholdID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDBBBEESectorElementsCharterScoreThreshold_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEESectorElementsCharterScoreThreshold_TrackChanges] ON [dbo].[MDBBBEESectorElementsCharterScoreThreshold]
(
	[SectorElementsID] ASC
)
INCLUDE([SectorCharterID],[TotalScoreMax],[BonusScoreMax]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
