USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierCommodity]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierCommodity](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterCommodityID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierCommodity] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterCommodityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_LinkMasterSupplierCommodity_MasterSupplierIdentificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_LinkMasterSupplierCommodity_MasterSupplierIdentificationID] ON [dbo].[LinkMasterSupplierCommodity]
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_unique_MasterCommodityID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [idx_unique_MasterCommodityID] ON [dbo].[LinkMasterSupplierCommodity]
(
	[MasterCommodityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierCommodity]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierCommodity_MasterCommodity] FOREIGN KEY([MasterCommodityID])
REFERENCES [dbo].[MasterCommodity] ([MasterCommodityID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierCommodity] CHECK CONSTRAINT [FK_LinkMasterSupplierCommodity_MasterCommodity]
GO
ALTER TABLE [dbo].[LinkMasterSupplierCommodity]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierCommodity_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierCommodity] CHECK CONSTRAINT [FK_LinkMasterSupplierCommodity_MasterSupplierIdentification]
GO
