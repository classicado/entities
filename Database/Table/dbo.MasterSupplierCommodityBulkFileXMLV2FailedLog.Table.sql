USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierCommodityBulkFileXMLV2FailedLog]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierCommodityBulkFileXMLV2FailedLog](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](20) NULL,
	[ErrorMessage] [varchar](max) NULL,
	[CreatedDate] [datetime] NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
