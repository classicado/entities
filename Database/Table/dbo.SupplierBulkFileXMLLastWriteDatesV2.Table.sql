USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierBulkFileXMLLastWriteDatesV2]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierBulkFileXMLLastWriteDatesV2](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[LastModifiedDate] [datetime] NULL,
	[LastFileSize] [varchar](100) NULL,
 CONSTRAINT [PK_SupplierBulkFileXMLLastWriteDatesV2] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
