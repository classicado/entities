USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierCommodityBulkFileXMLV1]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierCommodityBulkFileXMLV1](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](20) NULL,
	[Content] [varchar](max) NULL,
	[XMLFileSize] [varchar](10) NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[WrittenToDiskDate] [datetime] NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierCommodityBulkFileXMLV1]  WITH CHECK ADD FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
