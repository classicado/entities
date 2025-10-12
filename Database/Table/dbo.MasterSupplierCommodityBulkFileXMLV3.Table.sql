USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierCommodityBulkFileXMLV3]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierCommodityBulkFileXMLV3](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](20) NULL,
	[XMLFileSize] [varchar](10) NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[WrittenToDiskDate] [datetime] NULL,
	[ContentGroup] [varchar](max) NULL,
	[ContentItem] [varchar](max) NULL,
	[ContentLocation] [varchar](max) NULL,
	[ContentProvince] [varchar](max) NULL,
	[XMLItemFileSize] [varchar](10) NULL,
	[XMLLocationFileSize] [varchar](10) NULL,
	[XMLProvinceFileSize] [varchar](10) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
