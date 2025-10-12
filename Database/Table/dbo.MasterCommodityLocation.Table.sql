USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCommodityLocation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCommodityLocation](
	[MasterCommodityLocationID] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterCommodityID] [int] NOT NULL,
	[DistrictID] [int] NOT NULL,
	[WardID] [int] NOT NULL,
 CONSTRAINT [PK_MasterCommodityLocation_New] PRIMARY KEY CLUSTERED 
(
	[MasterCommodityLocationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterCommodityLocation_MasterCommodityID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterCommodityLocation_MasterCommodityID] ON [dbo].[MasterCommodityLocation]
(
	[MasterCommodityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterCommodityLocation_WardID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterCommodityLocation_WardID] ON [dbo].[MasterCommodityLocation]
(
	[WardID] ASC
)
INCLUDE([MasterCommodityID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_MasterCommodityLocation_20230714_C4FB]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterCommodityLocation_20230714_C4FB] ON [dbo].[MasterCommodityLocation]
(
	[MasterCommodityID] ASC
)
INCLUDE([DistrictID],[WardID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterCommodityLocation]  WITH CHECK ADD  CONSTRAINT [FK_MasterCommodityLocation_MasterCommodity_New] FOREIGN KEY([MasterCommodityID])
REFERENCES [dbo].[MasterCommodity] ([MasterCommodityID])
GO
ALTER TABLE [dbo].[MasterCommodityLocation] CHECK CONSTRAINT [FK_MasterCommodityLocation_MasterCommodity_New]
GO
