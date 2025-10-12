USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCommodityProvince]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCommodityProvince](
	[MasterCommodityProvinceID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterCommodityID] [int] NOT NULL,
	[ProvinceID] [int] NOT NULL,
 CONSTRAINT [PK_MasterCommodityProvince] PRIMARY KEY CLUSTERED 
(
	[MasterCommodityProvinceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MasterCommodityProvince_MasterCommodityID_ProvinceID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MasterCommodityProvince_MasterCommodityID_ProvinceID] ON [dbo].[MasterCommodityProvince]
(
	[MasterCommodityID] ASC
)
INCLUDE([ProvinceID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterCommodityProvince]  WITH CHECK ADD  CONSTRAINT [FK_MasterCommodityProvince_MasterCommodity] FOREIGN KEY([MasterCommodityID])
REFERENCES [dbo].[MasterCommodity] ([MasterCommodityID])
GO
ALTER TABLE [dbo].[MasterCommodityProvince] CHECK CONSTRAINT [FK_MasterCommodityProvince_MasterCommodity]
GO
