USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCommodityGroup]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCommodityGroup](
	[MasterCommodityGroupID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterCommodityID] [int] NOT NULL,
	[SegmentID] [int] NOT NULL,
 CONSTRAINT [PK_MasterCommodityGroup] PRIMARY KEY CLUSTERED 
(
	[MasterCommodityGroupID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterCommodityGroup_MasterCommodityGroupID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterCommodityGroup_MasterCommodityGroupID] ON [dbo].[MasterCommodityGroup]
(
	[MasterCommodityID] ASC,
	[MasterCommodityGroupID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterCommodityGroup_MasterCommodityID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterCommodityGroup_MasterCommodityID] ON [dbo].[MasterCommodityGroup]
(
	[MasterCommodityID] ASC
)
INCLUDE([MasterCommodityGroupID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCA_CentralSupplierMaster_MasterCommodityGroup_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCA_CentralSupplierMaster_MasterCommodityGroup_] ON [dbo].[MasterCommodityGroup]
(
	[MasterCommodityID] ASC,
	[MasterCommodityGroupID] ASC,
	[SegmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterCommodityGroup]  WITH CHECK ADD  CONSTRAINT [FK_MasterCommodityGroup_MasterCommodity] FOREIGN KEY([MasterCommodityID])
REFERENCES [dbo].[MasterCommodity] ([MasterCommodityID])
GO
ALTER TABLE [dbo].[MasterCommodityGroup] CHECK CONSTRAINT [FK_MasterCommodityGroup_MasterCommodity]
GO
