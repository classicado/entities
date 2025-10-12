USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MaterCommodityProvince]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaterCommodityProvince](
	[MasterCommodityProviceID] [int] IDENTITY(1,1) NOT NULL,
	[MasterCommodityID] [int] NOT NULL,
	[ProviceID] [int] NOT NULL
) ON [PRIMARY]
GO
