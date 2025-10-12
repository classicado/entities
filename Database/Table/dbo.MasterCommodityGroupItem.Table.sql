USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCommodityGroupItem]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCommodityGroupItem](
	[MasterCommodityGroupItemID] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterCommodityGroupID] [int] NOT NULL,
	[CommodityID] [int] NOT NULL,
 CONSTRAINT [PK_MasterCommodityGroupItem_New] PRIMARY KEY CLUSTERED 
(
	[MasterCommodityGroupItemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterCommodityGroupItem_MasterCommodityGroupID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterCommodityGroupItem_MasterCommodityGroupID] ON [dbo].[MasterCommodityGroupItem]
(
	[MasterCommodityGroupID] ASC
)
INCLUDE([CommodityID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_CommodityID_MasterCommodityGroupID_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_CommodityID_MasterCommodityGroupID_Includes] ON [dbo].[MasterCommodityGroupItem]
(
	[CommodityID] ASC,
	[MasterCommodityGroupID] ASC
)
INCLUDE([MasterCommodityGroupItemID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterCommodityGroupItem]  WITH CHECK ADD  CONSTRAINT [FK_MasterCommodityGroupItem_MasterCommodityGroup_New] FOREIGN KEY([MasterCommodityGroupID])
REFERENCES [dbo].[MasterCommodityGroup] ([MasterCommodityGroupID])
GO
ALTER TABLE [dbo].[MasterCommodityGroupItem] CHECK CONSTRAINT [FK_MasterCommodityGroupItem_MasterCommodityGroup_New]
GO
