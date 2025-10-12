USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCommodityLocation3]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCommodityLocation3](
	[MasterCommodityLocationID] [bigint] NULL,
	[MasterCommodityID] [int] NOT NULL,
	[DistrictID] [int] NOT NULL,
	[WardID] [int] NOT NULL
) ON [PRIMARY]
GO
