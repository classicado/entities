USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierCommoditiesBulkFileXMLLastWriteDates]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierCommoditiesBulkFileXMLLastWriteDates](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierIdentification] [datetime] NULL,
	[Commodities] [datetime] NULL,
	[LastModifiedDate] [datetime] NULL,
	[LastFileSize] [nvarchar](100) NULL,
 CONSTRAINT [PK_SupplierCommoditiesBulkFileXMLLastWriteDates] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
