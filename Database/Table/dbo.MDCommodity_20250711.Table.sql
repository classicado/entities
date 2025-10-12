USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCommodity_20250711]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCommodity_20250711](
	[CommodityID] [int] NOT NULL,
	[Name] [varchar](200) NULL,
	[IsActive] [bit] NOT NULL,
	[Code] [varchar](15) NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[ClassID] [int] NULL
) ON [PRIMARY]
GO
